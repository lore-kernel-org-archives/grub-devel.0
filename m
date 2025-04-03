Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1B28FC3600C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 22:33:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0T7x-0008Ob-LO; Thu, 03 Apr 2025 18:33:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0T7v-0008OP-HB
 for grub-devel@gnu.org; Thu, 03 Apr 2025 18:33:36 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0T7t-0007by-Jh
 for grub-devel@gnu.org; Thu, 03 Apr 2025 18:33:35 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-30ddad694c1so14904231fa.2
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 15:33:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743719611; x=1744324411; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=rlpuBZyfmDDilRH3pekBtrZMaMPNtz1ENUef4IIDxqU=;
 b=Tnec748sPkdzxU0ie4SHWqiGt5GyPlnUNrJJlWxA/gh7bZwdEUtZOXZV/fBMm+3kam
 I2HD7Jd5ryeGA8sRXY4Ot3T/GXlnvNE/HG4+LQfKsjiH0edGiQ3sWO8qxdwnOJAAQeod
 gDykRCyTtgeUkt13lL/W4C3TkHGIDUxket9gNf2tGXfGnudpzl+PehsXjlCJb3ZnyLML
 m4JQp1rQ6yh4yWnr5SulbR8IyjCWaS5QVdVX4wJLIgwZzYtw6vJl/rpNceMDqZzLIQvo
 6SUonyE6TwnRc85nBFaQmFgbaOXSDZj2dRAt6BoZjW3aV5TnSvqcOL9xkyXusCKw8vkJ
 MASw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743719611; x=1744324411;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=rlpuBZyfmDDilRH3pekBtrZMaMPNtz1ENUef4IIDxqU=;
 b=ZXY1VVPJIbgghwxnycYR7WNkQXjaFEVHBfsz24MS8jKn5joL8kqxnAkdA+Oi1XTgTZ
 dsGBxMfmN/KnBq3xuTmiFQJCsfdoGpCQAmFWCHsLDVWZDWXNLFgtu9FQ1fc1iE1P4rxm
 bA7kqrXoCXKomL/1a4hNdAhL307cBVMGZplHtuPKBMeVRCgNYtqKjHltQbTAwmAdEGzc
 eZUwLURtUneNf2/i5dWvEKULmuA/0Ij1KtPdGJmIIA/dKx4XXbUCpwiIGRNp8+oxrZgp
 Ljo+b4YnGpAR8t+nLkK73bRBZmABB5lUA41g/iCf4PnArJac/aKJeu2r53Rmh4us9jUQ
 m69g==
X-Gm-Message-State: AOJu0Yzq2l8un4XsOQV9qC2wpGW+Mp/9S36mHQI8BBshzvbzDHDgzDnO
 qqInfXL3tL50S6OKvwMdhL00KeMoOV/gKWK0scHMvYQJhOLFT0us19iTo6M8UberCZsS8xKPyA0
 9moQDyqi/3pRAo/WxsiUWI+TZ10cdS83F
X-Gm-Gg: ASbGnculJgxaOw7XlkRq/kNF0hqC7DmolHDxeD1hD2iwqCc5FXZR+GwSSoNGLctgbNB
 QXTOPUJVrHjijfnvvTCVxPx7KxdUVzKGjvHSnX2NhAlM41GLHYVvzqD9wDH7BfPKGsnFf/hOTmB
 VNy0fgOr3klXMV/hfD0kwcvGen
X-Google-Smtp-Source: AGHT+IFcizaRqsaPUHtcmNoywyT/pGtlTmz+afnHHSlSAInAdHKgwLR7l/AGZwuMg+ncBQ4UTW5GhQUlb5f/rGsZRwc=
X-Received: by 2002:a2e:bd01:0:b0:30d:62a6:4431 with SMTP id
 38308e7fff4ca-30f0bf21bfamr1203781fa.9.1743719610647; Thu, 03 Apr 2025
 15:33:30 -0700 (PDT)
MIME-Version: 1.0
References: <20250401125921.2794962-1-phcoder@gmail.com>
 <20250401125921.2794962-3-phcoder@gmail.com>
 <20250403145126.n4clbdyjriroqf2i@tomti.i.net-space.pl>
In-Reply-To: <20250403145126.n4clbdyjriroqf2i@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 4 Apr 2025 01:33:20 +0300
X-Gm-Features: ATxdqUFrkURkfQpzvE5mjPlymXEpvcCankJR77muBTgubhjVrhsC-Q8BJXcrNEY
Message-ID: <CAEaD8JOzx2kD=jyVef5sFA8K0-vt10JHJ2yOggcsm4viwBWV0g@mail.gmail.com>
Subject: Re: [PATCH 3/7] Adjust import script, definitions and API users for
 libgcrypt 1.10
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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
Content-Type: multipart/mixed; boundary="===============6428915197957133161=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6428915197957133161==
Content-Type: multipart/alternative; boundary="000000000000fb0bc00631e75b82"

--000000000000fb0bc00631e75b82
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 3 avr. 2025, 17:51, Daniel Kiper <dkiper@net-space.pl> a =C3=A9crit=
 :

> On Tue, Apr 01, 2025 at 03:58:54PM +0300, Vladimir Serbinenko wrote:
>
> Missing commit message...
>
> Is it possible to split this patch into smaller ones?
>
> And should not these changes go to separate patches in
> grub-core/lib/libgcrypt-patches?
>
No, they are changes to GRUB, not libgcrypt

>
> Additionally, git complains in that way:
>
>   Applying: Adjust import script, definitions and API users for libgcrypt
> 1.10
>   .git/rebase-apply/patch:878: trailing whitespace.
>
>   .git/rebase-apply/patch:879: trailing whitespace.
>
>   .git/rebase-apply/patch:882: trailing whitespace.
>
>   .git/rebase-apply/patch:892: trailing whitespace.
>
>   .git/rebase-apply/patch:904: trailing whitespace.
>
>   warning: squelched 15 whitespace errors
>   warning: 20 lines add whitespace errors.
>
> Probably at least some of these issues could be fixed. If not all...
>
Those come from patches and space has special meaning in patches, so we
can't remove them

>
> Daniel
>

--000000000000fb0bc00631e75b82
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 3 avr. 2025, 17:51, Dani=
el Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>=
&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Tue, =
Apr 01, 2025 at 03:58:54PM +0300, Vladimir Serbinenko wrote:<br>
<br>
Missing commit message...<br>
<br>
Is it possible to split this patch into smaller ones?<br>
<br>
And should not these changes go to separate patches in<br>
grub-core/lib/libgcrypt-patches?<br></blockquote></div></div><div dir=3D"au=
to">No, they are changes to GRUB, not libgcrypt=C2=A0</div><div dir=3D"auto=
"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">
<br>
Additionally, git complains in that way:<br>
<br>
=C2=A0 Applying: Adjust import script, definitions and API users for libgcr=
ypt 1.10<br>
=C2=A0 .git/rebase-apply/patch:878: trailing whitespace.<br>
<br>
=C2=A0 .git/rebase-apply/patch:879: trailing whitespace.<br>
<br>
=C2=A0 .git/rebase-apply/patch:882: trailing whitespace.<br>
<br>
=C2=A0 .git/rebase-apply/patch:892: trailing whitespace.<br>
<br>
=C2=A0 .git/rebase-apply/patch:904: trailing whitespace.<br>
<br>
=C2=A0 warning: squelched 15 whitespace errors<br>
=C2=A0 warning: 20 lines add whitespace errors.<br>
<br>
Probably at least some of these issues could be fixed. If not all...<br></b=
lockquote></div></div><div dir=3D"auto">Those come from patches and space h=
as special meaning in patches, so we can&#39;t remove them</div><div dir=3D=
"auto"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br>
Daniel<br>
</blockquote></div></div></div>

--000000000000fb0bc00631e75b82--


--===============6428915197957133161==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6428915197957133161==--

