Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2B626C369B2
	for <grub-devel@archiver.kernel.org>; Thu, 17 Apr 2025 12:36:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5OTM-0000sn-Mp; Thu, 17 Apr 2025 08:36:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u5OT7-0000rc-DC
 for grub-devel@gnu.org; Thu, 17 Apr 2025 08:35:51 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u5OSz-0002zb-Ty
 for grub-devel@gnu.org; Thu, 17 Apr 2025 08:35:47 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-30c0517142bso6243441fa.1
 for <grub-devel@gnu.org>; Thu, 17 Apr 2025 05:35:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744893340; x=1745498140; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=jB2dPc0j5yAJxZBhZSUnVUFt2RDTZtfs6LXGR9mBpXs=;
 b=mf+Ex2oHECdlBC+e8DL6ngoG6hd1Rhb3T7Y8g64iXZpP0/rH3lSrkq3z15Qa4lp5bO
 GmSwom27AVZ3hLDWrSoNb535N+bsDFlgC9LBDye0+vgdnHAwuaiZWZ1O89xPV0uIgXDA
 8SlO3/gt5M4cbZ38yTEvoF5qijVXI8R1/T8WYXr8RSKDNEO6tyYB7td40/ry0k0cIqdr
 IiSt/QZSRK1r6fvgbNgPCFlgLYA4CN+gQ7OuYhlNh4hvfrGbuHyFY9Flvfl9xLk+arr2
 thMkkGMoURnJgGcUS4yjsaA7ZrNQmim86kmVeum0zR8z2w5VOjudVBEVGbpnvnVOdFFa
 Hq5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744893340; x=1745498140;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=jB2dPc0j5yAJxZBhZSUnVUFt2RDTZtfs6LXGR9mBpXs=;
 b=JfvG3a6qfe+/G4RWSsthRYZrDllE8A3ZMkMyI80y9rH0pwS+8VENVU4a8SmJiKwC8t
 iSRgW19OXarOI8qEpF6R4rtGKWBIerD70WlTXyjtIyS5N/OnuqQmFI+iwxC1viTGCrC1
 +GcaYJEutuRK6mCUhmH5OmaoXgo9ArOS1DaXI6FlzeSxaGSs0v6OBR3d4NkMnMTzdRGD
 uVh5RfvqtfrJQfqmqv4Lqh16/tgxnkvvFFmvOUwTUb/cgbC+2cydNMmk9vlVakKRbSWM
 cb4fKVMYrAJK1c0eeC7I+VVLqR1LO3BD5ct1jZLK3UNf3sU8caCNqcR2zK9vTuk5Lt48
 rCqA==
X-Gm-Message-State: AOJu0YwVlj7nqRZlUrAmoVM1mUgU7D+UcDlD++ga+ahRaj4c9y2/8plu
 39rCLzme3Y+6kuLtRYuh3YErlp3Pi+OkD7wpIG3YRV9JTs5YOtb7MitmS3uOPF2W59+FkcaO61O
 doqYqnGtOwdrj11Q82lokDNp91QMDEXEa
X-Gm-Gg: ASbGncsGlmxTs9tFDcKksrWMRl5dT4WieVt+psFLfyEaPDixoTtUTDOVtz/F1gGIjRC
 eonwRM1uOreqp0vOxpmv+RzzfCNsPhDyvdrc9A+dyFN6ZQunjRXlXHy8T4RSP+c65+uLVvxleCz
 QoH/Jfo4+mP9dc4YRSuMlm5rQ=
X-Google-Smtp-Source: AGHT+IExVbYML3LPvwvewPKx6n9tfDsdg9ESIIx2DntgDmBIwYeP0W3JaeqQ4PPyBvsQVtnJKCcvccf/9vglNDhPY5c=
X-Received: by 2002:a05:651c:3137:b0:2ff:d0c4:5ffe with SMTP id
 38308e7fff4ca-3107f6c0626mr19325151fa.16.1744893339652; Thu, 17 Apr 2025
 05:35:39 -0700 (PDT)
MIME-Version: 1.0
References: <20250325071516.1239583-1-alec.r.brown@oracle.com>
 <20250325071516.1239583-4-alec.r.brown@oracle.com>
 <CAEaD8JN+RzUGxY3q_9kpUgmSNxCjsWC6q=fweRVKNNYAnduQYQ@mail.gmail.com>
 <IA1PR10MB68301BE778ED45723089760FBCA12@IA1PR10MB6830.namprd10.prod.outlook.com>
 <CAEaD8JOyLp-yvy1cB+m8RMgytJK_QyOjJkqGtX-Njvh_pcrM9g@mail.gmail.com>
 <IA1PR10MB68307FE56A7B95CA4BC8681FBCB12@IA1PR10MB6830.namprd10.prod.outlook.com>
In-Reply-To: <IA1PR10MB68307FE56A7B95CA4BC8681FBCB12@IA1PR10MB6830.namprd10.prod.outlook.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 17 Apr 2025 15:35:29 +0300
X-Gm-Features: ATxdqUG0U7lntc3UMd6f4viCwBMIVYQwq1nIiC62FS0EteFz5ZhpNclw13SOUTw
Message-ID: <CAEaD8JMycyghMYgCdV6SNxS2j+WdPHKdiAOgtoNYpgo0CZMvSQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] blsuki: Add uki command to load Unified Kernel
 Image entries
To: Alec Brown <alec.r.brown@oracle.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 christopher.obbard@linaro.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>, 
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>, 
 Ross Philipson <ross.philipson@oracle.com>, 93sam@debian.org
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x234.google.com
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
Content-Type: multipart/mixed; boundary="===============5256484437318031426=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5256484437318031426==
Content-Type: multipart/alternative; boundary="000000000000ae58430632f8a3d8"

--000000000000ae58430632f8a3d8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le sam. 12 avr. 2025, 06:45, Alec Brown <alec.r.brown@oracle.com> a =C3=A9c=
rit :

> On Tue, Apr 1, 2025 at 6:35 AM, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
> > Le jeu. 27 mars 2025, 23:44, Alec Brown <alec.r.brown@oracle.com> a
> =C3=A9crit :
> >
> >> On Wed, Mar 26, 2025 at 5:43 AM, Vladimir 'phcoder' Serbinenko <
> >> phcoder@gmail.com> wrote:
> >> >>
> >> >>
> >> >>
> >> >> +#ifdef GRUB_MACHINE_EFI
> >> >> +#include <grub/efi/efi.h>
> >> >> +#include <grub/efi/disk.h>
> >> >> +#include <grub/efi/pe32.h>
> >> >> +#endif
> >> >> +
> >> >>
> >> > Can UKI work without EFI? I think of scenario of putting e.g. EFI di=
sk
> >> into
> >> > coreboot or BIOS machine.
> >>
> >> No UKI only works EFI systems.
> >>
> >
> > Can GRUB parse image and get kernel and initrd out of it and load like
> > Linux? What prevents add doing so. This is not a problem for this patch
> per
> > se but I want to understand
>
> If we aren't utilizing the EFI stub in the UKI, we could parse the kernel
> and
> initrd from the section data and load it from there. In that case, I
> suppose
> it would be possible to load it for a coreboot or BIOS machine.
>
I propose then to have some kind of "uki" command which would map to EFI
chainloader for now and later we can add implementation for non-EFI.

>
> >
> >>
> >> >>
> >> > What's the purpose of fallback? It's not what user/script has
> requested.
> >> It
> >> > needs to be at very least disableable
> >>
> >> The fallback code was from some of the old blscfg code I was working
> with
> >> and
> >> I added the UKI default directory. I'll add an option in case the user
> >> wants
> >> this behavior.
> >>
> >> >
> >> >>
> >> >>
> >> >> +       }
> >> >> +      else if (cmd_type =3D=3D GRUB_UKI_CMD)
> >> >> +       {
> >> >> +#ifdef GRUB_MACHINE_EFI
> >> >> +         grub_efi_loaded_image_t *image;
> >> >> +         image =3D grub_efi_get_loaded_image (grub_efi_image_handl=
e);
> >> >> +         devid =3D grub_efidisk_get_device_name
> (image->device_handle);
> >> >> +#endif
> >> >>
> >> > This uses grub image location. What about a scenario when booted fro=
m
> >> > external drive and I want to boot into install on primary disk?
> >>
> >> Maybe I might not understand this scenario very well, but would it be
> >> better
> >> to load the UKI directory using the "--path" option? This bit of code =
is
> >> trying to locate the EFI system partition of the default directory. I'=
m
> not
> >> entirely sure the best way to find the default directory if it were to
> be
> >> on
> >> a different drive.
> >>
> > Does --path disable default path scanning?
>
> In this version, it does not. But in the newest version, I've added an
> option
> to enable or disable a fallback that would scan for the default path.
>

--000000000000ae58430632f8a3d8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le sam. 12 avr. 2025, 06:45, Ale=
c Brown &lt;<a href=3D"mailto:alec.r.brown@oracle.com">alec.r.brown@oracle.=
com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On =
Tue, Apr 1, 2025 at 6:35 AM, Vladimir &#39;phcoder&#39; Serbinenko &lt;<a h=
ref=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=3D"noreferrer">phcod=
er@gmail.com</a>&gt; wrote:<br>
&gt; Le jeu. 27 mars 2025, 23:44, Alec Brown &lt;<a href=3D"mailto:alec.r.b=
rown@oracle.com" target=3D"_blank" rel=3D"noreferrer">alec.r.brown@oracle.c=
om</a>&gt; a =C3=A9crit :<br>
&gt;<br>
&gt;&gt; On Wed, Mar 26, 2025 at 5:43 AM, Vladimir &#39;phcoder&#39; Serbin=
enko &lt;<br>
&gt;&gt; <a href=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=3D"nore=
ferrer">phcoder@gmail.com</a>&gt; wrote:<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; +#ifdef GRUB_MACHINE_EFI<br>
&gt;&gt; &gt;&gt; +#include &lt;grub/efi/efi.h&gt;<br>
&gt;&gt; &gt;&gt; +#include &lt;grub/efi/disk.h&gt;<br>
&gt;&gt; &gt;&gt; +#include &lt;grub/efi/pe32.h&gt;<br>
&gt;&gt; &gt;&gt; +#endif<br>
&gt;&gt; &gt;&gt; +<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt; Can UKI work without EFI? I think of scenario of putting e.g.=
 EFI disk<br>
&gt;&gt; into<br>
&gt;&gt; &gt; coreboot or BIOS machine.<br>
&gt;&gt;<br>
&gt;&gt; No UKI only works EFI systems.<br>
&gt;&gt;<br>
&gt;<br>
&gt; Can GRUB parse image and get kernel and initrd out of it and load like=
<br>
&gt; Linux? What prevents add doing so. This is not a problem for this patc=
h per<br>
&gt; se but I want to understand<br>
<br>
If we aren&#39;t utilizing the EFI stub in the UKI, we could parse the kern=
el and<br>
initrd from the section data and load it from there. In that case, I suppos=
e<br>
it would be possible to load it for a coreboot or BIOS machine.<br></blockq=
uote></div></div><div dir=3D"auto">I propose then to have some kind of &quo=
t;uki&quot; command which would map to EFI chainloader for now and later we=
 can add implementation for non-EFI.</div><div dir=3D"auto"><div class=3D"g=
mail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt; What&#39;s the purpose of fallback? It&#39;s not what user/sc=
ript has requested.<br>
&gt;&gt; It<br>
&gt;&gt; &gt; needs to be at very least disableable<br>
&gt;&gt;<br>
&gt;&gt; The fallback code was from some of the old blscfg code I was worki=
ng with<br>
&gt;&gt; and<br>
&gt;&gt; I added the UKI default directory. I&#39;ll add an option in case =
the user<br>
&gt;&gt; wants<br>
&gt;&gt; this behavior.<br>
&gt;&gt;<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 else if (cmd_type =3D=3D GRUB_UKI_C=
MD)<br>
&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; &gt;&gt; +#ifdef GRUB_MACHINE_EFI<br>
&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_loaded_image_=
t *image;<br>
&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image =3D grub_efi_get=
_loaded_image (grub_efi_image_handle);<br>
&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0devid =3D grub_efidisk=
_get_device_name (image-&gt;device_handle);<br>
&gt;&gt; &gt;&gt; +#endif<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt; This uses grub image location. What about a scenario when boo=
ted from<br>
&gt;&gt; &gt; external drive and I want to boot into install on primary dis=
k?<br>
&gt;&gt;<br>
&gt;&gt; Maybe I might not understand this scenario very well, but would it=
 be<br>
&gt;&gt; better<br>
&gt;&gt; to load the UKI directory using the &quot;--path&quot; option? Thi=
s bit of code is<br>
&gt;&gt; trying to locate the EFI system partition of the default directory=
. I&#39;m not<br>
&gt;&gt; entirely sure the best way to find the default directory if it wer=
e to be<br>
&gt;&gt; on<br>
&gt;&gt; a different drive.<br>
&gt;&gt;<br>
&gt; Does --path disable default path scanning?<br>
<br>
In this version, it does not. But in the newest version, I&#39;ve added an =
option<br>
to enable or disable a fallback that would scan for the default path.<br>
</blockquote></div></div></div>

--000000000000ae58430632f8a3d8--


--===============5256484437318031426==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5256484437318031426==--

