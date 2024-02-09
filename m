Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21CC2C4828F
	for <grub-devel@archiver.kernel.org>; Fri,  9 Feb 2024 07:44:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rYLY3-0008UB-S3; Fri, 09 Feb 2024 02:43:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rYLY2-0008Td-C4
 for grub-devel@gnu.org; Fri, 09 Feb 2024 02:43:46 -0500
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rYLY0-0007fL-L6
 for grub-devel@gnu.org; Fri, 09 Feb 2024 02:43:46 -0500
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-51171c9f4c0so769294e87.3
 for <grub-devel@gnu.org>; Thu, 08 Feb 2024 23:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1707464621; x=1708069421; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=l6N1cTsw4zvOyYT/UqJiHIuIVMGqts1B9CQc89cWRcQ=;
 b=DKfQibFtdtFmcsvcgOfqp5Bv5QBk5ky/gMs6+dLSeNlLxxrbRT7ckjOFJ3SBMQu+Sg
 hwWdw19y+L1Bu8MItr+7q5QZg6BfJRBKXgpRbsYwT99jrYs8YtvUQO+Q2s+7PK+3PcDl
 AkB0OWuuuDrU34qkXHIRuHTg103ZFdKOVX+MLNvBbFsPGZLo2m7AXARjk94cOvD/9OV7
 SItlLjYUBHbsFwfDDetPAKfgjjShyuhgbc4d1/y9bIdyCWeJRJx1Gcc0IYEMHF525qpN
 IQ3ihoof8lzTwYHglqcA/ccuQob6gCMMh7cXQj7jCowMixHYinICgsMCzMs6s0SPvi8J
 P4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707464621; x=1708069421;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=l6N1cTsw4zvOyYT/UqJiHIuIVMGqts1B9CQc89cWRcQ=;
 b=c+7mhxekQIA+o44Qee4VA/cydjzNB8xE06lCtaBAUPzootLxRsT5a4H+nE8mFSAcfU
 HvxEH+Uy4lLEikM/L3fa+xxgvzUYRgLl4XZlMgUrNZOXe43afyR7RBZf7dh9k6D19JRq
 5+Uvw24qFNP101KWMxHjfFSSPaL5a9ZY+ttogatfdoxUUny3/0DwvG4zT6Rk50eWeY7s
 f0EXBxqOaIPqMliDLNX9DzyvfkPmEpeVaSUn2IKx38eHZVROtHw1HC/WScEO0YmDBKnb
 HrnZsXab0TWYeF9WtxfAYaIp2V1tTpMI1B/buApMv387dqQt4ehLwPnZxfQ2E039lbyV
 cf+g==
X-Gm-Message-State: AOJu0YyQQXD6mrdVnmBBi6i/AlN9kWg7qunF5w5m+B6A58gRBYf9vHrQ
 HHT9aNDw/FuIxMqnnvDimQJaObBi0xHE8WiFFJkmmIYrq0wj/MEjeGP3HUi0FEw/k97SEqTKj5X
 XfYPHsaeYUDXBJ6qGagDp3u/nyPQOi3QoUXpu8w==
X-Google-Smtp-Source: AGHT+IFfhvX065DmDeFg0bFa+0d4lDlFT6Gxgvvm0MouV+kRn0TUK5KMJRph90Mz5AeOeNIkSBcjFdQWvwnVsItiBkc=
X-Received: by 2002:a2e:3506:0:b0:2d0:9bcb:edf1 with SMTP id
 z6-20020a2e3506000000b002d09bcbedf1mr592721ljz.1.1707464620981; Thu, 08 Feb
 2024 23:43:40 -0800 (PST)
MIME-Version: 1.0
References: <ZC6Ky3QGprKujpqaRScDMwWGnGYC4svo6WiZRLOl8SJ9OnaCuC9cnS1-dKKNVqEU2Oppck_ahFZmftTPkm_ORY4R02UWxTgrBAydVFRHiUQ=@protonmail.com>
In-Reply-To: <ZC6Ky3QGprKujpqaRScDMwWGnGYC4svo6WiZRLOl8SJ9OnaCuC9cnS1-dKKNVqEU2Oppck_ahFZmftTPkm_ORY4R02UWxTgrBAydVFRHiUQ=@protonmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 9 Feb 2024 10:43:29 +0300
Message-ID: <CAEaD8JOXKg++WHFWfWWtZe3D4yQP_pJ-XP3F1CbxgjH-mPW-uQ@mail.gmail.com>
Subject: Re: Critical Boot Loader Vulnerability in Shim Impacts Nearly All
 Linux Distros
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Turritopsis Dohrnii Teo En Ming <teo.en.ming@protonmail.com>,
 ceo@teo-en-ming-corp.com
Received-SPF: pass client-ip=2a00:1450:4864:20::12e;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1466495896400743844=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1466495896400743844==
Content-Type: multipart/alternative; boundary="0000000000003340b90610ee16b9"

--0000000000003340b90610ee16b9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Shim is not a component of grub

Le ven. 9 f=C3=A9vr. 2024, 07:41, Turritopsis Dohrnii Teo En Ming via Grub-=
devel
<grub-devel@gnu.org> a =C3=A9crit :

> Subject: Critical Boot Loader Vulnerability in Shim Impacts Nearly All
> Linux Distros
>
> Good day from Singapore,
>
> I have just come across this article.
>
> Article: Critical Boot Loader Vulnerability in Shim Impacts Nearly All
> Linux Distros
> Link:
> https://thehackernews.com/2024/02/critical-bootloader-vulnerability-in.ht=
ml
>
> May I know if Shim is an important component of GNU Grub?
>
> Thank you.
>
> Regards,
>
> Mr. Turritopsis Dohrnii Teo En Ming
> Targeted Individual in Singapore
> Blogs:
> https://tdtemcerts.blogspot.com
> https://tdtemcerts.wordpress.com
> GIMP also stands for Government-Induced Medical Problems.
>
>
>
>
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000003340b90610ee16b9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Shim is not a component of grub<br><br><div class=3D=
"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 9 f=C3=A9vr. 20=
24, 07:41, Turritopsis Dohrnii Teo En Ming via Grub-devel &lt;<a href=3D"ma=
ilto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">Subject: Critical Boot Loader Vulnerab=
ility in Shim Impacts Nearly All Linux Distros<br>
<br>
Good day from Singapore,<br>
<br>
I have just come across this article.<br>
<br>
Article: Critical Boot Loader Vulnerability in Shim Impacts Nearly All Linu=
x Distros<br>
Link: <a href=3D"https://thehackernews.com/2024/02/critical-bootloader-vuln=
erability-in.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://=
thehackernews.com/2024/02/critical-bootloader-vulnerability-in.html</a><br>
<br>
May I know if Shim is an important component of GNU Grub?<br>
<br>
Thank you.<br>
<br>
Regards,<br>
<br>
Mr. Turritopsis Dohrnii Teo En Ming<br>
Targeted Individual in Singapore<br>
Blogs:<br>
<a href=3D"https://tdtemcerts.blogspot.com" rel=3D"noreferrer noreferrer" t=
arget=3D"_blank">https://tdtemcerts.blogspot.com</a><br>
<a href=3D"https://tdtemcerts.wordpress.com" rel=3D"noreferrer noreferrer" =
target=3D"_blank">https://tdtemcerts.wordpress.com</a><br>
GIMP also stands for Government-Induced Medical Problems.<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000003340b90610ee16b9--


--===============1466495896400743844==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1466495896400743844==--

