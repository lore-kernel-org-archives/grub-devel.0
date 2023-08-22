Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CC92BEE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:46:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZCV-0003tj-GC; Tue, 22 Aug 2023 17:46:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZCR-0003r6-9n
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:46:08 -0400
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZCO-0002gD-GG
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:46:06 -0400
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-3ff0146dbd8so971325e9.1
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 14:46:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692740762; x=1693345562;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=yGqUIN7EvCR8TeJfgjyUIrxM8hFOH+ZCDGtyUyQ2w68=;
 b=ImPNohtiW+1fmB3Gb6aJUhKf57+1us/J9ikuFFUDxqDwPtsDq9phAX5ywcWpmdetev
 uAEGKk7wuDsrFu8Eyuzo48X8dRqZuqUFRosYrN1npxxOUG9frph7UQh4wdFIO1z4RYkZ
 cmjAm9xMRi/RoM+UB2hSSHgfQEHvuMcn9zEVbRgSp6yZn8FET0xfNWsz4LVZh4sLpe0j
 a0ZT/Q4QbLBIWuW+OnNcbJYfNb3BwQMUARhfwDN1px1HYJ/+TnJVDfKKijWZCO4UxkF2
 zEHWS1X4J8kkoIVWqXeVy8cIR68lNIRCArlme3uN5WECag3kV9hIB8umGG0MCTbQKs8+
 Fs9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692740762; x=1693345562;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=yGqUIN7EvCR8TeJfgjyUIrxM8hFOH+ZCDGtyUyQ2w68=;
 b=YowAMaLWR17uJOYNq7rmkOCgRr8/qGckzIsOg3wxR54sgyvF4Dj/HqpZZ6AfipLLwo
 aMeb6P5VG2dSs+SFRnGzhbFwRDmdx75H13vi1e6gsQc6w+bCekermIEIdqqd8QHShGnt
 0yTWg6c6AZ8gsu4iVcUwHJHIUsw3wrkjcCHFQ6TYbTGBcHObYOwl1U3FnL2gVsmFmO3d
 8nZKOVG+n3Cl1xcwFHJMMMBKItNr/3kkJNZ5n21/pqW+i+shMN+19DG/yO0tphASq3Hv
 yyI08lXcY9UKzOY5jWiAPuRtjv31KkcZoMdenwk361ofA/RQUbcszo3kLequvp/vWxjA
 rdPw==
X-Gm-Message-State: AOJu0YxdR6XkSnVAwE8uwhBKXAH2SfoA1Yuz1YmceuQFEWOnOyfqsjwJ
 tAB3pg2r4y4OiHEF87fZ7Y2ajjOW0NXUc7kgEVB3NuYbJ92eKA==
X-Google-Smtp-Source: AGHT+IFbwGJ2xhMgmq2OAsVV9XsyAzqyu66omcIUCQFvnzSZirVOPW19TBHxsUVqVx+1RyKVgNBmW64fvi5ENnWj7io=
X-Received: by 2002:a05:600c:2307:b0:3fd:1cfa:939e with SMTP id
 7-20020a05600c230700b003fd1cfa939emr8693035wmo.4.1692740762034; Tue, 22 Aug
 2023 14:46:02 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-15-vitaly.kuzmichev@rtsoft.de>
In-Reply-To: <20230822213924.183321-15-vitaly.kuzmichev@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Aug 2023 23:45:50 +0200
Message-ID: <CAEaD8JMw6SUFynT2qyxpZ9JeKWA_3Y3iaT0d93KTRSmSQUM3FQ@mail.gmail.com>
Subject: Re: [PATCH v5 14/16] fs/fat: Simplify to use
 grub_utf16_to_utf8_alloc()
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x329.google.com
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
Content-Type: multipart/mixed; boundary="===============4220465541313553649=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4220465541313553649==
Content-Type: multipart/alternative; boundary="000000000000d164ee060389ebc5"

--000000000000d164ee060389ebc5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM

Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft=
.de>
a =C3=A9crit :

> Transform grub_fat_label() function to use grub_utf16_to_utf8_alloc()
> helper function to convert volume label from UTF-16 to UTF-8.
>
> Signed-off-by: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
> ---
>  grub-core/fs/fat.c | 20 ++++++++------------
>  1 file changed, 8 insertions(+), 12 deletions(-)
>
> diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
> index 24d0b629b..64e9be80d 100644
> --- a/grub-core/fs/fat.c
> +++ b/grub-core/fs/fat.c
> @@ -1157,23 +1157,19 @@ grub_fat_label (grub_device_t device, char **labe=
l)
>        /* Volume label. */
>        if (dir.entry_type =3D=3D 0x83)
>         {
> +         grub_uint8_t *p;
>           grub_size_t chc;
> -         grub_uint16_t t[ARRAY_SIZE (dir.type_specific.volume_label.str)=
];
> -         grub_size_t i;
> -         *label =3D grub_malloc (ARRAY_SIZE
> (dir.type_specific.volume_label.str)
> -                               * GRUB_MAX_UTF8_PER_UTF16 + 1);
> -         if (!*label)
> +
> +         chc =3D grub_min(dir.type_specific.volume_label.character_count=
,
> +                        ARRAY_SIZE (dir.type_specific.volume_label.str))=
;
> +         p =3D grub_utf16_to_utf8_alloc (dir.type_specific.volume_label.=
str,
> +                                       chc, UTF16_LE);
> +         if (!p)
>             {
>               grub_free (root.data);
>               return grub_errno;
>             }
> -         chc =3D dir.type_specific.volume_label.character_count;
> -         if (chc > ARRAY_SIZE (dir.type_specific.volume_label.str))
> -           chc =3D ARRAY_SIZE (dir.type_specific.volume_label.str);
> -         for (i =3D 0; i < chc; i++)
> -           t[i] =3D grub_le_to_cpu16
> (dir.type_specific.volume_label.str[i]);
> -         *grub_utf16_to_utf8 ((grub_uint8_t *) *label, t,
> -                              chc, UTF16_CPU) =3D '\0';
> +         *label =3D (char *) p;
>         }
>      }
>
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d164ee060389ebc5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">LGTM</div><br><div class=3D"gmail_quote"><div dir=3D"ltr"=
 class=3D"gmail_attr">Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev &l=
t;<a href=3D"mailto:vitaly.kuzmichev@rtsoft.de">vitaly.kuzmichev@rtsoft.de<=
/a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Transfo=
rm grub_fat_label() function to use grub_utf16_to_utf8_alloc()<br>
helper function to convert volume label from UTF-16 to UTF-8.<br>
<br>
Signed-off-by: Vitaly Kuzmichev &lt;<a href=3D"mailto:vitaly.kuzmichev@rtso=
ft.de" target=3D"_blank" rel=3D"noreferrer">vitaly.kuzmichev@rtsoft.de</a>&=
gt;<br>
---<br>
=C2=A0grub-core/fs/fat.c | 20 ++++++++------------<br>
=C2=A01 file changed, 8 insertions(+), 12 deletions(-)<br>
<br>
diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c<br>
index 24d0b629b..64e9be80d 100644<br>
--- a/grub-core/fs/fat.c<br>
+++ b/grub-core/fs/fat.c<br>
@@ -1157,23 +1157,19 @@ grub_fat_label (grub_device_t device, char **label)=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Volume label. */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (dir.entry_type =3D=3D 0x83)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint8_t *p;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_size_t chc;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint16_t t[ARRAY_SIZE (dir.type_spe=
cific.volume_label.str)];<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_size_t i;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*label =3D grub_malloc (ARRAY_SIZE (dir.=
type_specific.volume_label.str)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* GRUB_MAX_UTF8_PER_UTF16 + 1);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!*label)<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0chc =3D grub_min(dir.type_specific.volum=
e_label.character_count,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 ARRAY_SIZE (dir.type_specific.volume_label.str));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0p =3D grub_utf16_to_utf8_alloc (dir.type=
_specific.volume_label.str,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0chc, UTF1=
6_LE);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!p)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (root.data);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0chc =3D dir.type_specific.volume_label.c=
haracter_count;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (chc &gt; ARRAY_SIZE (dir.type_specif=
ic.volume_label.str))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0chc =3D ARRAY_SIZE (dir.type_spec=
ific.volume_label.str);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; chc; i++)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0t[i] =3D grub_le_to_cpu16 (dir.ty=
pe_specific.volume_label.str[i]);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*grub_utf16_to_utf8 ((grub_uint8_t *) *l=
abel, t,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 chc, UTF16_CPU) =3D &#39;\0&#39;;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*label =3D (char *) p;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-- <br>
2.34.1<br>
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

--000000000000d164ee060389ebc5--


--===============4220465541313553649==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4220465541313553649==--

