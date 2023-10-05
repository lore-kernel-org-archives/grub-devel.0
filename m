Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0ABE2E9271C
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 17:54:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoSXr-0001bq-3e; Thu, 05 Oct 2023 13:53:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qoSXp-0001bb-Lu
 for grub-devel@gnu.org; Thu, 05 Oct 2023 13:53:53 -0400
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qoSXo-0007oF-0n
 for grub-devel@gnu.org; Thu, 05 Oct 2023 13:53:53 -0400
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-27927d37ec7so974660a91.0
 for <grub-devel@gnu.org>; Thu, 05 Oct 2023 10:53:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696528430; x=1697133230; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=98yAYAt7iPN0w2K9im2a1rN+6i1jXMHqNpfBLfdTmdw=;
 b=JXOOuU3XnOu1IWZUrWjO8qa49P24Oww5wwZHi21MFvStte8ZdFFq5TzhbiySEbcRKg
 rAg5v7zcYKFWAs7dZATQij10FdRc3hCwxbG0RWI9uZQW1lQdUfQAM7ga1lTWkQGobl3C
 0GhopSyfa8HGZyiyUGUWagpx+bf9QyIKZZPO9pUIqR/Xc543or7zOcUgJm4dUaizXU6p
 1s/gmCUMYqYP8uUWb3CXIXzIMr4YQac5g6v/86sSAkG8Jf24y7rk60oaoBcKorOrk4S7
 Xzbghlv1gezwbDQBqtLZ7np5DBelVIq003au3ojDdS2jprA3MraTi5OL+ESZ0v6SfXnG
 /ekQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696528430; x=1697133230;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=98yAYAt7iPN0w2K9im2a1rN+6i1jXMHqNpfBLfdTmdw=;
 b=qbFjnZbVCTTpswTukWSV2wzedauHvaF6GdSdb8Fec3ozZOlyARzmRxojHuZC5TTx0m
 DCejLmkmhS+JzGDLj5YqbqVhmAtREI+vygxfomEZ9kBt1KRyhSsW9i/ezdeadxbcCbWn
 kgULN85FnStiqK1e+jw7rIwbUKs+RQKfdPpXdsOYClwF3ZZFKtduYl6tUk6wJqH/POhp
 2c3Pby7ZTvLT10YjMY3HTgkwyh5Woa5+fekDRLFoIzOpNu52KK6YyzJ/OdAwhLpjeCj1
 ZJsYzAGpnzUPW1/Z5xXf4FXxpCNBAJaxbNqdTNkhkDE0hgzFnGKNg3MKA203nJwj6gmw
 ImWA==
X-Gm-Message-State: AOJu0YygzIMYRMOLCaa6B9rR+iugTQmhdzFyGlXdBdG56C4I66bqMQtH
 k954We7f0TnLX+KxE2Qn+afKqyNYqqTeDCiyzYlpGM2EKG+0OQ==
X-Google-Smtp-Source: AGHT+IHiioFqfMsFh2t1Gz/ouKa+Flk4k7/4cwcIOjO1fe5WkZA7hocg0TP9YT3gLH8DftK9vumM14LgLadoFewr8pA=
X-Received: by 2002:a17:90b:157:b0:277:70f5:115d with SMTP id
 em23-20020a17090b015700b0027770f5115dmr5825918pjb.0.1696528429957; Thu, 05
 Oct 2023 10:53:49 -0700 (PDT)
MIME-Version: 1.0
References: <20230706214750.74065-1-iam@valdikss.org.ru>
In-Reply-To: <20230706214750.74065-1-iam@valdikss.org.ru>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 5 Oct 2023 19:53:38 +0200
Message-ID: <CAEaD8JO3MyYsmRpwbtPyeBDQPNVyHvg0N4D2fmAk_qRS1dapfw@mail.gmail.com>
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=phcoder@gmail.com; helo=mail-pj1-x102d.google.com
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
Content-Type: multipart/mixed; boundary="===============5957707340061155187=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5957707340061155187==
Content-Type: multipart/alternative; boundary="0000000000006b45f80606fbce8d"

--0000000000006b45f80606fbce8d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This has a very high risk of breaking existing configs. "Specification
allows" doesn't mean that real-world BIOSes actually react well to it. Some
BIOS may read just reads 63 instead of 127 sectors and we end up with
garbage in this case. I fill it shouldn't come into release. After it we
can discuss. What can change my mind:
1) Proof that windows does such calls
2) Whitelist approach (but probably after release)

Le jeu. 6 juil. 2023, 23:48, ValdikSS via Grub-devel <grub-devel@gnu.org> a
=C3=A9crit :

> GRUB2 limits number of sectors read at once in LBA mode to the
> number reported in CHS disk geometry by BIOS.
> This is unnecessary, as IBM/MS INT13 Extensions allows reading
> up to 127 sectors in a single call.
>
> This fixes greatly increased boot times on WYSE C10LE x86 thin
> client with Phoenix bios.
>
> See: https://lists.gnu.org/archive/html/grub-devel/2023-07/msg00001.html
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000006b45f80606fbce8d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">This has a very high risk of breaking existing configs. &=
quot;Specification allows&quot; doesn&#39;t mean that real-world BIOSes act=
ually react well to it. Some BIOS may read just reads 63 instead of 127 sec=
tors and we end up with garbage in this case. I fill it shouldn&#39;t come =
into release. After it we can discuss. What can change my mind:<div dir=3D"=
auto">1) Proof that windows does such calls</div><div dir=3D"auto">2) White=
list approach (but probably after release)</div></div><br><div class=3D"gma=
il_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 6 juil. 2023, 23:48=
, ValdikSS via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-de=
vel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">GRUB2 limits number of sectors read at once in LBA mode to the<br>
number reported in CHS disk geometry by BIOS.<br>
This is unnecessary, as IBM/MS INT13 Extensions allows reading<br>
up to 127 sectors in a single call.<br>
<br>
This fixes greatly increased boot times on WYSE C10LE x86 thin<br>
client with Phoenix bios.<br>
<br>
See: <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2023-07/msg00=
001.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu=
.org/archive/html/grub-devel/2023-07/msg00001.html</a><br>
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
</blockquote></div>

--0000000000006b45f80606fbce8d--


--===============5957707340061155187==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5957707340061155187==--

