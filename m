Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSRv5-0001oL-6E
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2022 18:10:07 -0500
Received: from eggs.gnu.org ([209.51.188.92]:56018)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSRv3-0001mT-0B
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:10:05 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:51463)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSRv1-0001SF-IY
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:10:04 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52956 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2135197AbiCJXKA (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Mar 2022 00:10:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Mar 2022 00:09:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] gdb: Add malloc and free symbols to kernel.exec to
 improve gdb functionality
Message-ID: <20220310230958.qinphsq4pdk5y5m2@tomti.i.net-space.pl>
References: <20220303002512.10596-1-development@efficientek.com>
 <20220309154957.fprzbmse3kk3ap5y@tomti.i.net-space.pl>
 <20220309142528.6161cde6@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220309142528.6161cde6@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Thu, 10 Mar 2022 23:10:05 -0000

On Wed, Mar 09, 2022 at 02:25:28PM -0600, Glenn Washburn wrote:
> On Wed, 9 Mar 2022 16:49:57 +0100
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Wed, Mar 02, 2022 at 06:25:12PM -0600, Glenn Washburn wrote:
> > > Add linker flags when linking kernel.exec to have malloc and free point to
> > > grub_malloc and grub_free respectively. Some gdb functionality depends on
> > > gdb locating the symbols "malloc" and "free", such as dynamically creating
> > > strings for arguments to injected function calls. A trivial example would
> > > the gdb command 'p strlen("astring")'.
> > >
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > ---
> > > This should have been included in the gdb patch series I recently sent,
> > > although its not required by nor requires any of those patches.
> > >
> > > Glenn
> > >
> > > ---
> > >  conf/Makefile.common | 1 +
> > >  1 file changed, 1 insertion(+)
> > >
> > > diff --git a/conf/Makefile.common b/conf/Makefile.common
> > > index f0bb6e160a..069b428c1a 100644
> > > --- a/conf/Makefile.common
> > > +++ b/conf/Makefile.common
> > > @@ -36,6 +36,7 @@ BUILD_CPPFLAGS += $(CPPFLAGS_DEFAULT)
> > >
> > >  CFLAGS_KERNEL = $(CFLAGS_PLATFORM) -ffreestanding
> > >  LDFLAGS_KERNEL = $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGIC)
> > > +LDFLAGS_KERNEL += -Wl,--defsym=malloc=grub_malloc -Wl,--defsym=free=grub_free
> >
> > Could not we teach gdb somehow to use grub_malloc()/grub_free() instead
> > of malloc()/free()?
>
> Considering the tons of options that GDB has, I was hoping the same
> thing. Unfortunately, it appears to be hardcoded[1]. So not without
> changing the source.

:-( I expected you checked that but wanted to be sure... :-)

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

