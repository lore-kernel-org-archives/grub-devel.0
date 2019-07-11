Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlYNw-0005mv-59
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 08:41:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56393)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dkiper@net-space.pl>) id 1hlYNt-0005lp-JY
 for grub-devel@gnu.org; Thu, 11 Jul 2019 08:41:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1hlYNs-0005IT-KY
 for grub-devel@gnu.org; Thu, 11 Jul 2019 08:41:13 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35016)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hlYNs-0005HK-9Z
 for grub-devel@gnu.org; Thu, 11 Jul 2019 08:41:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54342 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1914723AbfGKMlJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 11 Jul 2019 14:41:09 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 11 Jul 2019 14:41:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Chester Lin <chester.lin@suse.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH] riscv: fix computation of pc-relative relocation offset
Message-ID: <20190711124106.gh2rxqkv3ws23tdw@tomti.i.net-space.pl>
References: <mvm7e98v1t0.fsf@suse.de>
 <20190709070627.GA1465@linux-8mug>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190709070627.GA1465@linux-8mug>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 11 Jul 2019 12:41:14 -0000

On Tue, Jul 09, 2019 at 07:06:45AM +0000, Chester Lin wrote:
> On Wed, Jun 26, 2019 at 16:50:03 +0200, Andreas Schwab wrote:
> > The offset calculation was missing the relocation addend.
> >
> > Signed-off-by: Andreas Schwab <schwab@suse.de>
> > ---
> >  util/grub-mkimagexx.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
> > index bc087c2b5..d16ec63a1 100644
> > --- a/util/grub-mkimagexx.c
> > +++ b/util/grub-mkimagexx.c
> > @@ -1232,8 +1232,7 @@ SUFFIX (relocate_addrs) (Elf_Ehdr *e, struct section_metadata *smd,
> >  		 grub_uint32_t *t32 = (grub_uint32_t *) target;
> >  		 grub_uint16_t *t16 = (grub_uint16_t *) target;
> >  		 grub_uint8_t *t8 = (grub_uint8_t *) target;
> > -		 grub_int64_t off = (long)sym_addr - target_section_addr - offset
> > -				    - image_target->vaddr_offset;
> > +		 grub_int64_t off;
> >
> >  		 /*
> >  		  * Instructions and instruction encoding are documented in the RISC-V
> > @@ -1243,6 +1242,7 @@ SUFFIX (relocate_addrs) (Elf_Ehdr *e, struct section_metadata *smd,
> >  		  */
> >
> >  		 sym_addr += addend;
> > +		 off = sym_addr - target_section_addr - offset - image_target->vaddr_offset;
> >
> >  		 switch (ELF_R_TYPE (info))
> >  		   {
>
> This patch can fix a grub abort issue which randomly shows 'unaligned pointer'
> warnings on console. I tried this patch on QEMU v4.0.50 + grub-2.0.4-rc1.
>
> Tested-by: Chester Lin <clin@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

