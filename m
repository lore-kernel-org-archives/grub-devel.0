Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCJWu-0000US-HF
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2023 08:35:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qCJWs-0000Tu-Kc
 for grub-devel@gnu.org; Thu, 22 Jun 2023 08:35:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qCJWq-00008n-VA
 for grub-devel@gnu.org; Thu, 22 Jun 2023 08:35:14 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48654 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2155834AbjFVMfE (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 Jun 2023 14:35:04 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 Jun 2023 14:34:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/2] grub-emu: Add SDL2 support
Message-ID: <20230622123455.mtxpep5kwr7co4nn@tomti.i.net-space.pl>
References: <20230621131414.2952851-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230621131414.2952851-1-julian.klode@canonical.com>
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
X-List-Received-Date: Thu, 22 Jun 2023 12:35:14 -0000

On Wed, Jun 21, 2023 at 03:14:13PM +0200, Julian Andres Klode wrote:
> This is version 2 of the patch series, addressing the
> review from v1a.
>
> It's split in two batches to first change the sdl code
> to match the coding style and then introduce the sdl2
> support in the correct style, to avoid having unrelated
> style changes in the latter patch making it harder to read.
>
> I have not addressed the SDL2_LIBS vs LIBSDL2 controversy
> in the code:
>
> On Wed, Jun 21, 2023 at 02:24:56PM +0200, Daniel Kiper wrote:
> > On Fri, Jun 16, 2023 at 01:52:27PM +0200, Julian Andres Klode wrote:
> > > diff --git a/grub-core/Makefile.core.def
> > > b/grub-core/Makefile.core.def
> > > index e458aa665..d2cf29584 100644
> > > --- a/grub-core/Makefile.core.def
> > > +++ b/grub-core/Makefile.core.def
> > > @@ -418,7 +418,7 @@ program = {
> > >
> > >    ldadd = 'kernel.exec$(EXEEXT)';
> > >    ldadd = '$(MODULE_FILES)';
> > > -  ldadd = 'lib/gnulib/libgnu.a $(LIBINTL) $(LIBUTIL) $(LIBSDL)
> > > $(LIBUSB) $(LIBPCIACCESS) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)
> > > $(LIBGEOM)';
> > > +  ldadd = 'lib/gnulib/libgnu.a $(LIBINTL) $(LIBUTIL) $(LIBSDL)
> > > $(SDL2_LIBS) $(LIBUSB) $(LIBPCIACCESS) $(LIBDEVMAPPER) $(LIBZFS)
> > > $(LIBNVPAIR) $(LIBGEOM)';
> >
> > s/SDL2_LIBS/LIBSDL2/? If possible stick to the naming convention here.
>
> The libs expand from pkg-config call, compare FUSE_LIBS, there's also
> SDL2_CPPFLAGS and so on or something. I don't think adding a 2nd
> variable with the same content adds value.

This is what I expected to some extent. So, leave it as is...

For all patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Thank you for adding SDL2 support!

Daniel

