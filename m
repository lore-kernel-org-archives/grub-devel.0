Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DC305C3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 18:11:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txrhF-0004VI-Pq; Thu, 27 Mar 2025 14:11:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txrh3-0004UX-QB
 for grub-devel@gnu.org; Thu, 27 Mar 2025 14:11:06 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txrgz-0001cH-WD
 for grub-devel@gnu.org; Thu, 27 Mar 2025 14:11:04 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-30bd21f887aso10235661fa.1
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 11:11:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743099059; x=1743703859; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=XfcWWqq6CH7Vdur0UEyCINASHxzgCbwsStN275BsxuE=;
 b=j3xJO1TbfklIatFTIhJlE5v734w0H9RnKIhTSRuAH4xtnOrkGyCmN6OyvC53v+sb/E
 zbGZAN8MKCBwagq7XqMnZUXZ+6xvE47hiEoz5mBoKF0jnRp8pXc4QbmBVReJEd67T/OV
 XTSsPsyfda/ZUcI6epNyakla9WYMrwqgInAfBBQGMyQl5UxJnghsQDack4Py7jKkUFI2
 KKWDgSMeLoUn+5CPwxQ+XZSYn93RmeWqBmrXVgAUC6vnEH1GogTY01LALd3wTsLQr6h+
 bwd1HaVVYuqN7wBYUyq0vkWKtWCwSc4jMCqEPNXmk9Pq7LcyThJ3dfypfKKnWU+juY2c
 wn4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743099059; x=1743703859;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=XfcWWqq6CH7Vdur0UEyCINASHxzgCbwsStN275BsxuE=;
 b=Gnoc7sF0Fug5WgkNURZO5lwNXD3Jt0K512B+UeBpNpydIcv7/QRSHQJTdnwIzgja4f
 JiV9G9FECs8K92N8uulnLr8s+fwlG/ZfAdk3o0Eep73aQjW0wnvzjGOqIHIiY8S0GmvE
 A2lUrUUhnXw4Pk3gAn06LPhNz2+fFzyTgoUO1BzaAqCJasrsqtO5Xo0XV/mWUFXauqoj
 AH/5OA3TojgItqKtXkpc4lmzavCSj35oDjfgO8dG9He+WIAFQWjgGcPj6ffgm0ycuaJN
 MWfuNFurqywF1kAwetktU2U3cDZCu/iXIIenH8Crf77WaN/oqAah24xLJPQQdkrl0iyQ
 opGQ==
X-Gm-Message-State: AOJu0YxlwbTYC4G/Z7ZERLvBTOsJtWrVO1WqP1PRERsSUt2kwB1JqL+L
 AlmBMSzfnSkqmVBy/dd4Z1ioxwnZDPjxn4br5DN0JfGNMJhmnUnbFtRuG81tNNsZ34x7COJ7iA/
 YjHOm75oGqy5BndlpueeGIDbn/PxnOA==
X-Gm-Gg: ASbGncttOkt5pnp84XnDzSo3zKvxew54my5fAN9GGWwIErLbkBtJV8JCpaTVYOF0/wU
 vnncCQBAysAIWETjX3nuBDvuMvd0D0TvYXa+6zLjC2+Mm2p6tNg7XT86QjPPjmPrZQnOd9JtNVU
 YpM9jwN4WFYbYPBAQpQzX5P05J4Q==
X-Google-Smtp-Source: AGHT+IF8WS4QuIHXJrwMbIq7BZgucO/Xc2avWx24gqdK7AmgKibII+uBm4lRKI8+VrxrqyTyrBhswfuETmMmB8HXpE0=
X-Received: by 2002:a05:651c:1507:b0:30b:c91d:35cb with SMTP id
 38308e7fff4ca-30dc5db1ab1mr24084251fa.4.1743099058931; Thu, 27 Mar 2025
 11:10:58 -0700 (PDT)
MIME-Version: 1.0
References: <20250327175635.925615-1-lidong.chen@oracle.com>
 <20250327175635.925615-5-lidong.chen@oracle.com>
In-Reply-To: <20250327175635.925615-5-lidong.chen@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Mar 2025 21:10:50 +0300
X-Gm-Features: AQ5f1JqTMkRTX9GrrMgYC1t7ffZR19rCqwD5yq19PEZW_J6c1aTH_dqcoAGaNnQ
Message-ID: <CAEaD8JNO9UMfEZNsP5EM-W7pGuVV_k4FQ57BeMbB5BZdqSgDdg@mail.gmail.com>
Subject: Re: [PATCH 4/5] fs/btrfs: Fix memory leaks
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Ross Philipson <ross.philipson@oracle.com>, 
 Lidong Chen <lidong.chen@oracle.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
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
Content-Type: multipart/mixed; boundary="===============2267898015076920969=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2267898015076920969==
Content-Type: multipart/alternative; boundary="000000000000374e68063156e0e0"

--000000000000374e68063156e0e0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-By : Vladimir Serbinenko<phcoder@gmail.com>

Le jeu. 27 mars 2025, 20:57, Lidong Chen via Grub-devel <grub-devel@gnu.org=
>
a =C3=A9crit :

> Fix memory leaks in grub_btrfs_extent_read() and
> grub_btrfs_dir().
>
> Fixes: CID 473842
> Fixes: CID 473871
>
> Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
> ---
>  grub-core/fs/btrfs.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index 9c1e925c9..7bf8d922f 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -1538,7 +1538,10 @@ grub_btrfs_extent_read (struct grub_btrfs_data
> *data,
>           err =3D lower_bound (data, &key_in, &key_out, tree,
>                              &elemaddr, &elemsize, &desc, 0);
>           if (err)
> -           return -1;
> +           {
> +             grub_free (desc.data);
> +             return -1;
> +           }
>           if (key_out.object_id !=3D ino
>               || key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_EXTENT_ITEM)
>             {
> @@ -2115,6 +2118,7 @@ grub_btrfs_dir (grub_device_t device, const char
> *path,
>    if (err)
>      {
>        grub_btrfs_unmount (data);
> +      grub_free (desc.data);
>        return err;
>      }
>    if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000374e68063156e0e0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-By : Vladimir Serbinenko&lt;<a href=3D"mailto:ph=
coder@gmail.com">phcoder@gmail.com</a>&gt;</div><br><div class=3D"gmail_quo=
te gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 27 =
mars 2025, 20:57, Lidong Chen via Grub-devel &lt;<a href=3D"mailto:grub-dev=
el@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">Fix memory leaks in grub_btrfs_extent_read() and<br=
>
grub_btrfs_dir().<br>
<br>
Fixes: CID 473842<br>
Fixes: CID 473871<br>
<br>
Signed-off-by: Lidong Chen &lt;<a href=3D"mailto:lidong.chen@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">lidong.chen@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/btrfs.c | 6 +++++-<br>
=C2=A01 file changed, 5 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c<br>
index 9c1e925c9..7bf8d922f 100644<br>
--- a/grub-core/fs/btrfs.c<br>
+++ b/grub-core/fs/btrfs.c<br>
@@ -1538,7 +1538,10 @@ grub_btrfs_extent_read (struct grub_btrfs_data *data=
,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D lower_bound (data, &amp;key_in, =
&amp;key_out, tree,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;elemaddr, &amp;elemsize, &amp;desc, 0);=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (desc.data);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (key_out.object_id !=3D ino<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 || key_out.type !=3D GRUB_=
BTRFS_ITEM_TYPE_EXTENT_ITEM)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
@@ -2115,6 +2118,7 @@ grub_btrfs_dir (grub_device_t device, const char *pat=
h,<br>
=C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_btrfs_unmount (data);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (desc.data);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM<br>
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

--000000000000374e68063156e0e0--


--===============2267898015076920969==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2267898015076920969==--

