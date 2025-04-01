Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09BF2C36017
	for <grub-devel@archiver.kernel.org>; Tue,  1 Apr 2025 10:35:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tzYy9-0001E9-BR; Tue, 01 Apr 2025 06:35:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tzYy6-000181-HI
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:35:42 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tzYy4-00049E-8B
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:35:42 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-30eef9ce7feso3570291fa.0
 for <grub-devel@gnu.org>; Tue, 01 Apr 2025 03:35:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743503738; x=1744108538; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=KErD3tY5SH1fMAEK7KFtOPepkD+sGQGHJzR+ly7+uRE=;
 b=Xyo4sDB1BjxGhDQeqFhx+eVrDU507lXa5ogWvyTWE/bSdMilVp40dYhADw6UA/hPDD
 lv2TgyDSx/yyRH7Dqm6Us8EnCerqosKZ/tEaLLIoPdBUYftv3/G3tBq66zrkW3DcMTw8
 rmkpzLO1HTS2NTaAbG505HPWQYMfHWrAT5sjlE/qTw18dxxVecxEimx+XCSzvhbfQlbc
 sFDYgXpxsTrOHEBshfSz3n/ohaINlLabig7fBEfXWDzWRrONDbEhlGmTBdiZfcY6hly1
 RoWyMHLd6SaSAP/dOkYdtsJ5Y+EaenCJxOp3TT/9o1MX5VI9wBoslHjQGIvwd19uLBHd
 g6yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743503738; x=1744108538;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=KErD3tY5SH1fMAEK7KFtOPepkD+sGQGHJzR+ly7+uRE=;
 b=ZsD3sS97DY/qOkQT7YXDJNe+NTqAlLH47eMijdwlrI0oyrY8Y2rFWczaqONkdb8KKx
 sv9TbTIQQI43AIH0EKcuHgxNcaKhV8u8CfnOmEOjb/lJXMqjI13mlU9rD1om3oIJabOM
 cIoR85fAwVdi12JM8FImKkCtEDVgKs8uVWPVOIfST5AD+hyzuoPYPGijH6ySGzZPQUVW
 OHTqOO+nlvZvq7QxixR9AcmteyhYOxlQ+ZFubnSc6JoAoENxoe9Gt2jCvfDU4YpzpZ+j
 PO9blVp7n2ZiSW+dCdo/uARTAFCwokKLRIdehJYaHxrpZ85w6SqSrEJ4vIAuDsldv4Bw
 j9yg==
X-Gm-Message-State: AOJu0Yyyv2AvX/evi9jarCN9EMYTNY+t0UV2D70e0U7ZLv/ObRLhECoU
 rBDiT9N+Y7OFSeqEtaythc3/P2DuddIPLJ3lPI/oOwD24dHZg4mlfNC2lVGogFLSKi3zK8vwwjz
 DMfnjv2S3NFguOozISxV3kNzYK68=
X-Gm-Gg: ASbGnctrQsijnlSpsOcEHLPA1KuBWCkQ/+paJPpxPrrrJgaK2oJjfmU+YvsbFuH+xRn
 OXFrnJemydH7wp6sVCXSKmsleIeZYeHzDMuwSnRRcXiU1f7770TIE5CbVzUDEyVW+C9Mz4Mssvz
 GzxOgxv5M2fomY9QQSQPybEJ7xNpBpBGfZ9/U=
X-Google-Smtp-Source: AGHT+IGrVaofnfduifQSkgl8HDtv4X2cii1SU0oHHBg63qUwHQxAfalZS7K1zQz/pycJ/3NGN+7fPQTQKrzWeb2w9Cs=
X-Received: by 2002:a2e:9a0b:0:b0:30b:be23:3ad with SMTP id
 38308e7fff4ca-30de0248a20mr40128571fa.10.1743503737632; Tue, 01 Apr 2025
 03:35:37 -0700 (PDT)
MIME-Version: 1.0
References: <20250325071516.1239583-1-alec.r.brown@oracle.com>
 <20250325071516.1239583-4-alec.r.brown@oracle.com>
 <CAEaD8JN+RzUGxY3q_9kpUgmSNxCjsWC6q=fweRVKNNYAnduQYQ@mail.gmail.com>
 <IA1PR10MB68301BE778ED45723089760FBCA12@IA1PR10MB6830.namprd10.prod.outlook.com>
In-Reply-To: <IA1PR10MB68301BE778ED45723089760FBCA12@IA1PR10MB6830.namprd10.prod.outlook.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 1 Apr 2025 13:35:27 +0300
X-Gm-Features: AQ5f1JrN5DfEqEcVnAC4tBNmZkD_bkgqyDzwQrTNYZRi_pPIpiOsUkc3Hs1k8KY
Message-ID: <CAEaD8JOyLp-yvy1cB+m8RMgytJK_QyOjJkqGtX-Njvh_pcrM9g@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] blsuki: Add uki command to load Unified Kernel
 Image entries
To: Alec Brown <alec.r.brown@oracle.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 christopher.obbard@linaro.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>, 
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>, 
 Ross Philipson <ross.philipson@oracle.com>, 93sam@debian.org
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22f.google.com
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
Content-Type: multipart/mixed; boundary="===============3123921712549855534=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3123921712549855534==
Content-Type: multipart/alternative; boundary="000000000000f240290631b5187e"

--000000000000f240290631b5187e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 27 mars 2025, 23:44, Alec Brown <alec.r.brown@oracle.com> a =C3=A9c=
rit :

> On Wed, Mar 26, 2025 at 5:43 AM, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
> >>
> >>
> >>
> >> +#ifdef GRUB_MACHINE_EFI
> >> +#include <grub/efi/efi.h>
> >> +#include <grub/efi/disk.h>
> >> +#include <grub/efi/pe32.h>
> >> +#endif
> >> +
> >>
> > Can UKI work without EFI? I think of scenario of putting e.g. EFI disk
> into
> > coreboot or BIOS machine.
>
> No UKI only works EFI systems.
>

Can GRUB parse image and get kernel and initrd out of it and load like
Linux? What prevents add doing so. This is not a problem for this patch per
se but I want to understand

>
> >>
> > What's the purpose of fallback? It's not what user/script has requested=
.
> It
> > needs to be at very least disableable
>
> The fallback code was from some of the old blscfg code I was working with
> and
> I added the UKI default directory. I'll add an option in case the user
> wants
> this behavior.
>
> >
> >>
> >>
> >> +       }
> >> +      else if (cmd_type =3D=3D GRUB_UKI_CMD)
> >> +       {
> >> +#ifdef GRUB_MACHINE_EFI
> >> +         grub_efi_loaded_image_t *image;
> >> +         image =3D grub_efi_get_loaded_image (grub_efi_image_handle);
> >> +         devid =3D grub_efidisk_get_device_name (image->device_handle=
);
> >> +#endif
> >>
> > This uses grub image location. What about a scenario when booted from
> > external drive and I want to boot into install on primary disk?
>
> Maybe I might not understand this scenario very well, but would it be
> better
> to load the UKI directory using the "--path" option? This bit of code is
> trying to locate the EFI system partition of the default directory. I'm n=
ot
> entirely sure the best way to find the default directory if it were to be
> on
> a different drive.
>
Does --path disable default path scanning?

--000000000000f240290631b5187e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 27 mars 2025, 23:44, Ale=
c Brown &lt;<a href=3D"mailto:alec.r.brown@oracle.com">alec.r.brown@oracle.=
com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On =
Wed, Mar 26, 2025 at 5:43 AM, Vladimir &#39;phcoder&#39; Serbinenko &lt;<a =
href=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=3D"noreferrer">phco=
der@gmail.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; +#ifdef GRUB_MACHINE_EFI<br>
&gt;&gt; +#include &lt;grub/efi/efi.h&gt;<br>
&gt;&gt; +#include &lt;grub/efi/disk.h&gt;<br>
&gt;&gt; +#include &lt;grub/efi/pe32.h&gt;<br>
&gt;&gt; +#endif<br>
&gt;&gt; +<br>
&gt;&gt;<br>
&gt; Can UKI work without EFI? I think of scenario of putting e.g. EFI disk=
 into<br>
&gt; coreboot or BIOS machine.<br>
<br>
No UKI only works EFI systems.<br></blockquote></div></div><div dir=3D"auto=
"><br></div><div dir=3D"auto">Can GRUB parse image and get kernel and initr=
d out of it and load like Linux? What prevents add doing so. This is not a =
problem for this patch per se but I want to understand</div><div dir=3D"aut=
o"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex"><br>
&gt;&gt;<br>
&gt; What&#39;s the purpose of fallback? It&#39;s not what user/script has =
requested. It<br>
&gt; needs to be at very least disableable<br>
<br>
The fallback code was from some of the old blscfg code I was working with a=
nd<br>
I added the UKI default directory. I&#39;ll add an option in case the user =
wants<br>
this behavior.<br>
<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 else if (cmd_type =3D=3D GRUB_UKI_CMD)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; +#ifdef GRUB_MACHINE_EFI<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_loaded_image_t *image;=
<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image =3D grub_efi_get_loaded_i=
mage (grub_efi_image_handle);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0devid =3D grub_efidisk_get_devi=
ce_name (image-&gt;device_handle);<br>
&gt;&gt; +#endif<br>
&gt;&gt;<br>
&gt; This uses grub image location. What about a scenario when booted from<=
br>
&gt; external drive and I want to boot into install on primary disk?<br>
<br>
Maybe I might not understand this scenario very well, but would it be bette=
r<br>
to load the UKI directory using the &quot;--path&quot; option? This bit of =
code is<br>
trying to locate the EFI system partition of the default directory. I&#39;m=
 not<br>
entirely sure the best way to find the default directory if it were to be o=
n<br>
a different drive.<br></blockquote></div></div><div dir=3D"auto">Does --pat=
h disable default path scanning?</div></div>

--000000000000f240290631b5187e--


--===============3123921712549855534==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3123921712549855534==--

