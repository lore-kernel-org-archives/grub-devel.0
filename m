Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qMGDJ-00078B-RH
	for mharc-grub-devel@gnu.org; Wed, 19 Jul 2023 19:04:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qMGDI-000783-3f
 for grub-devel@gnu.org; Wed, 19 Jul 2023 19:04:08 -0400
Received: from mail-yb1-xb2c.google.com ([2607:f8b0:4864:20::b2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qMGDF-00008N-NF
 for grub-devel@gnu.org; Wed, 19 Jul 2023 19:04:07 -0400
Received: by mail-yb1-xb2c.google.com with SMTP id
 3f1490d57ef6-cf284f4d7afso153830276.3
 for <grub-devel@gnu.org>; Wed, 19 Jul 2023 16:04:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1689807843;
 x=1692399843; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=5KgO7qQz6Toddil7xJf1CZKRuOh4k4UrPiqz4HfI3lc=;
 b=lC86k3F24PqWik27r4Ix+kP69Td4NIqgjaLrv03INfg0sGYBJjsbKqIZGeN+rPVOWz
 saTHWrlZ6cAQpOeIDgO9Q2ITLcRiX2WCIGbMFc4k2uZRG7OCr5jKbT3hsn9ZLkk0e6Wj
 r711td9UQ0g2ehTCs9eRLp6SPlx+qsyJuRKPbXsuRmREOiI0OWNX3owGmDRiwMJLS1Cx
 n4ZhaTxcZOeZSPEArX0WVffxsZIrpUi3YngnNml+rOu1h+Dl0duT/WgSR50bLKn87eIx
 1uCjWslgBF9yWtcR258iALdUk1ERWR/m6259EBEyybZVoYYO0wPCiqO44LS0MvXekPUU
 ODPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689807843; x=1692399843;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=5KgO7qQz6Toddil7xJf1CZKRuOh4k4UrPiqz4HfI3lc=;
 b=LwyxUDl4h4G9IHHOwXNrvKOJowHS9a4J8h3M9B0XyBIsqXzOqDFYbjujfArJzDcAaY
 waM+sJU1meqIn8qcUp8gfHmjHptCJAntKhlaWaO603gPR1iM+3H6c6uFkyLwZPK9N3+d
 pqtTreIJ8asSAhdFn3zeBTigOBy9FCJnuFstWpI1cgREdHiswnASld6Hv43US33d/mS4
 HbSrXTUdGSNgvo3R33n/EP+ykrt+ZUKFvMEHb46FxiU7EE2st4K1JfiGUfWhjL/3uzgj
 ch+fxR8MnGUZda6Zaq5GWXMSmfSA6fe0zhRk6xSmLIYBHA3HkSDLkn5Q1wskKCPuTVAj
 tqaA==
X-Gm-Message-State: ABy/qLb7mKJw8mRHvB/Ci7Q+uaBacOZj2gU6AQWCNcmmfdHtpZcb2mNM
 jYxe0tk9VBK5LEtkaXGH+IidEQ==
X-Google-Smtp-Source: APBJJlHFapWQNfF6GSd4tyIIwgfx16FinEU9tdsVusJpQAjc90VSIUz1iyUbaRHbk7kqJZHgQ0yIJw==
X-Received: by 2002:a25:b088:0:b0:bff:7def:a4be with SMTP id
 f8-20020a25b088000000b00bff7defa4bemr3408516ybj.59.1689807843439; 
 Wed, 19 Jul 2023 16:04:03 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 c4-20020a25c004000000b00c62e0df7ca8sm1097323ybf.24.2023.07.19.16.04.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Jul 2023 16:04:03 -0700 (PDT)
Date: Wed, 19 Jul 2023 18:03:55 -0500
From: Glenn Washburn <development@efficientek.com>
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 1/2] tests: Test aborts due to missing requirements
 should be marked as error instead of skipped
Message-ID: <20230719180355.73e1b480@crass-HP-ZBook-15-G2>
In-Reply-To: <20230719153755.ax32jk2l3shkmewl@jak-t14-g3>
References: <cover.1634244868.git.development@efficientek.com>
 <6234f860a6579d4e3b415e10dbf2bb9911d1c9e9.1634244868.git.development@efficientek.com>
 <20230719153755.ax32jk2l3shkmewl@jak-t14-g3>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2c;
 envelope-from=development@efficientek.com; helo=mail-yb1-xb2c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 Jul 2023 23:04:08 -0000

On Wed, 19 Jul 2023 17:37:55 +0200
Julian Andres Klode <julian.klode@canonical.com> wrote:

> On Thu, Oct 14, 2021 at 03:58:07PM -0500, Glenn Washburn wrote:
> > Many tests abort due to not being root or missing tools, for instance mkfs
> > commands for file system tests. The tests are exited with code 77, which
> > means they were skipped. A skipped test is a test that should not be run,
> > eg. a test specific to ARM64 should not be run on an x86 build. These aborts
> > are actually a hard error, code 99. That means that the test could not be
> > completed, but not because what was supposed to be tested failed, eg. in
> > these cases where a missing tool prevents the running of a test.
> 
> This change is inappropriate.

Yes, I can imagine this change is inappropriate for the _existing_ code
that you (or your distro) has built around packaging GRUB. The previous
code was actually inappropriate for the GRUB tests. The needs of the
GRUB project and the needs of distros don't always align. I don't
believe that is the problem here though, where the issue is misplaced
blame.

Let me be clear here, the purpose of GRUB tests is not so distros can
run half of them after the build to see if it passes the smell test.
The purpose of the tests are primarily to test regressions and
functionality. To that end, the less tests that are run, the less
useful the test suite. So the testing system should be implemented to
try to run as many tests as possible and clearly note where tests are
not being run. Of course, you're free to run tests how ever you want,
but that does not mean that the GRUB project should support it,
especially when its in conflict with the interests of the project.

It occurs to me that perhaps the problematic implication of the previous
behavior was not evident, so let me try to clarify for you and anyone
else. A someone concerned with testing GRUB, I want to make sure that
"make check" does as much testing as is available and I want to know
with as much ease as possible when not all available testing is being
done. The previous approach did not cut it.

When I first started running the tests, before this change was
included, I would get a lot of skipped tests. I would then need to dig
into the individual test log to see why the test was skipped. Sometimes
the test was skipped because it was supposed to be skipped, maybe that
test did not apply to that architecture. I don't care about the skipped
tests that should be skipped, and its a waste of my time to dig into
those. Now tests that were skipped because of a misconfiguration of the
testing environment, those I do care about because the test _should_
run but is not. Now suppose I saw skipped tests due to an environment
issue and assumed they were supposed to be skipped, then I would be
unknowingly not running the full test suite, which defeats the purpose
of having those tests. The interpreting the test output should be clear
to someone not familiar with the tests. And false positive fails are
better than false negatives (not catching true failures).

This isn't a theoretical issue. There is someone on this list that has
several times graciously taken time to run the test suite and show the
test results to the list. And while I very much appreciate the
intention and work expended, in none of the cases was the output that
useful because half the tests were not run properly due to an improperly
testing environment. So in my mind it was mostly a waste of effort. By
making it clear via hard error that the test is a test that should be
run for the target, but is failing due to an environment issue, there
is more information at a glance about what's being tested or not. This
separates failed tests that are issues for GRUB, failed tests that are
the testers responsibility, and tests that are not run because they
should not be. You are advocating for going back to a time where those
last two classes are merged into one. In the interests of testing GRUB,
that is inappropriate.

> We can't just fail the build in distro
> packaging just because our builders don't run as root.

Then don't do that. The implication that you _need_ to revert to
improper test behavior is erroneous. Let assume that packaging GRUB
implies running the tests because really that is a good idea and that
your builders run unprivileged, also a good idea. The best option I see,
with the limited knowledge I have of your situation and to resolve your
issue without reverting the patch, is to check the test-suite.log file
for ERRORs. This is incredibly simple. Assuming you have a line in the
your debian rules file for "make check", you could changes this to
something like:

  make check || grep '^# ERROR: 0$' test-suite.log

This should get you the previous behavior. If you actually are serious
about running the tests, I've built a system which runs the root
required tests in UML. So I've got all the tests running as they should
on a build box where I have no access to root.

I'd also like to point out that even without this change, "make check"
failed, continues to fail, and will likely fail for the foreseeable
future. As I'm sure you're aware, the functional tests have been
failing for a long time, its a known issue, and no one has stepped up
to fix them (though a few have looked into it). So unless you have
patches fixing this (patches welcome!) or you're already patching GRUB
to not run this test, then "make check" is already failing for you.

> Similarly dependencies - it's our choice which dependencies we install,
> if we don't care about stuff, it should just skip it.

I agree, up to the last 5 words. If you want to control which tests are
run, it should not be done by abusing the automake testing system.
Non-existence of an executable or package should not be a signal for
disabling tests. Instead more appropriate way would be to specify
exactly which tests you want to run via the TESTS variable[1]. It comes
to mind that it might be nice to have an EXCLUDE_TESTS make variable
for specifying tests to exclude, to be more explicit that just having a
TESTS variable with some missing tests. Alternatively, propose a patch
to automake for a variable IGNORE_HARD_ERRORS, a complement to the
exiting DISABLE_HARD_ERRORS, which causes hard errors to affect the
return code of make check.

> Every distro will have to revert this change presumably so they can
> build grub.

Distros are free to modify upstream as they see fit, and do to the tune
of over a hundred patches at times. However, your presumption that there
is only one way to fix this is incorrect. As I noted above, this change
need not incur another patch to GRUB source, if the tooling is fixed.

Glenn

[1]
https://www.gnu.org/software/automake/manual/html_node/Scripts_002dbased-Testsuites.html

