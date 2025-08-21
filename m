Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94150CA0EEB
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 20:38:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upC3W-0005pM-Db; Thu, 21 Aug 2025 16:38:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upC3U-0005oG-GQ
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:38:40 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upC3S-00088h-IJ
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:38:40 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-333f8d1ecffso12246621fa.0
 for <grub-devel@gnu.org>; Thu, 21 Aug 2025 13:38:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755808716; x=1756413516; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=tA/tRKjp1++vtlkTQTpMc4q3MOYe54tw89yOY1F02sw=;
 b=hBFJcnC5BRNzsSRuQFUP6aPCnank0gdU0WdMW7dTqQ3HPuFRv9I757Kh6eXRlY9XAa
 xOP5Ds/j28COdiDnrPclp9XNUmvU+YBJQS88SJa2ekx1ZZOIX+UnX7H/3ji6+j2XhUdu
 sfB55ftLEj4tG+oXt4h31CXMJpOqYngP0oQM5ePB5j/2M7ytAJT1VYwn/SSbaXr3UXnU
 QOFC0ivsDePtA3HIzZLkdb52yhGmQ7LlOX2Dz5PDCcIw8qqqOqAsJpzZMHSdO58X0tw6
 R6iMzytJJQDqGwY8LBGlhRdSEcumhLFTSViRSYbL1f8NSxXfux3lx6XNsE86BZ5H9JNx
 ZOWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755808716; x=1756413516;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=tA/tRKjp1++vtlkTQTpMc4q3MOYe54tw89yOY1F02sw=;
 b=ciLEroCDrWym/eBJcEdz32K54u96/H8PLSxPjlYvMQfDPA+/RvjeKVWNMLYQVTXP0F
 yTnxXflp2gh1AaKgTmIg8dcHyGX5akORdEi0B6q4CIvjS+alrxUCpG0lgVICsBikzzRn
 ybbz4zJ/6lSvdpk5y43cQzlxsg3iV8/M6++f4/PqK1QOxCRoS+paLA/rd+cvD946/FPR
 dQwmnNxJW2rUK5GtTFYRIpKkOjYGngYnGvV3dIoYYyiYM6gYNi9vh8zmWTNGSOCiv242
 9EDBodI/Q4km8JrM7/uc0IeypzXi6aSlptStcO/wxMJXRNoUfWUw8UJMO7qSykYdDuVE
 5JRA==
X-Gm-Message-State: AOJu0YxshENIbMZmwdbJXCtg9eedUy3HA/dggKvIX4dbvD39XjFQcaLO
 7B6SJzWRxlDu02DB8pHKpxVsaitQkyph599lcLq8szfrBZkrJAZSqHz4sFA8p5O6v9oWxltkuyQ
 BroylSIfVAMXydi1zLfuybM/NXULuF20=
X-Gm-Gg: ASbGnct8UvMf5rc2F1sr+fv3dHf3ZBK18cbmhiRkrBJmmY370j1TyKT7wrmSz4M9QkA
 1aMUebrWvpRYpAEh3wtg2qcRWONtGwYgBhq3Cwh9DlrAavqJAgNOUi+Otj+HI0waFdeEAspyM3t
 wzdkEba7swoo/eCVepOh3xLXfaWCJiMc7mwtlfaeghj9E6zhYKazIYqUi5GUF67IWiSz77sc5B8
 mEZGw==
X-Google-Smtp-Source: AGHT+IE7CYGtNVTKFlOO/QnMGoUOed48K4OzyPGG3ansi25l3bdRV0Sx6f0PHXul/2SVn3amsukIQtn68FbU25XMjcs=
X-Received: by 2002:a05:651c:41d4:b0:331:e667:90e5 with SMTP id
 38308e7fff4ca-33650ec1fc2mr1295531fa.18.1755808715718; Thu, 21 Aug 2025
 13:38:35 -0700 (PDT)
MIME-Version: 1.0
References: <20250806071630.23984-1-glin@suse.com>
 <20250806071630.23984-9-glin@suse.com>
In-Reply-To: <20250806071630.23984-9-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 21 Aug 2025 23:38:23 +0300
X-Gm-Features: Ac12FXyMK1zLzMB13XNc4zLgfvMHErKIa3yBdLYsgjnOBlj2zCwOdgpQ5GHpIsQ
Message-ID: <CAEaD8JN6fySnD06QvVtauiMJJfv_xpKwEeuxZJnZXnpRqdnJ1A@mail.gmail.com>
Subject: Re: [PATCH v2 8/9] tests/util/grub-fs-tester: Use Argon2id for LUKS2
 test
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>, 
 Waldemar Brodkorb <wbx@openadk.org>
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
Content-Type: multipart/mixed; boundary="===============1249858866803649540=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1249858866803649540==
Content-Type: multipart/alternative; boundary="000000000000cb4aff063ce6124b"

--000000000000cb4aff063ce6124b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good. Reviewed-by: Vladimir Serbinenko<phcoder@gmail.com>

Regards
Vladimir 'phcoder' Serbinenko

Le mer. 6 ao=C3=BBt 2025, 10:16, Gary Lin <glin@suse.com> a =C3=A9crit :

> Given that the LUKS1 test already covers PBKDF2, the default KDF for the
> LUKS2 test has been switched to Argon2id to ensure both algorithms are
> validated.
>
> Signed-off-by: Gary Lin <glin@suse.com>
> Tested-By: Waldemar Brodkorb <wbx@openadk.org>
> ---
>  tests/util/grub-fs-tester.in | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
> index cac58dafa..126f19a7e 100644
> --- a/tests/util/grub-fs-tester.in
> +++ b/tests/util/grub-fs-tester.in
> @@ -860,8 +860,14 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE"
> "$MAXLOGSECSIZE" 1); do
>                     MOUNTDEVICE=3D"/dev/mapper/grub_test-testvol"
>                     MOUNTFS=3Dext2
>                     "mkfs.ext2" -L "$FSLABEL" -q "${MOUNTDEVICE}"  ;;
> -               x"luks"*)
> -                   echo -n "$PASS" | cryptsetup luksFormat --type "$fs"
> --sector-size $SECSIZE --pbkdf pbkdf2 --force-password --disable-locks
> $LODEVICE
> +               xluks1)
> +                   echo -n "$PASS" | cryptsetup luksFormat --type luks1
> --sector-size $SECSIZE --pbkdf pbkdf2 --force-password --disable-locks
> $LODEVICE
> +                   echo -n "$PASS" | cryptsetup open --disable-locks
> $LODEVICE "$DMNAME"
> +                   MOUNTDEVICE=3D"/dev/mapper/${DMNAME}"
> +                   MOUNTFS=3Dext2
> +                   "mkfs.ext2" -L "$FSLABEL" -q "${MOUNTDEVICE}"  ;;
> +               xluks2)
> +                   echo -n "$PASS" | cryptsetup luksFormat --type luks2
> --sector-size $SECSIZE --pbkdf argon2id --force-password --disable-locks
> $LODEVICE
>                     echo -n "$PASS" | cryptsetup open --disable-locks
> $LODEVICE "$DMNAME"
>                     MOUNTDEVICE=3D"/dev/mapper/${DMNAME}"
>                     MOUNTFS=3Dext2
> --
> 2.43.0
>
>

--000000000000cb4aff063ce6124b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Looks good. Reviewed-by: Vladimir Serbinenko&lt;<a h=
ref=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</div><div><br></=
div><div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcode=
r&#39; Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_=
container"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 6 ao=C3=BBt 2025, =
10:16, Gary Lin &lt;<a href=3D"mailto:glin@suse.com">glin@suse.com</a>&gt; =
a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Given that the =
LUKS1 test already covers PBKDF2, the default KDF for the<br>
LUKS2 test has been switched to Argon2id to ensure both algorithms are<br>
validated.<br>
<br>
Signed-off-by: Gary Lin &lt;<a href=3D"mailto:glin@suse.com" target=3D"_bla=
nk" rel=3D"noreferrer">glin@suse.com</a>&gt;<br>
Tested-By: Waldemar Brodkorb &lt;<a href=3D"mailto:wbx@openadk.org" target=
=3D"_blank" rel=3D"noreferrer">wbx@openadk.org</a>&gt;<br>
---<br>
=C2=A0tests/util/<a href=3D"http://grub-fs-tester.in" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">grub-fs-tester.in</a> | 10 ++++++++--<br>
=C2=A01 file changed, 8 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/tests/util/<a href=3D"http://grub-fs-tester.in" rel=3D"norefer=
rer noreferrer" target=3D"_blank">grub-fs-tester.in</a> b/tests/util/<a hre=
f=3D"http://grub-fs-tester.in" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">grub-fs-tester.in</a><br>
index cac58dafa..126f19a7e 100644<br>
--- a/tests/util/<a href=3D"http://grub-fs-tester.in" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">grub-fs-tester.in</a><br>
+++ b/tests/util/<a href=3D"http://grub-fs-tester.in" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">grub-fs-tester.in</a><br>
@@ -860,8 +860,14 @@ for LOGSECSIZE in $(range &quot;$MINLOGSECSIZE&quot; &=
quot;$MAXLOGSECSIZE&quot; 1); do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MOUNT=
DEVICE=3D&quot;/dev/mapper/grub_test-testvol&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MOUNT=
FS=3Dext2<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot=
;mkfs.ext2&quot; -L &quot;$FSLABEL&quot; -q &quot;${MOUNTDEVICE}&quot;=C2=
=A0 ;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x&quot;luks&quot;*)=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo =
-n &quot;$PASS&quot; | cryptsetup luksFormat --type &quot;$fs&quot; --secto=
r-size $SECSIZE --pbkdf pbkdf2 --force-password --disable-locks $LODEVICE<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xluks1)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo =
-n &quot;$PASS&quot; | cryptsetup luksFormat --type luks1 --sector-size $SE=
CSIZE --pbkdf pbkdf2 --force-password --disable-locks $LODEVICE<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo =
-n &quot;$PASS&quot; | cryptsetup open --disable-locks $LODEVICE &quot;$DMN=
AME&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MOUNT=
DEVICE=3D&quot;/dev/mapper/${DMNAME}&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MOUNT=
FS=3Dext2<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot=
;mkfs.ext2&quot; -L &quot;$FSLABEL&quot; -q &quot;${MOUNTDEVICE}&quot;=C2=
=A0 ;;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xluks2)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo =
-n &quot;$PASS&quot; | cryptsetup luksFormat --type luks2 --sector-size $SE=
CSIZE --pbkdf argon2id --force-password --disable-locks $LODEVICE<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo =
-n &quot;$PASS&quot; | cryptsetup open --disable-locks $LODEVICE &quot;$DMN=
AME&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MOUNT=
DEVICE=3D&quot;/dev/mapper/${DMNAME}&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MOUNT=
FS=3Dext2<br>
-- <br>
2.43.0<br>
<br>
</blockquote></div>

--000000000000cb4aff063ce6124b--


--===============1249858866803649540==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1249858866803649540==--

