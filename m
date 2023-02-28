Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pX3kD-0003uC-F5
	for mharc-grub-devel@gnu.org; Tue, 28 Feb 2023 12:26:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pX3k3-0003l6-3K
 for grub-devel@gnu.org; Tue, 28 Feb 2023 12:26:20 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pX3jz-0007LU-SC
 for grub-devel@gnu.org; Tue, 28 Feb 2023 12:26:17 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38040 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1830793AbjB1R0B (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 28 Feb 2023 18:26:01 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 28 Feb 2023 18:25:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Thomas Schmitt <scdbackup@gmx.net>
Subject: Re: [PATCH 2/2] docs: Document that the functional test requires the
 package xfonts-unifont
Message-ID: <20230228172558.nnpp45kqqlrdsx2e@tomti.i.net-space.pl>
References: <cover.1676531227.git.development@efficientek.com>
 <bdc156866475e12adb2576185024750501f2d856.1676531227.git.development@efficientek.com>
 <20230224155428.afamuvrb4gabhztf@tomti.i.net-space.pl>
 <20230226005622.669c9f1d@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230226005622.669c9f1d@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 28 Feb 2023 17:26:23 -0000

On Sun, Feb 26, 2023 at 12:56:22AM -0600, Glenn Washburn wrote:
> On Fri, 24 Feb 2023 16:54:28 +0100
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Thu, Feb 16, 2023 at 01:15:01AM -0600, Glenn Washburn wrote:
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > ---
> > >  INSTALL | 1 +
> > >  1 file changed, 1 insertion(+)
> > >
> > > diff --git a/INSTALL b/INSTALL
> > > index 620dcceb48..d1d5a6b88a 100644
> > > --- a/INSTALL
> > > +++ b/INSTALL
> > > @@ -70,6 +70,7 @@ Prerequisites for make-check:
> > >  * xorriso 1.2.9 or later, for grub-mkrescue and grub-shell
> > >  * wamerican, for grub-fs-tester
> > >  * mtools, FAT tools for EFI platforms
> > > +* xfonts-unifont, for the functional tests
> >
> > I would just add it is needed for grub-mkfont build too. I can do it
> > for you before push...
>
> Sure, although, the note that xfonts-unifont is needed for grub-mkfont
> makes more sense to me up in the build requirements. The above line is
> in a section specifically for make check testing prereqs. I would expect
> someone trying to figure out why grub-mkfont is failing to build would
> look in the build requirements section.

Good point! I have merged patch as is. If you could make another patch
which adds xfonts-unifont to build requirements that would be perfect.

Daniel

