Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o5qbQ-0008SD-NT
	for mharc-grub-devel@gnu.org; Mon, 27 Jun 2022 11:24:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38350)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o5qbP-0008S3-Bk
 for grub-devel@gnu.org; Mon, 27 Jun 2022 11:24:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35871)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o5qbL-00023k-3y
 for grub-devel@gnu.org; Mon, 27 Jun 2022 11:24:39 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35192 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2132374AbiF0PYT (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 27 Jun 2022 17:24:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 27 Jun 2022 17:24:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: development@efficientek.com,
 The development of GNU GRUB <grub-devel@gnu.org>,
 chris.coulson@canonical.com
Subject: Re: [PATCH] configure.ac: warn if stack-protector not allowed
Message-ID: <20220627152415.6xosxvgri24mxneo@tomti.i.net-space.pl>
References: <d700463b3350785961f55a4b4314e0e02549427e.1655244900.git.nvinson234@gmail.com>
 <20220624162850.ahxddr3hld6khxgx@tomti.i.net-space.pl>
 <8ccbc9dc-3327-f2ea-8309-17d88dce67c7@gmail.com>
 <20220624201152.06c72a52@crass-HP-ZBook-15-G2>
 <2bc8df34-431e-3b9f-469e-123ee8f71ad5@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2bc8df34-431e-3b9f-469e-123ee8f71ad5@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 27 Jun 2022 15:24:39 -0000

On Sat, Jun 25, 2022 at 03:07:09AM -0400, Nicholas Vinson wrote:
> On 6/24/22 21:11, Glenn Washburn wrote:
> > On Fri, 24 Jun 2022 14:12:44 -0400
> > Nicholas Vinson <nvinson234@gmail.com> wrote:
> >
> > > On 6/24/22 12:28, Daniel Kiper wrote:
> > > > Adding Chris...
> > > >
> > > > On Tue, Jun 14, 2022 at 06:19:00PM -0400, Nicholas Vinson wrote:
> > > > > Previous version of configure.ac would error out when
> > > > > --enable-stack-protector was given and a selected GRUB platform did not
> > > > > support the flag.  The new behavior is to warn that the flag is not
> > > > > supported and force disable it for that platform.
> > > >
> > > > Could you explain why do we need this change? I think it is safer to
> > > > fail in this case than warn.
> > >
> > > What happened is I tried to modify Gentoo's GRUB ebuild so it would
> > > unconditionally pass --enable-stack-protector to configure. However, the
> > > ebuild also has a GRUB_PLATFORMS variable which allows it to build for
> > > multiple GRUB platforms simultaneously for. For me the value of that
> > > variable is set to "pc efi-64". Therefore, when I tried to install GRUB
> > > the build would fail because the GRUB "pc" platform does not support
> > > --enable-stack-protector.
> > >
> > > This essentially means that for any wrapper script that has some
> > > variation of:
> > >
> > >       for p in SELECTED_GRUB_PLATFORMS; \
> > > 	do configure --enable-stack-protector \
> > > 	--with-platform${P} ... || die; \
> > >       done
> > >       make
> > >
> > > will fail to build if SELECTED_GRUB_PLATFORMS contains a platform that
> > > does not support SSP.
> > >
> > > Therefore, the only way to work-around this issue is to modify the above
> > > for-loop, so it conditionally passes '--enable-stack-protector' to
> > > configure.
> > >
> > > If I modify the above example to have the conditional list, its behavior
> > > is effectively the same as the change I'm proposing (sans warning
> > > message). However, it does mean that the list of SSP supported platforms
> > > is now in 2 places. One in the configure script and one in my
> > > hypothetical for-loop. Furthermore, if the second list is not properly
> > > maintained it could mistakenly disable SSP for a platform that later
> > > gained support for it.
> > >
> > > In this particular case, the safety of warn vs error is about the same
> > > and switching the statement to warn makes it easier to automate building
> > > multiple GRUB platforms while passing '--enable-stack-protector' to
> > > configure.
> >
> > I've run across this issue too and support doing something about it for
> > the reasons listed here. I'm fine with the current implementation.
> > However, I think a better solution would be to have
> > '--enable-stack-protector=warn' issue a warning when it can not be
> > enabled and '--enable-stack-protector' or
> > '--enable-stack-protector=yes' be the current behavior.

If Chris do not object I am OK with this (please CC Chris when you sent v2).
However, please add an explanation to the commit message why this patch is
needed. I think you can copy more or less text from your first reply in
the thread.

Daniel

