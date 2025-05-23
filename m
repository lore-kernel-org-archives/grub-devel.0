Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5DFC7C54ED1
	for <grub-devel@archiver.kernel.org>; Fri, 23 May 2025 17:11:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIVv4-0002Ai-LZ; Fri, 23 May 2025 13:10:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIVv1-0002AE-LV
 for grub-devel@gnu.org; Fri, 23 May 2025 13:10:51 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIVuz-0003Sy-LA
 for grub-devel@gnu.org; Fri, 23 May 2025 13:10:51 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-3293da06120so234301fa.2
 for <grub-devel@gnu.org>; Fri, 23 May 2025 10:10:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748020246; x=1748625046; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=IhDfA4pxVQY2rvVcFRnzHgbjI1w0gcnJDA8Zgs6Eh6Y=;
 b=hBu/tYDQTOooFvIrWUhGEiTgsAut3h7+rbnW8QilNn1eF7RlMC2U9CuExn3+lFnojS
 14IYOLAXADcTO36li3VgCOZ+Hzt4lhTQwV1Ehu4S2re8fxxGtuphzUgc3Cyg3xTsH+P7
 9YE/18SxFwEy0cnEVcVjxw+LObJGhxVwgSF4j/TQmIKsyq2WuZGks+/EzHGW1Gjih9w3
 /Hn+NVvCEfi3rCbNvX1QRI02QnRNiPab7VeL2tx3r7EqbEPcawn2ED/vqQ5nERcaKiFL
 CdJiUt63eqY2oquCS5Q1oA8/gd8qIjSBMue4kB9WGQBIQl93GQSAuK/V3U5aJLRDqMgF
 aJlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748020246; x=1748625046;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=IhDfA4pxVQY2rvVcFRnzHgbjI1w0gcnJDA8Zgs6Eh6Y=;
 b=qsz0FcqJ7acB7kcNmepIDcUNyG88gjwS7YfcWh8NMLHUZgL4il3WgFMLTQ/369dIPw
 u+yiVKtHR6v666oD89U96VsxyDeYCabiJx35FmnyIuCmIJe2HKVjAn9ohX1TdRjl38eT
 R5S574aFUyDhQyvbgdXV2mmtn+ULnd+xJoghmGodOCg/8zPCb4/ELfb2RSFeyK3tNgOU
 zwwQXtnuW5ArL3EjzDC4xfyhmPecS9+akbqX8Jq35kLIIqEOmXCcGdFVOqrJ7EO2/O9l
 QYIKqUD6q7bEzxacRM9RBrmmry1r2Ex5tFOb6N6xjW+raiUl69m2Id5PqGa3+BKZ81Il
 AXwA==
X-Gm-Message-State: AOJu0Ywlg0h7Zshwv6UEOh5LyzjwyYsqlZxhThf6MDOZotlN9vvmszuW
 p6w8Iew8AwaohQgYbX01sxnOdmqtwNqWb71PtqU9gHGPvbJzBpEa9mKueA9XOsE+olf1sCUAmbI
 FwxUeajtBmOc/GnAJhGwLsDGNa4QDCzO9XDzE
X-Gm-Gg: ASbGncucHwtKxE79Q3nDai4YFqBUpzOp66bRvRIs4M2zjGtYVFTWlXG+XwuuZK2JYM5
 Dm1kQosohKr1miAwRtIEiwgiJ8z+ETK+AeA+CVd6rEa2hccH0GcpytHVCahvHpTy0/HmFbXWUFg
 Cl/6zt0+A1qkBFF59HgfgSGFP9i2EIfD0=
X-Google-Smtp-Source: AGHT+IFd32ls3I/kcTU00oUf5PtpjcZsI1gLfn2vNzqPAz5uFrU+52RhDyWX8I54cyeTBq3bkqOnTAzujzVTjzvjISg=
X-Received: by 2002:a05:651c:221b:b0:30b:b987:b676 with SMTP id
 38308e7fff4ca-3295b9b0ad7mr249581fa.2.1748020245998; Fri, 23 May 2025
 10:10:45 -0700 (PDT)
MIME-Version: 1.0
References: <20250519181955.94588-1-yesshedi@gmail.com>
 <20250519181955.94588-3-yesshedi@gmail.com>
 <aCyHlZJrEx7AmpEP@tomti.i.net-space.pl>
 <81a3f16e-1750-4443-ab21-f49429ff9864@gmail.com>
In-Reply-To: <81a3f16e-1750-4443-ab21-f49429ff9864@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 23 May 2025 20:10:35 +0300
X-Gm-Features: AX0GCFvijExEDnCdr8fvIZRA6u5In-lf-F3yRlmkiV0U3w0apLf_sP5z25aCRpI
Message-ID: <CAEaD8JMe7NXmg3rTomqMu9EyZTdOTJunGf5_10ApJw5C8xRbug@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] cmdline: fix command line parsing in grub
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alexey.makhalov@broadcom.com, 
 Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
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
Content-Type: multipart/mixed; boundary="===============8827109715398006212=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8827109715398006212==
Content-Type: multipart/alternative; boundary="000000000000d2b0140635d0ad87"

--000000000000d2b0140635d0ad87
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Here is the patch in question:
https://lists.gnu.org/archive/html/grub-devel/2023-07/msg00089.html. It
will need an additional change to Linux calling.

Regards
Vladimir 'phcoder' Serbinenko

Le ven. 23 mai 2025, 19:53, Shreenidhi Shedi <yesshedi@gmail.com> a =C3=A9c=
rit :

> On 20/05/25 19:15, Daniel Kiper wrote:
> > On Mon, May 19, 2025 at 11:49:55PM +0530, Shreenidhi Shedi wrote:
> >> From: Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
> >>
> >> Previously, the command line construction function
> >> (grub_create_loader_cmdline) escaped single and double quotes, which i=
s
> >> unnecessary and potentially problematic since the kernel command line
> >> handler does not support escaped quotes. This patch removes the escapi=
ng
> >> of these characters, ensuring that the constructed command line is
> >> passed to the kernel as intended.
> >>
> >> For example:
> >>
> >> In /boot/grub/grub.cfg
> >> ...
> >> set user_cmdline=3D"dyndbg=3D'+p; func smp_callin -p'"
> >> ...
> >> menuentry "Photon" {
> >>    linux /boot/$photon_linux root=3D$rootpartition $photon_cmdline
> $systemd_cmdline $user_cmdline
> >>    if [ -f /boot/$photon_initrd ]; then
> >>      initrd /boot/$photon_initrd
> >>    fi
> >> }
> >> ...
> >>
> >> Post reboot,
> >>
> >> $ cat /proc/cmdline
> >> ... dyndbg=3D\'+p; func smp_callin -p\'
> >
> > AFIACT Vladimir has more complete fix for this issue. I asked him to
> > post it once again...
> >
> > Daniel
>
> Hi Daniel,
>
> Can you please add Vladimir to this thread? This is a regression and if
> we can get a better fix, I can test it and provide an update.
>
> --
> Shedi
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d2b0140635d0ad87
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Here is the patch in question: <a href=3D"https://li=
sts.gnu.org/archive/html/grub-devel/2023-07/msg00089.html">https://lists.gn=
u.org/archive/html/grub-devel/2023-07/msg00089.html</a>. It will need an ad=
ditional change to Linux calling.</div><div><br></div><div data-smartmail=
=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></=
div></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"=
ltr" class=3D"gmail_attr">Le ven. 23 mai 2025, 19:53, Shreenidhi Shedi &lt;=
<a href=3D"mailto:yesshedi@gmail.com">yesshedi@gmail.com</a>&gt; a =C3=A9cr=
it=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">On 20/05/25 19:15, Daniel=
 Kiper wrote:<br>
&gt; On Mon, May 19, 2025 at 11:49:55PM +0530, Shreenidhi Shedi wrote:<br>
&gt;&gt; From: Shreenidhi Shedi &lt;<a href=3D"mailto:shreenidhi.shedi@broa=
dcom.com" target=3D"_blank" rel=3D"noreferrer">shreenidhi.shedi@broadcom.co=
m</a>&gt;<br>
&gt;&gt;<br>
&gt;&gt; Previously, the command line construction function<br>
&gt;&gt; (grub_create_loader_cmdline) escaped single and double quotes, whi=
ch is<br>
&gt;&gt; unnecessary and potentially problematic since the kernel command l=
ine<br>
&gt;&gt; handler does not support escaped quotes. This patch removes the es=
caping<br>
&gt;&gt; of these characters, ensuring that the constructed command line is=
<br>
&gt;&gt; passed to the kernel as intended.<br>
&gt;&gt;<br>
&gt;&gt; For example:<br>
&gt;&gt;<br>
&gt;&gt; In /boot/grub/grub.cfg<br>
&gt;&gt; ...<br>
&gt;&gt; set user_cmdline=3D&quot;dyndbg=3D&#39;+p; func smp_callin -p&#39;=
&quot;<br>
&gt;&gt; ...<br>
&gt;&gt; menuentry &quot;Photon&quot; {<br>
&gt;&gt;=C2=A0 =C2=A0 linux /boot/$photon_linux root=3D$rootpartition $phot=
on_cmdline $systemd_cmdline $user_cmdline<br>
&gt;&gt;=C2=A0 =C2=A0 if [ -f /boot/$photon_initrd ]; then<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 initrd /boot/$photon_initrd<br>
&gt;&gt;=C2=A0 =C2=A0 fi<br>
&gt;&gt; }<br>
&gt;&gt; ...<br>
&gt;&gt;<br>
&gt;&gt; Post reboot,<br>
&gt;&gt;<br>
&gt;&gt; $ cat /proc/cmdline<br>
&gt;&gt; ... dyndbg=3D\&#39;+p; func smp_callin -p\&#39;<br>
&gt; <br>
&gt; AFIACT Vladimir has more complete fix for this issue. I asked him to<b=
r>
&gt; post it once again...<br>
&gt; <br>
&gt; Daniel<br>
<br>
Hi Daniel,<br>
<br>
Can you please add Vladimir to this thread? This is a regression and if <br=
>
we can get a better fix, I can test it and provide an update.<br>
<br>
-- <br>
Shedi<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000d2b0140635d0ad87--


--===============8827109715398006212==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8827109715398006212==--

