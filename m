Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSSS5-0003sZ-Iw
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2022 18:44:13 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39250)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSSS3-0003sF-VE
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:44:11 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:51525)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSSS1-0007wL-Kr
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:44:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52990 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2135750AbiCJXoF (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Mar 2022 00:44:05 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Mar 2022 00:44:03 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Robbie Harwood <rharwood@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v8 0/6] Update gnulib version and drop most gnulib patches
Message-ID: <20220310234403.25rqwvq3crxmwadr@tomti.i.net-space.pl>
References: <20220302190829.195337-1-rharwood@redhat.com>
 <20220304180110.3b29b70d@crass-HP-ZBook-15-G2>
 <20220307021549.5ee6fa68@crass-HP-ZBook-15-G2>
 <20220309154243.kturh2kjtadds3p3@tomti.i.net-space.pl>
 <20220309140116.038fdc25@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20220309140116.038fdc25@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Thu, 10 Mar 2022 23:44:12 -0000

On Wed, Mar 09, 2022 at 02:01:16PM -0600, Glenn Washburn wrote:
> On Wed, 9 Mar 2022 16:42:43 +0100
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Mon, Mar 07, 2022 at 02:15:49AM -0600, Glenn Washburn wrote:
> > > On Fri, 4 Mar 2022 18:01:10 -0600
> > > Glenn Washburn <development@efficientek.com> wrote:
> > >
> > > > On Wed,  2 Mar 2022 14:08:23 -0500
> > > > Robbie Harwood <rharwood@redhat.com> wrote:
> > > >
> > > > > Changes this version:
> > > > >
> > > > > - Reorder last two commits so that warning fixes come after the change that
> > > > >   introduces them.
> > > > > - Fix comment formatting to comply with grub2 style.
> > > >
> > > > Either I missed it before or something changed. But I'm getting this
> > > > build error now for x86_64-efi, and I'm not getting it without this patch
> > > > series.
> > > >
> > > > In file included from /root/grub-tests.update-gnulib/grub/include/grub/disk.h:31
> > > > ,
> > > >                  from /root/grub-tests.update-gnulib/grub/include/grub/file.h:26
> > > > ,
> > > >                  from /root/grub-tests.update-gnulib/grub/include/grub/loader.h:
> > > > 23,
> > > >                  from /root/grub-tests.update-gnulib/grub/grub-core/loader/i386/
> > > > bsd.c:19:
> > > > /root/grub-tests.update-gnulib/grub/grub-core/loader/i386/bsd.c: In function ‘gr
> > > > ub_freebsd_add_meta_module’:
> > > > /root/grub-tests.update-gnulib/grub/include/grub/misc.h:71:10: error: ‘ptr’ may be used uninitialized in this function [-Werror=maybe-uninitialized]
> > > >    71 |   return grub_memmove (dest, src, n);
> > > >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
> > > > /root/grub-tests.update-gnulib/grub/grub-core/loader/i386/bsd.c:266:9: note: ‘ptr’ was declared here
> > > >   266 |   void *ptr;
> > > >       |         ^~~
> > > >
> > > > Reviewing the code it doesn't look like ptr can actually be used
> > > > uninitialized, so it seems like GCC 10.1.0 isn't smart enough to figure
> > > > that out. Initializing to NULL fixes the build issue.
> > >
> > > For completeness, I just realized that I wasn't using the compiler I
> > > thought I was using. Turns out this issue is with x86_64 Debian 11's
> > > GCC, which is 10.2.1. I don't think this is relevant to the issue, but
> > > may help in reproducing if needed.
> > >
> > > After some more testing, I've narrowed it down to passing -O2 to gcc,
> > > without which the series builds fine.
> >
> > Thanks for the report. I am just running build tests for all architectures
> > and platforms with GCC 10/11. I have spotted and fixed 2 additional problems.
> > I hope I will post fixes for all of them tomorrow.
>
> They are not, build errors, are they? If so, I'm curious what targets

Yep, they are. I have sent fixes. You are CC-ed.

Daniel

