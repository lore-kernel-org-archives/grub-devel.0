Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1BC28CD6E71
	for <grub-devel@archiver.kernel.org>; Wed, 11 Oct 2023 13:51:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqZbh-00015r-8s; Wed, 11 Oct 2023 09:50:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qqZbY-00014l-LJ
 for grub-devel@gnu.org; Wed, 11 Oct 2023 09:50:28 -0400
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qqZbV-0003OV-8H
 for grub-devel@gnu.org; Wed, 11 Oct 2023 09:50:28 -0400
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-5a1d89ff4b9so107844a12.0
 for <grub-devel@gnu.org>; Wed, 11 Oct 2023 06:50:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1697032223; x=1697637023; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=wk/WwSZqyV7XEUI+2o5mzquEsIUUw7inUinNjGd6Mkg=;
 b=Q/S4SdD3ZQUXs4AXAS/QWbIYRlApvV9nMElDZICgb1Ji1EqM1x90ixIesSHVm6EWTz
 wCTmAI72vKuSpdA3b1F/oNT0G2+2qajJ0JW+MZYxQf44H8f9baVCEr5JXSZcNbAEGgqD
 3SEKQLbHhOMsg/vvYPr+4QXCl3O+zsmKy4mkxiQBhYAcZaF5CICl18nl1uAsBBg4NFxC
 f8/tp8rYqy5Ect12cHfLyLdGsFjMTeC/UGjBtuIHQMCRvXGqosXfYUQfU8hQYSHnjH9v
 m+VUq9E9lxWDjqZYQUPvFL62fTPVq2f7+jEkw03tl3d5g90F/4mtAnhfvLbsuzU7BQwq
 A4Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1697032223; x=1697637023;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=wk/WwSZqyV7XEUI+2o5mzquEsIUUw7inUinNjGd6Mkg=;
 b=VsoDZ+GKPR0l5fMorDD8agJ64Ar1CkGzF1mTosRyJpF+x0CHNXOg5+smvQJw15c6c2
 LRzRL82iCbkLdrZavo7UQdlldbDs/VC1P27+RepKz8qr3ndA4uRjBzcpL5D14xYL2Jtm
 m66QNng/wQEpmxLs45WBxZaoRGCZLJkyVDQO6t5xlCUPJMLHfgpCZrhEndpHOgtcdAek
 Xig4wh/whShMDUu20SOSEzrRpzJJVVKiVWp3/T/Hv/U0PzeFCDSvxNeZ9vh2TxNE09dY
 598UfOR9lGPjOW+IIjwBGlWW8tVRZxZaPhbnhIY4oyCKx+cQyJP2UjniMHNkhXDBnCGj
 a9FQ==
X-Gm-Message-State: AOJu0Yy/WQGYtLHrVgV6Z/uCJKyUVBWAdo5Y7ak9Q2VmJH7LDHxNiK9E
 smB4vMe31z1o/A9fBQN8jG1jEBvkcfsrn7vvkxwTy5Thdx/JfA==
X-Google-Smtp-Source: AGHT+IEORBaRDgawWOJg6ejxE533qUieO8Ed+IuS4HQxP75FYfb09EWMd0vS/e3ky0aUG9m9JuVyVhEpjqauB/qvPV4=
X-Received: by 2002:a17:90b:3907:b0:273:e255:2235 with SMTP id
 ob7-20020a17090b390700b00273e2552235mr15859052pjb.49.1697032223108; Wed, 11
 Oct 2023 06:50:23 -0700 (PDT)
MIME-Version: 1.0
References: <6bc32199-1d4e-c366-e589-2198804824b5@intel.com>
 <CAEaD8JNJUBounwvMohdy7Fda6q=vgP6cBu2wAiTX1y6SDPBVZw@mail.gmail.com>
 <91b9bb2e-61b1-9529-f6ce-95f40d9d45b1@intel.com>
 <5b80a41e-9ff9-9ce2-c050-4410c66b9171@intel.com>
In-Reply-To: <5b80a41e-9ff9-9ce2-c050-4410c66b9171@intel.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 11 Oct 2023 15:50:12 +0200
Message-ID: <CAEaD8JNqMkhPkwLb+xf1c=2fsoixTuTcoWH-d75DcU+NqvGJHw@mail.gmail.com>
Subject: Re: Relocation overflow on RISC-V with multi-range memory layout
To: "Wu, Fei" <fei2.wu@intel.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x534.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============8468032036279300292=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8468032036279300292==
Content-Type: multipart/alternative; boundary="000000000000d4b5190607711a46"

--000000000000d4b5190607711a46
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 11 oct. 2023, 12:20, Wu, Fei <fei2.wu@intel.com> a =C3=A9crit :

> On 10/9/2023 11:14 AM, Wu, Fei wrote:
> > On 9/27/2023 11:23 PM, Vladimir 'phcoder' Serbinenko wrote:
> >> That is not the correct solution. Correct solution is to use trampolin=
e
> >> facility like e.g. ppc does. Can you post the full reproduction
> >> instructions?
> >>
> Hi Vladimir,
>
> Could you please explain a little more about why this is not good, and
> how does the trampoline address that? IIUC, x86_64 sets
> GRUB_EFI_MAX_USABLE_ADDRESS to 0xffffffff for the same reason.
>
x86_64 reason is different. It's because some EFI implementations don't map
RAM above 4GiB contrary to the spec.
Trampolines are small piece of code that is inserted by linker to provide
absolute jump. Trampolines are always allocated together with the module
and so they are reachable by relative jump. Basically what they do then is:
ptr=3D&symbol;
return (*ptr) (...);
On most platforms that translates to a load+register jump. Let me see if I
can do it quickly. Will you be able to test?

>
> Thanks,
> Fei.
>
> > 1. prepare the host for pcie passthrough, e.g. on ubuntu, put something
> > like the following to kernel cmd, the pci ids are the pci devices to
> > passthrough:
> >       intel_iommu=3Don iommu=3Dpt vfio-pci.ids=3D10de:0f02,10de:0e08
> >
> > 2. apply the patch mentioned below to qemu commit ccb86f079a9e4
> > 3. run qemu as follows:
> >
> > qemu-system-riscv64
> >  -nographic \
> >  -M virt,pflash0=3Dpflash0,pflash1=3Dpflash1,acpi=3Doff \
> >  -m 3G -smp 2 \
> >  -blockdev
> > node-name=3Dpflash0,driver=3Dfile,read-only=3Don,filename=3DRISCV_VIRT_=
CODE.fd \
> >  -blockdev node-name=3Dpflash1,driver=3Dfile,filename=3DRISCV_VIRT_VARS=
.fd \
> >  -device vfio-pci,host=3D01:00.0 -device vfio-pci,host=3D01:00.1 \
> >  -device virtio-blk-device,drive=3Dhd0 \
> >  -drive file=3Dfat:rw:/home/wufei/src/fat,id=3Dhd0
> >
> > 4. build and put grub.efi to the directory 'fat'
> > 5. on uefi shell, run grub.efi
> >
> > Thanks,
> > Fei.
> >
> >> Le lun. 25 sept. 2023, 10:53, Wu, Fei <fei2.wu@intel.com
> >> <mailto:fei2.wu@intel.com>> a =C3=A9crit :
> >>
> >>     Hi All,
> >>
> >>     I'm enabling PCIe passthrough on qemu riscv, the physical memory
> >>     range between 3GB and 4GB is reserved. Therefore if guest has 4GB
> ram,
> >>     two ranges are created as [2G, 3G) and [4G, 7G). More details can =
be
> >>     found here:
> >>
> https://lore.kernel.org/all/CAKmqyKMtAzt5saCUMd4vXYfgAQibpzQJAhtTSuSb+yeK=
hcYpfw@mail.gmail.com/T/
> <
> https://lore.kernel.org/all/CAKmqyKMtAzt5saCUMd4vXYfgAQibpzQJAhtTSuSb+yeK=
hcYpfw@mail.gmail.com/T/
> >
> >>
> >>     When run grub.efi from uefi shell, a relocation problem happened i=
n
> >>     grub_arch_dl_relocate_symbols() of grub-core/kern/riscv/dl.c:
> >>
> >>             case R_RISCV_CALL:
> >>             case R_RISCV_CALL_PLT:
> >>               {
> >>                 grub_uint32_t *abs_place =3D place;
> >>                 grub_ssize_t off =3D sym_addr - (grub_addr_t) place;
> >>                 grub_uint32_t hi20, lo12;
> >>
> >>                 if (off !=3D (grub_int32_t) off)
> >>                   return grub_error (GRUB_ERR_BAD_MODULE, "relocation
> >>     overflow");
> >>
> >>     It requires `off' in the range of int32, but it's not enforced
> since the
> >>     >4GB memory can be used. I'm not familiar with grub, but this patc=
h
> does
> >>     work for me:
> >>
> >>     --- a/include/grub/riscv64/efi/memory.h
> >>     +++ b/include/grub/riscv64/efi/memory.h
> >>     @@ -1,6 +1,6 @@
> >>      #ifndef GRUB_MEMORY_CPU_HEADER
> >>      #include <grub/efi/memory.h>
> >>
> >>     -#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffffffffULL
> >>     +#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffffULL
> >>
> >>     Any comments?
> >>
> >>     Thanks,
> >>     Fei.
> >>
> >>     _______________________________________________
> >>     Grub-devel mailing list
> >>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >>     https://lists.gnu.org/mailman/listinfo/grub-devel
> >>     <https://lists.gnu.org/mailman/listinfo/grub-devel>
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>

--000000000000d4b5190607711a46
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mer. 11 oct. 2023, 12:20, Wu, Fei &lt;<a href=3D"ma=
ilto:fei2.wu@intel.com">fei2.wu@intel.com</a>&gt; a =C3=A9crit=C2=A0:<br></=
div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">On 10/9/2023 11:14 AM, Wu, Fei wrote:<br=
>
&gt; On 9/27/2023 11:23 PM, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br=
>
&gt;&gt; That is not the correct solution. Correct solution is to use tramp=
oline<br>
&gt;&gt; facility like e.g. ppc does. Can you post the full reproduction<br=
>
&gt;&gt; instructions?<br>
&gt;&gt;<br>
Hi Vladimir,<br>
<br>
Could you please explain a little more about why this is not good, and<br>
how does the trampoline address that? IIUC, x86_64 sets<br>
GRUB_EFI_MAX_USABLE_ADDRESS to 0xffffffff for the same reason.<br></blockqu=
ote></div></div><div dir=3D"auto">x86_64 reason is different. It&#39;s beca=
use some EFI implementations don&#39;t map RAM above 4GiB contrary to the s=
pec.=C2=A0</div><div dir=3D"auto">Trampolines are small piece of code that =
is inserted by linker to provide absolute jump. Trampolines are always allo=
cated together with the module and so they are reachable by relative jump. =
Basically what they do then is:</div><div dir=3D"auto">ptr=3D&amp;symbol;</=
div><div dir=3D"auto">return (*ptr) (...);</div><div dir=3D"auto">On most p=
latforms that translates to a load+register jump. Let me see if I can do it=
 quickly. Will you be able to test?</div><div dir=3D"auto"><div class=3D"gm=
ail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex">
<br>
Thanks,<br>
Fei.<br>
<br>
&gt; 1. prepare the host for pcie passthrough, e.g. on ubuntu, put somethin=
g<br>
&gt; like the following to kernel cmd, the pci ids are the pci devices to<b=
r>
&gt; passthrough:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0intel_iommu=3Don iommu=3Dpt vfio-pci.ids=3D1=
0de:0f02,10de:0e08<br>
&gt; <br>
&gt; 2. apply the patch mentioned below to qemu commit ccb86f079a9e4<br>
&gt; 3. run qemu as follows:<br>
&gt; <br>
&gt; qemu-system-riscv64<br>
&gt;=C2=A0 -nographic \<br>
&gt;=C2=A0 -M virt,pflash0=3Dpflash0,pflash1=3Dpflash1,acpi=3Doff \<br>
&gt;=C2=A0 -m 3G -smp 2 \<br>
&gt;=C2=A0 -blockdev<br>
&gt; node-name=3Dpflash0,driver=3Dfile,read-only=3Don,filename=3DRISCV_VIRT=
_CODE.fd \<br>
&gt;=C2=A0 -blockdev node-name=3Dpflash1,driver=3Dfile,filename=3DRISCV_VIR=
T_VARS.fd \<br>
&gt;=C2=A0 -device vfio-pci,host=3D01:00.0 -device vfio-pci,host=3D01:00.1 =
\<br>
&gt;=C2=A0 -device virtio-blk-device,drive=3Dhd0 \<br>
&gt;=C2=A0 -drive file=3Dfat:rw:/home/wufei/src/fat,id=3Dhd0<br>
&gt; <br>
&gt; 4. build and put grub.efi to the directory &#39;fat&#39;<br>
&gt; 5. on uefi shell, run grub.efi<br>
&gt; <br>
&gt; Thanks,<br>
&gt; Fei.<br>
&gt; <br>
&gt;&gt; Le lun. 25 sept. 2023, 10:53, Wu, Fei &lt;<a href=3D"mailto:fei2.w=
u@intel.com" target=3D"_blank" rel=3D"noreferrer">fei2.wu@intel.com</a><br>
&gt;&gt; &lt;mailto:<a href=3D"mailto:fei2.wu@intel.com" target=3D"_blank" =
rel=3D"noreferrer">fei2.wu@intel.com</a>&gt;&gt; a =C3=A9crit=C2=A0:<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0Hi All,<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0I&#39;m enabling PCIe passthrough on qemu riscv=
, the physical memory<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0range between 3GB and 4GB is reserved. Therefor=
e if guest has 4GB ram,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0two ranges are created as [2G, 3G) and [4G, 7G)=
. More details can be<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0found here:<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"https://lore.kernel.org/all/CAKmqyKM=
tAzt5saCUMd4vXYfgAQibpzQJAhtTSuSb+yeKhcYpfw@mail.gmail.com/T/" rel=3D"noref=
errer noreferrer" target=3D"_blank">https://lore.kernel.org/all/CAKmqyKMtAz=
t5saCUMd4vXYfgAQibpzQJAhtTSuSb+yeKhcYpfw@mail.gmail.com/T/</a> &lt;<a href=
=3D"https://lore.kernel.org/all/CAKmqyKMtAzt5saCUMd4vXYfgAQibpzQJAhtTSuSb+y=
eKhcYpfw@mail.gmail.com/T/" rel=3D"noreferrer noreferrer" target=3D"_blank"=
>https://lore.kernel.org/all/CAKmqyKMtAzt5saCUMd4vXYfgAQibpzQJAhtTSuSb+yeKh=
cYpfw@mail.gmail.com/T/</a>&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0When run grub.efi from uefi shell, a relocation=
 problem happened in<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0grub_arch_dl_relocate_symbols() of grub-core/ke=
rn/riscv/dl.c:<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_RISCV_CALL:<=
br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_RISCV_CALL_P=
LT:<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_=
uint32_t *abs_place =3D place;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_=
ssize_t off =3D sym_addr - (grub_addr_t) place;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_=
uint32_t hi20, lo12;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (o=
ff !=3D (grub_int32_t) off)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 return grub_error (GRUB_ERR_BAD_MODULE, &quot;relocation<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0overflow&quot;);<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0It requires `off&#39; in the range of int32, bu=
t it&#39;s not enforced since the<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0&gt;4GB memory can be used. I&#39;m not familia=
r with grub, but this patch does<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0work for me:<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0--- a/include/grub/riscv64/efi/memory.h<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0+++ b/include/grub/riscv64/efi/memory.h<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0@@ -1,6 +1,6 @@<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0#ifndef GRUB_MEMORY_CPU_HEADER<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0#include &lt;grub/efi/memory.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0-#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffff=
ffffULL<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0+#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffff=
ULL<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0Any comments?<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0Thanks,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0Fei.<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0_______________________________________________=
<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0Grub-devel mailing list<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"mailto:Grub-devel@gnu.org" target=3D=
"_blank" rel=3D"noreferrer">Grub-devel@gnu.org</a> &lt;mailto:<a href=3D"ma=
ilto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">Grub-devel@gn=
u.org</a>&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"https://lists.gnu.org/mailman/listin=
fo/grub-devel" rel=3D"noreferrer noreferrer" target=3D"_blank">https://list=
s.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"https://lists.gnu.org/mailman/li=
stinfo/grub-devel" rel=3D"noreferrer noreferrer" target=3D"_blank">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a>&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"nor=
eferrer">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/=
listinfo/grub-devel</a><br>
&gt; <br>
<br>
</blockquote></div></div></div>

--000000000000d4b5190607711a46--


--===============8468032036279300292==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8468032036279300292==--

