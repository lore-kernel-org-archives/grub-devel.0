Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lAPWj-0003fE-DE
	for mharc-grub-devel@gnu.org; Thu, 11 Feb 2021 22:53:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60554)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lAPWi-0003ew-Cl
 for grub-devel@gnu.org; Thu, 11 Feb 2021 22:53:52 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630]:39945)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lAPWf-0003m3-OF
 for grub-devel@gnu.org; Thu, 11 Feb 2021 22:53:52 -0500
Received: by mail-pl1-x630.google.com with SMTP id z7so4434702plk.7
 for <grub-devel@gnu.org>; Thu, 11 Feb 2021 19:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:subject:message-id:reply-to:mime-version
 :content-transfer-encoding;
 bh=AyG+0pbHpHJyTQsEcOlMw0J3/bKJB9TToObi+OwBheM=;
 b=v6U2U5MCntDc0Lfbj7+ZMF5zSu2IbBUQxqJj1YbOCZJul99bZGu8t9aRlFKUHZEhIR
 MpqaJG7oAQ+mGN8fIq2M26/hKj0zEh1lJzQBlJ6dhsMgsHkG8NuLCsWJhKpjfGS+MNil
 dQEvwEwar6M1f3F5uU7OA/DQNCVWYpM5OHzt73hqnzeMfsbQp5p53WLTNWYIoj9380wB
 l1ziN/bEsyo000xh0tV2CXY0bRl4p0HmygGPXve4cRxtYgaMQFqLxgVoUEk8b9G0Unt6
 ooBC53vvfe7WXau4iBBlUDyXZBHUN3terP//qhTYv35Ou8KH2zZkMNtChj/Gb9Gn836e
 XTpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:subject:message-id:reply-to
 :mime-version:content-transfer-encoding;
 bh=AyG+0pbHpHJyTQsEcOlMw0J3/bKJB9TToObi+OwBheM=;
 b=RyShZYLF5lHELI3sZXMLINd/cr+BVhUjqRfd2dhtssNJ9IulKiMyfPkJart8UwvxBY
 k461WO/ZnTGubQd+oN3EVL9F5Z/L4v3swHCpfvzhb+m4/1UYgQmTvQLhp72Mhn4Wkz8C
 jnfECTLO1ktO/tMcLQMYV5icUq2ZWAW9GkG6rwVKpHdV8VpNVFBM9UVUP5MkQoxswFmY
 uRwEhP0I0aSq8v3f1H/iCVap9xKMf06cu6RtnL/43/HVncQfJm0ZPbJe1pW8oY6qVT/X
 d19wp/NLDiDqO+PROZrAotF7EGC/dvgq4SIF1uVa0YHVHKcIyiKLd30mtzzc0yveDzzp
 IL5Q==
X-Gm-Message-State: AOAM5325jbaxSZNwLjjOt4ci+MraeRcfv3JPfSNhwxYsRLuspgiWEfgC
 zAv2OlPpCZBjNZvLONFc76fNMDpiw7dk8w==
X-Google-Smtp-Source: ABdhPJxIGGcEPFPTpny0Ie9ncyh2z7r8B2s0+WAMHf3I9hjWJ3JQcGUdWNtp1UIrozFNS293Dq5RQw==
X-Received: by 2002:a17:90a:a88d:: with SMTP id
 h13mr993959pjq.19.1613102023748; 
 Thu, 11 Feb 2021 19:53:43 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id 25sm6694475pfj.120.2021.02.11.19.53.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Feb 2021 19:53:43 -0800 (PST)
Date: Thu, 11 Feb 2021 21:53:37 -0600
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: RFC: Grub project management
Message-ID: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=development@efficientek.com; helo=mail-pl1-x630.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Feb 2021 03:53:52 -0000

Hi fellow GRUB developers,

I want to start by recognizing that most people who are involved with
the project maintenance are doing so on a voluntary basis (or at least
that's my assumption) and people have busy lives. Its a mostly
thankless job, so thank you guys for all the time spent keeping this
essential project alive. I hope that the following will not be construed
as judging anyone, but merely taking account of where we've been, where
we are, and how to move forward.

TLDR; Check out https://gitlab.com/gnu-grub/grub and do merge requests
with changes rebased on to feature/gitlab-testing against
feature/gitlab-testing to get automatic CI testing.

I believe I speak for more than just myself when I say that the current
development process leaves much to be desired. GRUB has been in a
feature freeze since last March, with the release being pushed
rescheduled several times and now looks like its projected to be in
March (assuming its not pushed back again). I get the impression that
Daniel is overloaded with non-GRUB responsibilities. I also wonder if
part of the issue is concerned about making a release which he believes
hasn't had sufficient testing.

Daniel, could you please clarify what needs to be done to get the
release out the door and what the community can do to help expedite
this process?

In the meantime, patches are being sent to the list which will not be
considered for acceptance until the release is out and feature freeze
lifted. Does anyone believe that someone is going to go back to last
March and check all the submitted patches to see about including them?
I judge the answer to be no. So patches will be continually falling
into a blackhole. What we need is an issue/merge management system so
things don't get lost, or can easily be found.

GRUB currently uses the Savannah GNU project hosting site. And while I
love GNU philosophy and the role that Savannah has played for free
software projects, it is showing its age and not ideal for a modern
development process. My two big pain points is that it does not do
merge requests and the bug tracker is an unpleasant experience when
compared to modern ones. If you've ever tried to search for a bug,
you'll know what I mean. So unfortunately, I think its time to say
goodbye Savannah.

Another issue, as I see it, is the testing. The only testing that I'm
aware of is the travis CI, which is only a build test, and Adrian's
testing for debian, which does do the make check tests but is missing
filesystem testing and qemu tests for most architectures. Ideally, the
make check tests should be done within travis, but we're not there yet.
This process feels closed and non-transparent to me, which I find
undesirable in general, but especially so for a free software project
which is the corner-stone of the linux community. And I'm not saying
that that is intentional on the part of those working on those tests.
So, for one, it would be nice to have publicly accessible the status of
Travis runs. And may be it is, but why isn't it obvious?

Based on what I've gathered from the list and private conversations
(which isn't much), the travis is only really run as a prep for making
a release. If that's true, the process fails to use the main point of a
continuous integration system. I would like GRUB to get to a place
where every commit is run through CI (at least the build test). In the
short term, it would be nice to kick off a CI job every time master
changes.

It would be even more nice if we could integrate the merge tracking
system with the CI system so that merge requests automatically kick off
a CI job to see if the proposed changes pass both the build test and
functional make check tests.

I believe, and my sincere hope, is that by resolving these issues we
can speed up the development cycle. I have a lot of changes that I've
been waiting months to submit to the list. I don't think it should take
a mountain of patience to get changes accepted. The GRUB project and
its users are worse off for it.

It is in consideration of all the above that I've setup a system on
GitLab that addresses all these concerns and more. I also believe that
GitLab was founded as a more ethical company that would be
more compatible with a GNU software project than most other project
hosting sites. I chose to use GitLab's builtin CI because it has what
appears to be unlimited free resources (although resource constrained
to an extent) for open source accounts.

I've setup an unofficial GNU GRUB group and project repository at
https://gitlab.com/gnu-grub/grub. It is currently configured to mirror
the official repository. I have created a few merge requests that are
real examples to show what the process would look like.

The most important merge request is the one adding the GitLab CI
feature (https://gitlab.com/gnu-grub/grub/-/merge_requests/2). This is
a merge request created from a branch in the repo, as opposed to one
from a fork. Because it has the .gitlab-ci.yml file configured to run
the CI on merge requests, a "Detached merge request pipeline" is kicked
off. The results of that can be seen on the merge request page with a
link to the pipeline and jobs so that failing jobs can be quickly found
and debugged. The last job in the pipeline outputs a summary of
architectures for which "make check" tests were run and different kinds
of test failures, for a quick overview. Importantly, the GitLab CI
config runs "make check" tests successfully for 8 targets: arm-efi,
arm64-efi, i386-efi, i386-pc, i386-qemu, powerpc-ieee1275,
sparc64-ieee1275, and x86_64-efi.

Another merge request is titled "Add basic support for xHCI USB
controllers and non root xHCI hubs." As noted in the description, this
is a patch series I took off the list authored by Patrick Rudolph. The
merge request pipeline fails for the x86_64-efi build, but all the
others succeed. I suspect that the gcc being used (10.1.0) is newer than
the one developed on and this gcc may be grumpier. These errors can be
fixed, the pushed to the same branch and another CI job will be started
to test the updated merge request automatically.

Until the GitLab CI feature is merge into master, merge requests should
be rebased onto the feature/gitlab-testing branch and merged requested
against that branch (not master). This is needed so that the merge
request does not show the GitLab CI commits as part of the merge
request. Once the GitLab CI feature has been merged into master, merge
requests can be off master and against master, as one normally would.
One can see that this has been done for all the current merge requests.

For patches that people don't want to disappear on the list, I think a
merge request can help mitigate that. Also since the merge request is
effectively a whole commit tree, instead of some free floating diffs,
we can know precisely which commit its based off of (master? or last
stable?).

This is not intended to change the current patch submission
requirements for the project. Patches will still need to be sent to the
list and will be reviewed on the list. I think for non-trivial patches
it should be required to make a merge request as well so that the CI
passing is a requirement. I hope that by enforcing a passing CI that
maintainer and reviewer time is saved by ensuring that patch series
pass the sniff test.

This is currently not officially part of the GRUB project, so creating
issues, for instance, should still be done on Savannah. I'll be sending
out a patch series to the list soon with the changes used to integrate
GRUB into GitLab's CI.

If you've made it this far, congratulations! I hope we can put this to
good use and help speed up GRUB's development cycle.

Glenn

