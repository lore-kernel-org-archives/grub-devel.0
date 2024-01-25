Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2B9BEC47DDF
	for <grub-devel@archiver.kernel.org>; Thu, 25 Jan 2024 22:32:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rT8GK-0001eZ-MT; Thu, 25 Jan 2024 17:31:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rT8GE-0001cn-DH
 for grub-devel@gnu.org; Thu, 25 Jan 2024 17:31:51 -0500
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rT8GB-0002Yr-Fx
 for grub-devel@gnu.org; Thu, 25 Jan 2024 17:31:49 -0500
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2cf1fd1cc5bso31065331fa.3
 for <grub-devel@gnu.org>; Thu, 25 Jan 2024 14:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706221905; x=1706826705; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=x7Z7aWw1OYKnuXLIs2l4Y4DaPq9Uj6dM72pBj3cvVVo=;
 b=UP1beZvYJJYbfAKQe4owvN0SL+LuSHPVWhjwVXRa9o8wj4fvtiSJJj3XwiunjtT2Dj
 rRtKxVTqQpFjxLNTVEpk6TyVv682RkWlBJi0kLqVfQ6lBdVqCON0vVHiHBVWFKQZ/7rc
 FSHlJXPWzKgXP07D8N6T16Df/d6P4oUuXgIWi8EWc7smLpvE7jml+LVWBF9EU2cYIRlW
 H0tWFuPWkFsS1R/BJqSNvO2DKsQUXb7PAYS5gq7bwcoEaDQ41EsIyGDVKdv1fvfehGmj
 JFT+Bp8lr9+Iu6i0sDBWyP/rdZrsEvMxOqFStcTlwlFMn9wQSsQVVd8KPaZk+Yo2ngBk
 fdAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706221905; x=1706826705;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=x7Z7aWw1OYKnuXLIs2l4Y4DaPq9Uj6dM72pBj3cvVVo=;
 b=L5AleoeKNMnBSbeKXox/5zQCzNWaus4bqBACBFeWL2fTP6lsL3TkJXJll3cHHlM2sX
 aaRXEt0CB5e7N1dyjz/Dz/GSvyK/QYHyjcnzLFoZFizCzhU/yMxrUWPIXBQpHROw5Zrx
 yVqb72t0JDYGmDUGsvf19WwP4OxOdOxrpYobZpyqHCDePuDUd9netijSDBXlYjGdUQ4f
 bgzghMfk713pNzbBxG2hQQGv7pQ6uIn1t0w08Pr6wRo2dSL10Q/FPD1h5Wbd49F6mpOq
 KmaJWUfWcK0ReDwGoeJZogyxGo0rrMIfwymOzZj392auMuRwTxymGs8BeVYAODARtZYd
 Nk8A==
X-Gm-Message-State: AOJu0YzvVBrLY76DusGPWT3Q9bpDvRNhzQbKnljpeaRX06qsVHIvHVe4
 EmJzsnvrl10GFsQxRRW5QPsQOXHUJ9r16kt+Rv8qn7Yk5OVWTtd4jxn17eeQEVqTBfQk5Wld6dz
 xtxznGkmTch6r8CAYYFpNKI4Zs/7n2Af4fjJDMeKJ
X-Google-Smtp-Source: AGHT+IFw2/EwrNYTIS55C5hxcQZhd5c/BmOdzrLzjIAteAReteiQp7PShjiNPwDyRWIlFRv/57WYjXqFa4bYu4vEra0=
X-Received: by 2002:a2e:95c1:0:b0:2cd:b0a2:ba5a with SMTP id
 y1-20020a2e95c1000000b002cdb0a2ba5amr329245ljh.34.1706221904541; Thu, 25 Jan
 2024 14:31:44 -0800 (PST)
MIME-Version: 1.0
References: <20240120025251.967183-1-alec.r.brown@oracle.com>
In-Reply-To: <20240120025251.967183-1-alec.r.brown@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 26 Jan 2024 01:31:35 +0300
Message-ID: <CAEaD8JOd_SCOi+L_ZOGOw09CmeqRLqMtqfkb5G0qhiRH80Sg8w@mail.gmail.com>
Subject: Re: [PATCH 0/3] Clean up unused values
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x234.google.com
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
Content-Type: multipart/mixed; boundary="===============8826239606100773286=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8826239606100773286==
Content-Type: multipart/alternative; boundary="000000000000873c22060fccbe68"

--000000000000873c22060fccbe68
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I oppose to all 3 patches. These assignments are not redundant but keep an
important invariant: the variable in question can be passed to free().
For this it needs to either be NULL or point to a valid allocated memory.
In this code this ensures that we never double free even after code changes

Le sam. 20 janv. 2024, 05:53, Alec Brown <alec.r.brown@oracle.com> a =C3=A9=
crit :

> Coverity listed three unused value bugs in the GRUB. These patches help
> clean
> up and remove these uneccessary bits of code.
>
> The Coverity bugs being addressed are:
> CID 428875
> CID 428876
> CID 428877
>
> Alec Brown (3):
>       fs/jfs.c: Clean up redundant code
>       osdep/unix/getroot.c: Clean up redundant code
>       loader/i386/multiboot_mbi.c: Clean up redundant code
>
>  grub-core/fs/jfs.c                    | 1 -
>  grub-core/loader/i386/multiboot_mbi.c | 2 +-
>  grub-core/osdep/unix/getroot.c        | 1 -
>  3 files changed, 1 insertion(+), 3 deletions(-)
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000873c22060fccbe68
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I oppose to all 3 patches. These assignments are not redu=
ndant but keep an important invariant: the variable in question can be pass=
ed to free().<div dir=3D"auto">For this it needs to either be NULL or point=
 to a valid allocated memory. In this code this ensures that we never doubl=
e free even after code changes</div></div><br><div class=3D"gmail_quote"><d=
iv dir=3D"ltr" class=3D"gmail_attr">Le sam. 20 janv. 2024, 05:53, Alec Brow=
n &lt;<a href=3D"mailto:alec.r.brown@oracle.com">alec.r.brown@oracle.com</a=
>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Coverity=
 listed three unused value bugs in the GRUB. These patches help clean<br>
up and remove these uneccessary bits of code.<br>
<br>
The Coverity bugs being addressed are:<br>
CID 428875<br>
CID 428876<br>
CID 428877<br>
<br>
Alec Brown (3):<br>
=C2=A0 =C2=A0 =C2=A0 fs/jfs.c: Clean up redundant code<br>
=C2=A0 =C2=A0 =C2=A0 osdep/unix/getroot.c: Clean up redundant code<br>
=C2=A0 =C2=A0 =C2=A0 loader/i386/multiboot_mbi.c: Clean up redundant code<b=
r>
<br>
=C2=A0grub-core/fs/jfs.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 | 1 -<br>
=C2=A0grub-core/loader/i386/multiboot_mbi.c | 2 +-<br>
=C2=A0grub-core/osdep/unix/getroot.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 1 -<br>
=C2=A03 files changed, 1 insertion(+), 3 deletions(-)<br>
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

--000000000000873c22060fccbe68--


--===============8826239606100773286==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8826239606100773286==--

