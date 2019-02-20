Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwYYQ-0005kF-Em
	for mharc-grub-devel@gnu.org; Wed, 20 Feb 2019 15:33:18 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39914)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gwYYN-0005jB-8t
	for grub-devel@gnu.org; Wed, 20 Feb 2019 15:33:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gwYYL-0006Nm-1g
	for grub-devel@gnu.org; Wed, 20 Feb 2019 15:33:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49376)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gwYYJ-0005sJ-MY
	for grub-devel@gnu.org; Wed, 20 Feb 2019 15:33:12 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:32914 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1271241AbfBTUcz (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 20 Feb 2019 21:32:55 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 20 Feb 2019 21:32:52 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, "rickchen36 @ gmail . com" <rickchen36@gmail.com>,
	David Abdurachmanov <david.abdurachmanov@gmail.com>, schwab@suse.de,
	"greentime @ andestech . com" <greentime@andestech.com>,
	leif.lindholm@linaro.org, atish.patra@wdc.com,
	Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>, Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v6 06/11] RISC-V: Add Linux load logic
Message-ID: <20190220203252.xjniddlsvbriutvy@tomti.i.net-space.pl>
References: <20190212103108.56963-1-agraf@suse.de>
	<20190212103108.56963-7-agraf@suse.de>
	<20190218192809.et62v4j4t4etitex@tomti.i.net-space.pl>
	<37816098-dac6-702d-1408-6a22e9200489@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <37816098-dac6-702d-1408-6a22e9200489@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 20 Feb 2019 20:33:16 -0000

On Tue, Feb 19, 2019 at 02:25:11PM +0100, Alexander Graf wrote:
> On 02/18/2019 08:28 PM, Daniel Kiper wrote:
> > On Tue, Feb 12, 2019 at 11:31:03AM +0100, Alexander Graf wrote:
> > > We currently only support to run grub on RISC-V as UEFI payload. Ideally,
> > > we also only want to support running Linux underneath as UEFI payload.
> > >
> > > Prepare that with some Linux boot stub code. Once the arm64 target is
> > > generalized, we can hook into that one and gain boot functionality.
> > >
> > > Signed-off-by: Alexander Graf <agraf@suse.de>
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >
> > But two nitpicks below...
> >
> > [...]
> >
> > > diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux.h
> > > new file mode 100644
> > > index 000000000..b8ed39407
> > > --- /dev/null
> > > +++ b/include/grub/riscv32/linux.h
> > > @@ -0,0 +1,41 @@
> > > +/*
> > > + *  GRUB  --  GRand Unified Bootloader
> > > + *  Copyright (C) 2018  Free Software Foundation, Inc.
> > > + *
> > > + *  GRUB is free software: you can redistribute it and/or modify
> > > + *  it under the terms of the GNU General Public License as published by
> > > + *  the Free Software Foundation, either version 3 of the License, or
> > > + *  (at your option) any later version.
> > > + *
> > > + *  GRUB is distributed in the hope that it will be useful,
> > > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > > + *  GNU General Public License for more details.
> > > + *
> > > + *  You should have received a copy of the GNU General Public License
> > > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > > + */
> > > +
> > > +#ifndef GRUB_RISCV32_LINUX_HEADER
> > > +#define GRUB_RISCV32_LINUX_HEADER 1
> > > +
> > > +#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
> > > +
> > > +/* From linux/Documentation/riscv/booting.txt */
> > > +struct linux_riscv_kernel_header
> > > +{
> > > +  grub_uint32_t code0;		/* Executable code */
> > > +  grub_uint32_t code1;		/* Executable code */
> > > +  grub_uint64_t text_offset;	/* Image load offset */
> > > +  grub_uint64_t res0;		/* reserved */
> > > +  grub_uint64_t res1;		/* reserved */
> > > +  grub_uint64_t res2;		/* reserved */
> > > +  grub_uint64_t res3;		/* reserved */
> > > +  grub_uint64_t res4;		/* reserved */
> > > +  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
> > > +  grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
> > > +};
> > > +
> > > +# define linux_arch_kernel_header linux_riscv_kernel_header
> > I do not think that we need a space between "#" and "define".
> >
> > > +#endif /* ! GRUB_RISCV32_LINUX_HEADER */
> > > diff --git a/include/grub/riscv64/linux.h b/include/grub/riscv64/linux.h
> > > new file mode 100644
> > > index 000000000..29140e45e
> > > --- /dev/null
> > > +++ b/include/grub/riscv64/linux.h
> > > @@ -0,0 +1,43 @@
> > > +/*
> > > + *  GRUB  --  GRand Unified Bootloader
> > > + *  Copyright (C) 2018  Free Software Foundation, Inc.
> > > + *
> > > + *  GRUB is free software: you can redistribute it and/or modify
> > > + *  it under the terms of the GNU General Public License as published by
> > > + *  the Free Software Foundation, either version 3 of the License, or
> > > + *  (at your option) any later version.
> > > + *
> > > + *  GRUB is distributed in the hope that it will be useful,
> > > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > > + *  GNU General Public License for more details.
> > > + *
> > > + *  You should have received a copy of the GNU General Public License
> > > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > > + */
> > > +
> > > +#ifndef GRUB_RISCV64_LINUX_HEADER
> > > +#define GRUB_RISCV64_LINUX_HEADER 1
> > > +
> > > +#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
> > > +
> > > +#define GRUB_EFI_PE_MAGIC	0x5A4D
> > > +
> > > +/* From linux/Documentation/riscv/booting.txt */
> > > +struct linux_riscv_kernel_header
> > > +{
> > > +  grub_uint32_t code0;		/* Executable code */
> > > +  grub_uint32_t code1;		/* Executable code */
> > > +  grub_uint64_t text_offset;	/* Image load offset */
> > > +  grub_uint64_t res0;		/* reserved */
> > > +  grub_uint64_t res1;		/* reserved */
> > > +  grub_uint64_t res2;		/* reserved */
> > > +  grub_uint64_t res3;		/* reserved */
> > > +  grub_uint64_t res4;		/* reserved */
> > > +  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
> > > +  grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
> > > +};
> > > +
> > > +# define linux_arch_kernel_header linux_riscv_kernel_header
> > Ditto. I can fix it before committing this patch. Are you OK with that?
>
> Both again are 1:1 copies of the arm headers. If you think that this is bad
> coding style, please write a checkpatch script or add a travis check job for
> coding style problems. It will save everyone lots of work ;).

For sure but sadly I do not have a time to do that. If somebody here is
willing to do that then I can give some hints and review the patches.
However, I will do a favor for you. I will fix it before pushing the patches.

Daniel

