This page is to document how the temporary repo OSCAR should be accessed/handled.

The main intention for this repo's existence is to provide the SCOOP team with a repository to upload progressive commits to creating the feature "[Patient Demographic Export for Other Provinces - ID: 3563797](http://sourceforge.net/tracker/?func=detail&aid=3563797&group_id=66701&atid=515435)". We intend to have a branch within this repo with our changes, and have a daily update from the official OSCAR repo to keep things up to date. To this end, the following are instructions on how to set up your local repo to contribute. We intend to return our development efforts in one week sprints back to the community through OSCAR's gerrit system.

# Setup Instructions

`git clone git@github.com:scoophealth/oscar.git`

`cd oscar`

You now have a copy of the OSCAR repo. However, we want to also be in sync with the official OSCAR repo and not only with this copy, so we need to define the upstream source.

`git remote add upstream ssh://<user>@source.oscartools.org:29418/oscar`

Note that you need to replace user with your username on Gerrit. Then to check if it's set up correctly, do

`git remote -v show`

And you should expect to see two things: origin pointing to git@github.com:scoophealth/oscar.git and upstream pointing to ssh://<user>@source.oscartools.org:29418/oscar.

Next, we need to streamline the update and pull process to keep things in sync.

`vi .git/config`

In the config file, add the following:

    [alias]
    	pumaster = !"git checkout master;git fetch origin -v; git fetch upstream -v; git merge upstream/master"
    	pu121 = !"git checkout RELEASE_12_1;git fetch origin -v; git fetch upstream -v; git merge upstream/RELEASE_12_1"
    	gerritpush = !"git push upstream HEAD:refs/for/master"
    	
With this, you can now do `git pumaster` and it will fetch the origin, fetch the upstream, and merge the upstream updates to your local master branch. You can then do `git push origin master` to update our local repository on github with the new changes. `git pu121` also does a similar thing, but updates our local RELEASE_12_1 branch with the upstream version. `git gerritpush` allows you to submit your code changes up to OSCAR's gerrit for code review and eventual inclusion into the main code.

Lastly, in order to stay synced with the gerrit code review, we need to make sure our local repository is hooked into the commit messages. To do this, we do the following:

`scp -p -P 29418 <user>@source.oscartools.org:hooks/commit-msg .git/hooks/`

Remember to replace user with your own username. These hooks will allow us to work with the code review process and ammend our commits as needed.

# Development

To build our feature, we will branch from master and commit our additions to the branch "scoop-dev". As an aside, the "e2e-exporter" and "feature-template" branch is an old branch based off of the master branch and is no longer being maintained. As we continue to add commits, we will frequently keep our local master and RELEASE_12_1 branches in sync with upstream, and attempt to keep our branch updated to the latest changes by rebasing our work on top of it.

## Rebasing

    git checkout RELEASE_12_1
    git pu121
    git push origin RELEASE_12_1
    git checkout e2e-export
    git pull --rebase origin RELEASE_12_1

This will let our changes appear as if they started on the most recent RELEASE_12_1 change. Doing the rebase repeatedly however introduces some issues. Since we are rewriting history on our e2e-exporter branch consistently, we will be forcing that branch on our github repo to be overwritten instead of merging on top of it (aka people won't be able to fast-forward with it anymore). Since this is prone to potential history corruption, this will be done in a controlled setting when all developers are on the same page.

## Submitting Commits

Because Git is a decentralized source control system, multiple developers will inevitably trample on each other when submitting their code. In order to avoid that, we will do a best attempt effort to keep the commit history sequential and merge-free. To do this, before commiting your latest work, make sure you get the latest version of the repo from Github, update your branch, replay your new work on top, and then push. The general steps are listed below.

    git add .	(Stage all your planned new changes)
    git stash	(Save the changes to a stack and restore branch to last HEAD state)
    git fetch	(Retrieve any new commits remotely)
    git merge origin/e2e-exporter	(Fast forward your head to latest commit)
    git stash pop	(Reapply your new changes to the branch and resolve any conflicts if any)
    git commit -m "Message"		(Commit your change)
    git push origin e2e-exporter	(Push your commit back to repo)

## Submitting back to OSCAR

When we reach a point where we are ready to commit back to the upstream, we will squash all of our feature-template commits to one commit, rebase to the most recent master branch commit, and push that upstream to submit our changes. Specifics on how to do this are still pending.

[[images/architecture/FeatureTemplateDiagram.png]]

The diagram above gives an idea of what we want to accomplish. Gerrit 1 represents the original main repository from gerrit where we pulled from originally. Github 1 is our local scoophealth repository where we will put our work at. As we create commits such as E and F, we will periodically merge in the new changes from master into the feature-template branch.

Once we are happy with the e2e-exporter branch and are ready to commit back to gerrit upstream, we will squash all of the e2e-exporter branch into one commit as shown on Github 2, and then we will merge that to the master branch on node H. What this will look like for Gerrit in Gerrit 2 is that we made a bunch of changes in one commit, and then merged them back into master. This way, we will be able to track all our development changes, and when we are done, submit the feature as one nice commit to the OSCAR community.

# Design

Below is the current design for the E2E Template Export feature. This diagram may change as development continues.

[[Iteration1/images/architecture/IT1-Template-UML.png]]

We will attempt to stay true to the MVC design. Velocity based templating requires both a template and a data model. We have opted to make the Patient object draw on all the pre-existing DAOs and models and have Patient group up the relevant fields for easy velocity access. Most of the heavy code work will be found in E2EVelocityExport.java and DemographicExportAction4.java acts as the Event Handler and file management for the export function.