Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2rms-0001wY-Q8
	for mharc-grub-devel@gnu.org; Wed, 07 Dec 2022 05:36:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1p2rmb-0001l5-P3
 for grub-devel@gnu.org; Wed, 07 Dec 2022 05:36:13 -0500
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1p2rmW-00065O-Ve
 for grub-devel@gnu.org; Wed, 07 Dec 2022 05:36:09 -0500
Received: from loongson.cn (unknown [192.168.200.1])
 by gateway (Coremail) with SMTP id _____8DxvuuMbJBjGcwDAA--.9073S3;
 Wed, 07 Dec 2022 18:35:56 +0800 (CST)
Received: from [10.40.24.8] (unknown [192.168.200.1])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8AxkOKKbJBjxy4nAA--.17019S2; 
 Wed, 07 Dec 2022 18:35:54 +0800 (CST)
Message-ID: <235c218774e535a3b620294b7f817ff74a59f39d.camel@loongson.cn>
Subject: Re: [PATCH v2 2/2] efi: Put Linux specific magic number in the DOS
 header
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: linux-efi@vger.kernel.org, Huacai Chen <chenhuacai@kernel.org>, Atish
 Patra <atishp@rivosinc.com>, Heinrich Schuchardt
 <heinrich.schuchardt@canonical.com>,  Daniel Kiper
 <daniel.kiper@oracle.com>, Leif Lindholm <quic_llindhol@quicinc.com>
Date: Wed, 07 Dec 2022 18:35:54 +0800
In-Reply-To: <CAMj1kXGQdYxAMvDZWMbXzo-yMP_1+0BLZSrVnz3XqMg+hJ_u6g@mail.gmail.com>
References: <20221129175616.2089294-1-ardb@kernel.org>
 <20221129175616.2089294-3-ardb@kernel.org>
 <2c6ef81cda85345585cafbbbf9214e38fd7ca369.camel@loongson.cn>
 <CAMj1kXGQdYxAMvDZWMbXzo-yMP_1+0BLZSrVnz3XqMg+hJ_u6g@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.1 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8AxkOKKbJBjxy4nAA--.17019S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQANCGOPMOcZIwAAsF
X-Coremail-Antispam: 1Uk129KBjvJXoWxuFWDKry5ZFW5Wr4DZFyrZwb_yoW3CF17pF
 ykJFyUGryDJr1rJw1Utr1UuFyUZr4UJ3WUXr15JFy8Jryqgr1jqr1UXr1YgFyUJr4rJr1j
 qr15JFy7ZF1UJrJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 qI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUIcSsGvfJTRUUU
 b8AFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4
 AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF
 7I0E14v26r1j6r4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x
 0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE
 44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26rWlOx8S6xCaFVCjc4
 AY6r1j6r4UM4x0Y48IcVAKI48JMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_
 WwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4
 vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IY
 x2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26c
 xKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAF
 wI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7xRE6wZ7UUUUU==
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_SBL_CSS=3.335,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 07 Dec 2022 10:36:20 -0000

=E5=9C=A8 2022-12-07=E6=98=9F=E6=9C=9F=E4=B8=89=E7=9A=84 09:06 +0100=EF=BC=
=8CArd Biesheuvel=E5=86=99=E9=81=93=EF=BC=9A
> On Wed, 7 Dec 2022 at 08:51, Xiaotian Wu <wuxiaotian@loongson.cn>
> wrote:
> >=20
> > =E5=9C=A8 2022-11-29=E6=98=9F=E6=9C=9F=E4=BA=8C=E7=9A=84 18:56 +0100=EF=
=BC=8CArd Biesheuvel=E5=86=99=E9=81=93=EF=BC=9A
> > > GRUB currently relies on the magic number in the image header of
> > > ARM
> > > and
> > > arm64 EFI kernel images to decide whether or not the image in
> > > question
> > > is a bootable kernel.
> > >=20
> > > However, the purpose of the magic number is to identify the image
> > > as
> > > one
> > > that implements the bare metal boot protocol, and so GRUB, which
> > > only
> > > does EFI boot, can only boot images that could potentially be
> > > booted
> > > in
> > > a non-EFI manner as well.
> > >=20
> > > This is problematic for the new zboot decompressor image format,
> > > as
> > > it
> > > can only boot in EFI mode, and must therefore not use the bare
> > > metal
> > > boot magic number in its header.
> > >=20
> > > For this reason, the strict magic number was dropped from GRUB,
> > > to
> > > permit essentially any kind of EFI executable to be booted via
> > > the
> > > 'linux' command, blurring the line between the linux loader and
> > > the
> > > chainloader.
> > >=20
> > > So let's use the same field in the DOS header that RISC-V and
> > > arm64
> > > already use for their 'bare metal' magic numbers to store a
> > > 'generic
> > > Linux kernel' magic number, which can be used to identify
> > > bootable
> > > kernel images in PE format which don't necessarily implement a
> > > bare
> > > metal boot protocol in the same binary. Note that, in the context
> > > of
> > > EFI, the MSDOS header is only described in terms of the fields
> > > that
> > > it
> > > shares with the hybrid PE/COFF image format, (i.e., the magic
> > > number
> > > at
> > > offset #0 and the PE header offset at byte offset #0x3c). Since
> > > we
> > > aim
> > > for compatibility with EFI only, and not with MS-DOS or MS-
> > > Windows,
> > > we
> > > can use the remaining space in the MS-DOS header however we want.
> > >=20
> > > Let's set the generic magic number for x86 images as well:
> > > existing
> > > bootloaders already have their own methods to identify x86 Linux
> > > images
> > > that can be booted in a non-EFI manner, and having the magic
> > > number
> > > in
> > > place there will ease any future transitions in loader
> > > implementations
> > > to merge the x86 and non-x86 EFI boot paths.
> > >=20
> > > Note that 32-bit ARM already uses the same location in the header
> > > for
> > > a
> > > different purpose, but the ARM support is already widely
> > > implemented
> > > and
> > > the EFI zboot decompressor is not available on ARM anyway, so we
> > > just
> > > disregard it here.
> > >=20
> > > Cc: Huacai Chen <chenhuacai@kernel.org>
> > > Cc: Atish Patra <atishp@rivosinc.com>
> > > Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> > > Cc: Daniel Kiper <daniel.kiper@oracle.com>
> > > Cc: Leif Lindholm <quic_llindhol@quicinc.com>
> > > Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> > > ---
> > > =C2=A0arch/loongarch/kernel/head.S=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 3 ++-
> > > =C2=A0arch/x86/boot/header.S=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 3 ++-
> > > =C2=A0drivers/firmware/efi/libstub/zboot-header.S | 3 ++-
> > > =C2=A0include/linux/pe.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 7 +++++++
> > > =C2=A04 files changed, 13 insertions(+), 3 deletions(-)
> > >=20
> > > diff --git a/arch/loongarch/kernel/head.S
> > > b/arch/loongarch/kernel/head.S
> > > index 84970e2666588963..caa74439700eee93 100644
> > > --- a/arch/loongarch/kernel/head.S
> > > +++ b/arch/loongarch/kernel/head.S
> > > @@ -25,7 +25,8 @@ _head:
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .dword=C2=A0 kernel_entry=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Kerne=
l entry point */
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .dword=C2=A0 _end - _text=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Kerne=
l image effective
> > > size */
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .quad=C2=A0=C2=A0 0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Kernel image load
> > > offset
> > > from start of RAM */
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .org=C2=A0=C2=A0=C2=A0 0x3c=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* 0x20 ~ 0x3b reserved
> > > */
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .org=C2=A0=C2=A0=C2=A0 0x38=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* 0x20 ~ 0x38 reserved
> > > */
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .long=C2=A0=C2=A0 LINUX_PE_MAGI=
C
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .long=C2=A0=C2=A0 pe_heade=
r - _head=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Offset to the PE
> > > header */
> > >=20
> > > =C2=A0pe_header:
> > > diff --git a/arch/x86/boot/header.S b/arch/x86/boot/header.S
> > > index f912d777013052ea..be8f78a7ee325475 100644
> > > --- a/arch/x86/boot/header.S
> > > +++ b/arch/x86/boot/header.S
> > > @@ -80,10 +80,11 @@ bs_die:
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ljmp=C2=A0=C2=A0=C2=A0 $0x=
f000,$0xfff0
> > >=20
> > > =C2=A0#ifdef CONFIG_EFI_STUB
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .org=C2=A0=C2=A0=C2=A0 0x3c
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .org=C2=A0=C2=A0=C2=A0 0x38
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 #
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # Offset to the PE header.
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 #
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .long=C2=A0=C2=A0 LINUX_PE_MAGI=
C
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .long=C2=A0=C2=A0 pe_heade=
r
> > > =C2=A0#endif /* CONFIG_EFI_STUB */
> > >=20
> > > diff --git a/drivers/firmware/efi/libstub/zboot-header.S
> > > b/drivers/firmware/efi/libstub/zboot-header.S
> > > index bc2d7750d7f14174..ec4525d40e0cf6d6 100644
> > > --- a/drivers/firmware/efi/libstub/zboot-header.S
> > > +++ b/drivers/firmware/efi/libstub/zboot-header.S
> > > @@ -20,7 +20,8 @@ __efistub_efi_zboot_header:
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .long=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 __efistub__gzdata_size - 12=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > > //
> > > payload size
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .long=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0, 0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > > //
> > > reserved
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .asciz=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 COMP_TYPE=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0
> > > //
> > > compression type
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .org=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .Ldoshdr + 0x3c
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .org=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .Ldoshdr + 0x38
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .long=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 LINUX_PE_MAGIC
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .long=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .Lpehdr - .Ldoshdr=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > > // PE
> > > header offset
> > >=20
> > > =C2=A0.Lpehdr:
> > > diff --git a/include/linux/pe.h b/include/linux/pe.h
> > > index 056a1762de904fc1..1db4c944efd78f51 100644
> > > --- a/include/linux/pe.h
> > > +++ b/include/linux/pe.h
> > > @@ -31,6 +31,13 @@
> > > =C2=A0#define LINUX_EFISTUB_MAJOR_VERSION=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x1
> > > =C2=A0#define LINUX_EFISTUB_MINOR_VERSION=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x1
> > >=20
> > > +/*
> > > + * LINUX_PE_MAGIC appears at offset 0x38 into the MSDOS header
> > > of
> > > EFI bootable
> > > + * Linux kernel images that target the architecture as specified
> > > by
> > > the PE/COFF
> > > + * header machine type field.
> > > + */
> > > +#define LINUX_PE_MAGIC 0x818223cd
> > > +
> > > =C2=A0#define MZ_MAGIC=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x5a4d=C2=
=A0 /* "MZ" */
> > >=20
> > > =C2=A0#define PE_MAGIC=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x00004550=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 /* "PE\0\0" */
> >=20
> >=20
> > As far as I know, Archlinux automatically generates initramfs
> > according
> > to the version number in the kernel file. The latest generic
> > compressed
> > EFI designs do not seem to provide kernel version number
> > information.
>=20
> No, but nor do the gzip'ed images arm64 uses today, and the script
> seems take care of that.
>=20
> The EFI zboot image has metadata in the header, so the script can
> decompress it and grep for the version number it it needs to.

I tested it, and the decompression can be completed, thank you.
>=20
> > This may change the usage habits of Archlinux users. Is it possible
> > to
> > add the kernel version number to vmlinuz.efi?
> >=20
> > https://gitlab.archlinux.org/archlinux/mkinitcpio/mkinitcpio/-/blob/mas=
ter/functions#L209
> >=20
>=20
> The current header doesn't have that so I don't think EFI zboot
> should
> be adding it either.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--=20
Best Regards
Xiaotian Wu


