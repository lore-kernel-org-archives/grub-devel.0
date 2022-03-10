Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSS3A-0007ZA-W3
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2022 18:18:29 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58776)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSS38-0007Yi-EK
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:18:26 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:51480)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSS34-00038S-4b
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:18:26 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52966 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2135744AbiCJXSS (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Mar 2022 00:18:18 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Mar 2022 00:18:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Fabian Vogt <fvogt@suse.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] grub-mount: Support libfuse 3
Message-ID: <20220310231815.y2at4yrwltenfv4y@tomti.i.net-space.pl>
References: <11406490.S1saASi1EY@linux-e202.suse.de>
 <7205494.90HXkBHot5@linux-e202.suse.de>
 <20220208162245.4zv37rv7q4oh6mzk@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220208162245.4zv37rv7q4oh6mzk@tomti.i.net-space.pl>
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
X-List-Received-Date: Thu, 10 Mar 2022 23:18:26 -0000

On Tue, Feb 08, 2022 at 05:22:45PM +0100, Daniel Kiper wrote:
> On Mon, Jan 17, 2022 at 03:34:37PM +0100, Fabian Vogt wrote:
> > libfuse 3.0.0 got released in 2016, with some API changes compared to 2.x.
> > This commit introduces support for 3.x while keeping it compatible with 2.6
> > as a fallback still.
> >
> > To detect fuse3, switch configure over to use pkg-config, which is simpler yet
> > more reliable than looking for library and header manually. Also set
> > FUSE_USE_VERSION that way, as it depends on the used libfuse version.
> >
> > Now that the CFLAGS are read from pkg-config, use just <fuse.h>, which works
> > with 2.x as well as 3.x and is recommended by libfuse upstream.
> >
> > One behaviour change of libfuse3 is that FUSE_ATOMIC_O_TRUNC is set by default,
> > which means that open with O_TRUNC is passed as-is instead of calling the
> > truncate operation. With libfuse2, truncate failed with -ENOSYS and that was
> > returned to the application. To make O_TRUNC fail with libfuse3, return -EROFS
> > explicitly if writing was requested.
> >
> > Signed-off-by: Fabian Vogt <fvogt@suse.de>
>
> Sadly this patch breaks Windows builds:
>   In file included from util/grub-mount.c:36:0:
>   /usr/include/fuse/fuse.h:33:25: fatal error: sys/statvfs.h: No such file or directory
>    #include <sys/statvfs.h>
>                          ^
>   compilation terminated.
>
> I think it happens because pkg-config is not aware we want make Windows
> version of the GRUB. So, I would suggest to disable FUSE detection when
> the host for tools is Windows.

Ugh... Operator error... I realized Windows build was using incorrect
pkg-config. When I installed correct one everything went smoothly.
Sorry for the noise. I will commit this patch together with other
patches next week.

> And two nits below...

I will fix them myself.

Daniel

> > ---
> > v2: add __attribute__ ((unused))
> >
> >  Makefile.util.def |  4 +++-
> >  configure.ac      | 16 +++++-----------
> >  util/grub-mount.c | 25 ++++++++++++++++++++++---
> >  3 files changed, 30 insertions(+), 15 deletions(-)
> >
> > diff --git a/Makefile.util.def b/Makefile.util.def
> > index f8b356cc1..e92c1f346 100644
> > --- a/Makefile.util.def
> > +++ b/Makefile.util.def
> > @@ -309,11 +309,13 @@ program = {
> >    common = grub-core/disk/host.c;
> >    common = grub-core/osdep/init.c;
> >
> > +  cflags = '$(FUSE_CFLAGS)';
> > +
> >    ldadd = libgrubmods.a;
> >    ldadd = libgrubgcry.a;
> >    ldadd = libgrubkern.a;
> >    ldadd = grub-core/lib/gnulib/libgnu.a;
> > -  ldadd = '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lfuse';
> > +  ldadd = '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) $(FUSE_LIBS)';
> >    condition = COND_GRUB_MOUNT;
> >  };
> >
> > diff --git a/configure.ac b/configure.ac
> > index 4f649edaf..1d40f9560 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -1787,17 +1787,11 @@ if test x"$enable_grub_mount" = xno ; then
> >  fi
> >
> >  if test x"$grub_mount_excuse" = x ; then
> > -  AC_CHECK_LIB([fuse], [fuse_main_real], [],
> > -               [grub_mount_excuse="need FUSE library"])
> > -fi
> > -
> > -if test x"$grub_mount_excuse" = x ; then
> > -  # Check for fuse headers.
> > -  SAVED_CPPFLAGS="$CPPFLAGS"
> > -  CPPFLAGS="$CPPFLAGS -DFUSE_USE_VERSION=26"
> > -  AC_CHECK_HEADERS([fuse/fuse.h], [],
> > -  	[grub_mount_excuse=["need FUSE headers"]])
> > -  CPPFLAGS="$SAVED_CPPFLAGS"
> > +  PKG_CHECK_MODULES([FUSE], [fuse3], [FUSE_CFLAGS="$FUSE_CFLAGS -DFUSE_USE_VERSION=32"], [
>
> s/[FUSE]/[fuse3]/
>
> > +    PKG_CHECK_MODULES([FUSE], [fuse], [FUSE_CFLAGS="$FUSE_CFLAGS -DFUSE_USE_VERSION=26"], [
>
> s/[FUSE]/[fuse]/
>
> Otherwise you cannot differentiate FUSE3 and FUSE detection just reading the
> configure messages.
>
> Daniel

