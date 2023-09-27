Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6B773E82CA5
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 15:24:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlWOP-0007z5-J9; Wed, 27 Sep 2023 11:24:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qlWOO-0007yw-NA
 for grub-devel@gnu.org; Wed, 27 Sep 2023 11:24:00 -0400
Received: from mail-ua1-x92e.google.com ([2607:f8b0:4864:20::92e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qlWON-0002er-0N
 for grub-devel@gnu.org; Wed, 27 Sep 2023 11:24:00 -0400
Received: by mail-ua1-x92e.google.com with SMTP id
 a1e0cc1a2514c-7aae07e7ba4so4523193241.1
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 08:23:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1695828238; x=1696433038; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=YQYS/pU7ernCbL5CLGYv/ub71GQlYPF+0tBgIuK/hQA=;
 b=fzkoCnpF628JdADWSIwL+lmzMvNPey2Q10dmR4IBOwNY0wKOeUh0Z6/GangLkJXGzf
 hecuPvQAdBCBnvnOtbaH/qM9vt20QLSz7nmWcUm4UrgtYpmaCR6EC+cYXJRmVEH0rlSG
 XMJogFX+M25dI/7r7qJg1VfQZelv+fPtLUbURoorf7HepFGL328IFKp+QsxFfEpeSFS6
 QzNmEA0Y8mSqrV1XXPLcdg+kXVwvj/7H/7Eel9XI5Cbzf/0GUbSknZ2V4syZXO8rmrKG
 Ea2Uv1gJQrqg7QfHEklE7FNW2ACew+thzvdVFT1Hd1aujiRkxHa2mLE/2aZGlgmgzA5w
 SytA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1695828238; x=1696433038;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=YQYS/pU7ernCbL5CLGYv/ub71GQlYPF+0tBgIuK/hQA=;
 b=FlB4WasjeyVKKOBKLt/C2luARVxnfwsjPpnyP7Dxdwl8G+xTEM8s9JtfcVAmj0voHe
 6uVgI4MrWdFIH5No1VVLbefySwoS2OY5eivD+ffKfRznuoivh0lrLNO3/SLCzWUiiXVw
 y7yjyGZXV0VicxSakligdwPwQeV164vJritIgiYzsRcgtIxA0fG7C+GywAEhwQS88Ora
 zEbMjerw0nwURMQGKsu5yoRWjbQJIRJCUS8mXiV40dD02g0+qLWFxiEfLvVcpkA0tKxX
 9bdJz+sSg7/BkmqdTBt4Z+rDmb+h9IhVQGopeVkIU9I6lU3R6G2K3CtI4EVkLX/u9QWj
 xPfw==
X-Gm-Message-State: AOJu0YxCZiTMeCWsTOpvAOEcwDQdoPduQo3udJ+4xTMz/r6Km0uN0WxK
 94p2H+oc2+TS35wnIfds1s0qMxtYh2ZTteQQG09Ipqr257Jnkg==
X-Google-Smtp-Source: AGHT+IE6tSx9NWBAzhc+AtCV4k5dcbhyw5tGX/6Hvu8mV9VfVMfo1nJPZcrdb7Ay5Y/UfodEiBp7/epFLlK/OGGhjNY=
X-Received: by 2002:a05:6122:a1b:b0:49a:a773:fe80 with SMTP id
 27-20020a0561220a1b00b0049aa773fe80mr1877670vkn.2.1695828237763; Wed, 27 Sep
 2023 08:23:57 -0700 (PDT)
MIME-Version: 1.0
References: <6bc32199-1d4e-c366-e589-2198804824b5@intel.com>
In-Reply-To: <6bc32199-1d4e-c366-e589-2198804824b5@intel.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 27 Sep 2023 17:23:47 +0200
Message-ID: <CAEaD8JNJUBounwvMohdy7Fda6q=vgP6cBu2wAiTX1y6SDPBVZw@mail.gmail.com>
Subject: Re: Relocation overflow on RISC-V with multi-range memory layout
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::92e;
 envelope-from=phcoder@gmail.com; helo=mail-ua1-x92e.google.com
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
Content-Type: multipart/mixed; boundary="===============6437920819621189494=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6437920819621189494==
Content-Type: multipart/alternative; boundary="000000000000b64b17060658c75f"

--000000000000b64b17060658c75f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

That is not the correct solution. Correct solution is to use trampoline
facility like e.g. ppc does. Can you post the full reproduction
instructions?

Le lun. 25 sept. 2023, 10:53, Wu, Fei <fei2.wu@intel.com> a =C3=A9crit :

> Hi All,
>
> I'm enabling PCIe passthrough on qemu riscv, the physical memory
> range between 3GB and 4GB is reserved. Therefore if guest has 4GB ram,
> two ranges are created as [2G, 3G) and [4G, 7G). More details can be
> found here:
>
> https://lore.kernel.org/all/CAKmqyKMtAzt5saCUMd4vXYfgAQibpzQJAhtTSuSb+yeK=
hcYpfw@mail.gmail.com/T/
>
> When run grub.efi from uefi shell, a relocation problem happened in
> grub_arch_dl_relocate_symbols() of grub-core/kern/riscv/dl.c:
>
>         case R_RISCV_CALL:
>         case R_RISCV_CALL_PLT:
>           {
>             grub_uint32_t *abs_place =3D place;
>             grub_ssize_t off =3D sym_addr - (grub_addr_t) place;
>             grub_uint32_t hi20, lo12;
>
>             if (off !=3D (grub_int32_t) off)
>               return grub_error (GRUB_ERR_BAD_MODULE, "relocation
> overflow");
>
> It requires `off' in the range of int32, but it's not enforced since the
> >4GB memory can be used. I'm not familiar with grub, but this patch does
> work for me:
>
> --- a/include/grub/riscv64/efi/memory.h
> +++ b/include/grub/riscv64/efi/memory.h
> @@ -1,6 +1,6 @@
>  #ifndef GRUB_MEMORY_CPU_HEADER
>  #include <grub/efi/memory.h>
>
> -#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffffffffULL
> +#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffffULL
>
> Any comments?
>
> Thanks,
> Fei.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b64b17060658c75f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">That is not the correct solution. Correct solution is to =
use trampoline facility like e.g. ppc does. Can you post the full reproduct=
ion instructions?</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" clas=
s=3D"gmail_attr">Le lun. 25 sept. 2023, 10:53, Wu, Fei &lt;<a href=3D"mailt=
o:fei2.wu@intel.com">fei2.wu@intel.com</a>&gt; a =C3=A9crit=C2=A0:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">Hi All,<br>
<br>
I&#39;m enabling PCIe passthrough on qemu riscv, the physical memory<br>
range between 3GB and 4GB is reserved. Therefore if guest has 4GB ram,<br>
two ranges are created as [2G, 3G) and [4G, 7G). More details can be<br>
found here:<br>
<a href=3D"https://lore.kernel.org/all/CAKmqyKMtAzt5saCUMd4vXYfgAQibpzQJAht=
TSuSb+yeKhcYpfw@mail.gmail.com/T/" rel=3D"noreferrer noreferrer" target=3D"=
_blank">https://lore.kernel.org/all/CAKmqyKMtAzt5saCUMd4vXYfgAQibpzQJAhtTSu=
Sb+yeKhcYpfw@mail.gmail.com/T/</a><br>
<br>
When run grub.efi from uefi shell, a relocation problem happened in<br>
grub_arch_dl_relocate_symbols() of grub-core/kern/riscv/dl.c:<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_RISCV_CALL:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_RISCV_CALL_PLT:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint32_t *abs_place =3D plac=
e;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ssize_t off =3D sym_addr - (=
grub_addr_t) place;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint32_t hi20, lo12;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (off !=3D (grub_int32_t) off)<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ER=
R_BAD_MODULE, &quot;relocation<br>
overflow&quot;);<br>
<br>
It requires `off&#39; in the range of int32, but it&#39;s not enforced sinc=
e the<br>
&gt;4GB memory can be used. I&#39;m not familiar with grub, but this patch =
does<br>
work for me:<br>
<br>
--- a/include/grub/riscv64/efi/memory.h<br>
+++ b/include/grub/riscv64/efi/memory.h<br>
@@ -1,6 +1,6 @@<br>
=C2=A0#ifndef GRUB_MEMORY_CPU_HEADER<br>
=C2=A0#include &lt;grub/efi/memory.h&gt;<br>
<br>
-#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffffffffULL<br>
+#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffffULL<br>
<br>
Any comments?<br>
<br>
Thanks,<br>
Fei.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000b64b17060658c75f--


--===============6437920819621189494==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6437920819621189494==--

