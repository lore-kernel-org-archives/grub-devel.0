Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53650D5C0C0
	for <grub-devel@archiver.kernel.org>; Fri,  8 Nov 2024 12:08:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t9NmI-0003dt-D8; Fri, 08 Nov 2024 07:07:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t9NmF-0003dF-OJ
 for grub-devel@gnu.org; Fri, 08 Nov 2024 07:07:48 -0500
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t9NmD-0007i2-P5
 for grub-devel@gnu.org; Fri, 08 Nov 2024 07:07:47 -0500
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-2fb4af0b6beso33854611fa.3
 for <grub-devel@gnu.org>; Fri, 08 Nov 2024 04:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1731067662; x=1731672462; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=2K8BIpsw5A/LZC98RzoEF8h68Fs6/AfWMLsKFQY4Zlk=;
 b=Gg8jsfWEgZKNOYsnYoaK11p+qYLMjvEL1TW7IKOS0d3R2Ws62QxbfOoaVPfMmMfqN7
 E5QhvqpWW74ZvR/9uiiwqOnOnIwwxweT/8dh8QvbnL41lV5FGGELdSb1c1p3s5WRLstj
 mF2THOT6nSnf1Wu9Hle85cksMiZWQ7Xn1FJvg7CCR2+piwl4gM4PF553itJHSZmzO2Zy
 7XTEuNLPAkSAXMRGZqrDPeIc4G70uYPezqMrfW1kGVjnyJJgHSDaEDssDhCfJe8UG4hH
 qwFD9R3kqvTST3CBThr2jff3VoYEYplECUMY3BbkZQJB/g0g+t90fWspWMAMHLAvjYHK
 oKDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731067662; x=1731672462;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=2K8BIpsw5A/LZC98RzoEF8h68Fs6/AfWMLsKFQY4Zlk=;
 b=H0S+r461VeQ621aNSGT0aYGoF7aXuT5WRZo8BG/1eZ31Doo5/095a9rl9Pic7wQnbl
 RTFXFegCLfYPEBrZDZzBEpo/4np9IE1NJC9VfjYnUowVoiAAN9ZNL9VoFUMqw6ZPWwgZ
 jy+lxD89KIxBZmmOHi7342bfkzcNbfOrj/yyvATpvhErEjLUHQ3B7tap4cgmOXetIAzg
 WGx4Uvs9XHOa0+VQIEUSg4BjT3F4Kcfxt4PnXNAOxdUBEyshjcM66rbQweVnh8cOc6Ce
 yJWkR0s6i2oshe6pBpUXSgh6dqJKVOeGFe7gtFswrsXQTVfvHDJDuHqdMeolPxiJ7AN+
 GuAw==
X-Gm-Message-State: AOJu0YxV45XhuHY8+F64Lx3iXH/mdpjAm3s2iDdn0ISYkDcCV6M37jSN
 KfHUCLwwjMmfiTJoHW2LhUZPE5JfRaS69+UDzADdngoir+YIQa11G16/7JxMuyYDbbxn2SmxgyJ
 CR+By4HuwIxnR519iYmMR+lkT1VSHiXCA
X-Google-Smtp-Source: AGHT+IFL0YXH7+V6OuvH5odypRaUbwocoCs2NgwPP+BsdJXVZ0cd00HH5JK7ZOwJt34xTtcVaG0MdqW8yoId2yXZHuY=
X-Received: by 2002:a2e:bc86:0:b0:2fa:d604:e519 with SMTP id
 38308e7fff4ca-2ff20187e23mr26507361fa.11.1731067661692; Fri, 08 Nov 2024
 04:07:41 -0800 (PST)
MIME-Version: 1.0
References: <20241108111118.37697-1-avnish@linux.ibm.com>
In-Reply-To: <20241108111118.37697-1-avnish@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 8 Nov 2024 15:07:29 +0300
Message-ID: <CAEaD8JMqP4_uP5cZutSMGWvGMxbHAvNh10VCMO4ZcbqvLAQ9zw@mail.gmail.com>
Subject: Re: [PATCH] Mandatory install device check for PowerPC
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22c.google.com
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
Content-Type: multipart/mixed; boundary="===============2253372161098110523=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2253372161098110523==
Content-Type: multipart/alternative; boundary="0000000000000eb8d206266599f6"

--0000000000000eb8d206266599f6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

As discussed in another thread, this breaks installing from x86 onto
removable disk for PPC Mac which is a supported workflow

Le ven. 8 nov. 2024, 14:13, Avnish Chouhan <avnish@linux.ibm.com> a =C3=A9c=
rit :

> This patch adds a check on install_device while installing grub for
> PowerPC.
> If install_device is not mentioned in grub2-install and machine is detect=
ed
> as PowerPC, the error will be thrown and it will terminates the
> grub2-install
> operation. Running grub2-install on PowerPC without the install_device ma=
y
> result in bootlist corruption. When no install device is specified, it
> attempts
> to load images from the filesystem, which leads to nvram bootlist
> corruption.
> The idea is to fail the operation and avoid creating the invalid boot
> entry.
>
> Signed-off-by: Avnish Chouhan <avnish@linux.ibm.com>
> ---
>  grub-install.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 7dc5657..a049f53 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -1289,6 +1289,17 @@ main (int argc, char *argv[])
>               is_prep =3D 0;
>             }
>         }
> +      else
> +        {
> +         /*
> +          * As the machine has been detected as PowerPC and not the
> PowerMac. We need to check
> +          * whether the install_device has been mentioned while
> installing. If no device has been
> +          * mentioned, we need to exit and mark it as an error as the
> install_device is required for
> +          * PowerPC installation. An installation with no device
> mentioned may lead to corruptions.
> +          */
> +           if (!install_device)
> +             grub_util_error ("%s", _("install device isn't specified
> required for PowerPC"));
> +        }
>      }
>
>    size_t ndev =3D 0;
> --
> 2.39.3
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000eb8d206266599f6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">As discussed in another thread, this breaks installing fr=
om x86 onto removable disk for PPC Mac which is a supported workflow</div><=
br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le ven.=
 8 nov. 2024, 14:13, Avnish Chouhan &lt;<a href=3D"mailto:avnish@linux.ibm.=
com">avnish@linux.ibm.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">This patch adds a check on install_device while installi=
ng grub for PowerPC.<br>
If install_device is not mentioned in grub2-install and machine is detected=
<br>
as PowerPC, the error will be thrown and it will terminates the grub2-insta=
ll <br>
operation. Running grub2-install on PowerPC without the install_device may =
<br>
result in bootlist corruption. When no install device is specified, it atte=
mpts <br>
to load images from the filesystem, which leads to nvram bootlist corruptio=
n. <br>
The idea is to fail the operation and avoid creating the invalid boot entry=
.<br>
<br>
Signed-off-by: Avnish Chouhan &lt;<a href=3D"mailto:avnish@linux.ibm.com" t=
arget=3D"_blank" rel=3D"noreferrer">avnish@linux.ibm.com</a>&gt;<br>
---<br>
=C2=A0grub-install.c | 11 +++++++++++<br>
=C2=A01 file changed, 11 insertions(+)<br>
<br>
diff --git a/util/grub-install.c b/util/grub-install.c<br>
index 7dc5657..a049f53 100644<br>
--- a/util/grub-install.c<br>
+++ b/util/grub-install.c<br>
@@ -1289,6 +1289,17 @@ main (int argc, char *argv[])<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 is_prep =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * As the machine has been detected as P=
owerPC and not the PowerMac. We need to check<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * whether the install_device has been m=
entioned while installing. If no device has been<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * mentioned, we need to exit and mark i=
t as an error as the install_device is required for<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * PowerPC installation. An installation=
 with no device mentioned may lead to corruptions.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!install_device)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (&quot;%s&=
quot;, _(&quot;install device isn&#39;t specified required for PowerPC&quot=
;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0size_t ndev =3D 0;<br>
-- <br>
2.39.3<br>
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

--0000000000000eb8d206266599f6--


--===============2253372161098110523==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2253372161098110523==--

