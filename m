Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5377CC36010
	for <grub-devel@archiver.kernel.org>; Fri,  4 Apr 2025 13:51:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0hSM-0005ci-Gq; Fri, 04 Apr 2025 09:51:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0hSL-0005cY-3s
 for grub-devel@gnu.org; Fri, 04 Apr 2025 09:51:37 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0hSJ-0003B9-6x
 for grub-devel@gnu.org; Fri, 04 Apr 2025 09:51:36 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-30de488cf81so21119481fa.1
 for <grub-devel@gnu.org>; Fri, 04 Apr 2025 06:51:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743774693; x=1744379493; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=1On+C15CpKCttlshD0H/LtmEGJpNy5xzBA1+i1xo9vY=;
 b=Wi+9quWqdYoK0zy7opYHYuwhK/3qONrArnAmIlaWHbZ9y+AGlNFvKzZXz3WOEKN72z
 0fbhtEyEt7oeDFf2yegLiBabsrF8efjOyGBR0heYYh8LdSnuQ7lkIpZ3hGeAXD5JKHfr
 fSj/LVLrZaf5as9WdrOspHZblT17s9b7ZM2twAXSgF/WVPs+k5CCo3hPY9FjYw+3MtNo
 bYMpA0JDNeNfkdF7AoPLBsTkix2a4L5bqRbuf7M8Wv2ApirSjYsKHfUck8m3vfD+8sIC
 HJXDiKSN1ZlBZffizn4b8RJ70/UOn9408UkdzmUjLHAfnYlqzPOdjGeQf2NDZyNRCgrm
 9YrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743774693; x=1744379493;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=1On+C15CpKCttlshD0H/LtmEGJpNy5xzBA1+i1xo9vY=;
 b=UBoTSXrBWGBr78WPbqhV4DByPCk+7/SR8hEIBegeLQ97zlPqi1TYoYS27OdbXsB0So
 LVIa0/0cPjyVs2FdAqMAyawN8WSuoHSqeXnoROnwv2udcaLNdz7OfHkW2D2mAOo40v7R
 k8sxKA93snLCxpjMBsy/+UrDqQWpHlqRSVujcXlFP6I95xYWNUcTTMrAVG0eqnXjEiYU
 YipRJD8SrMkFm+pJAo3NPUzJGWHIcTkmr2u5gAcQqgNLSjjAszSLQtQlWom7HSoxupR1
 bJY8ur4QQekqVcIO9BRgougZ68D0OcWAm4v4NZJO5V0vK7MguTK4uMlX/F7uSxQYDYHO
 ojig==
X-Gm-Message-State: AOJu0YxBFQHTEwrGfZlCkzpBNELR4kWkZCdUcBOXXAOWW0hQcuiR7Grq
 d2k4/hnFdcQqOVpCKQyrrN873oED8f/XB3EjZpjh3gsZWu27AQAdxWU4pm2BO3q266VwJcCqJqJ
 tx/gj8ZKqgV+PdZLT/a3rKkH9hoCUCQ==
X-Gm-Gg: ASbGncvoMmYiDtXYXmYguEDR0RIJXEVSZaqtMfUFv6nfv8eWqOTP2PMLV0um/eTtInf
 GVuKCXxkLwgcWJWrBW5fRH8cCZn6YXeBtVa+CpbTmV13noOjDFByFUClEKaDdOF3ULeSfGAq6Rs
 VBerwCtSarPVJ7dIpuqqAZM4fAcV3b
X-Google-Smtp-Source: AGHT+IGUmN4PpPeUQOL2U5rMq7XDYHY/JZbjIYtx8SMWnzH5gi0qKwXezjd0o22Mec/tAl+cir/ZbdR2PSwhO1g8IoM=
X-Received: by 2002:a2e:a910:0:b0:30b:f775:bae5 with SMTP id
 38308e7fff4ca-30f0a0ef029mr11973501fa.6.1743774692775; Fri, 04 Apr 2025
 06:51:32 -0700 (PDT)
MIME-Version: 1.0
References: <CADnyKV8LBAF6-aGizavVzK_f=oogK9bCJ4RFVsXRjHa81wbgRw@mail.gmail.com>
In-Reply-To: <CADnyKV8LBAF6-aGizavVzK_f=oogK9bCJ4RFVsXRjHa81wbgRw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 4 Apr 2025 16:51:23 +0300
X-Gm-Features: ATxdqUEts30I8wJbSPo-piR-04NC1415uCL_yIsvIjRMQXI3CInO4fx6y190LhY
Message-ID: <CAEaD8JOG6j9Uq8JxkRoModC27FcwwrfTV5203fxSodKQy0m22A@mail.gmail.com>
Subject: Re: [RESEND PATCH 1/1] loader/efi/chainloader: Enhance error messages
 in chainloader command
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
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
Content-Type: multipart/mixed; boundary="===============4810824276798295977=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4810824276798295977==
Content-Type: multipart/alternative; boundary="000000000000219e050631f42f9d"

--000000000000219e050631f42f9d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 4 avr. 2025, 00:25, khaliid caliy <khaliidcaliy@gmail.com> a =C3=A9=
crit :

> Well i apologies the error message were somehow bad on my previous
> patch, and needed some improvement.
>
> diff --git a/grub-core/loader/efi/chainloader.c
> b/grub-core/loader/efi/chainloader.c
> index 869307bf3..4fd46dfda 100644
> --- a/grub-core/loader/efi/chainloader.c
> +++ b/grub-core/loader/efi/chainloader.c
> @@ -346,6 +346,12 @@ grub_cmd_chainloader (grub_command_t cmd
> __attribute__ ((unused)),
>     {
>       if (status =3D=3D GRUB_EFI_OUT_OF_RESOURCES)
>        grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of resources");
> +      else if (status =3D=3D GRUB_EFI_INVALID_PARAMETER)
> +       grub_error (GRUB_ERR_BAD_ARGUMENT, "the image supplied
> paramters are invalid");
>
Typo

> +      else if (status =3D=3D GRUB_EFI_NOT_FOUND)
> +       grub_error (GRUB_ERR_FILE_NOT_FOUND, "the image not found");
> +      else if (status =3D=3D GRUB_EFI_UNSUPPORTED)
> +       grub_error (GRUB_ERR_BAD_OS, "grub doesn't support this image");
>
This has nothing to do with what GRUB supports. It's about what firmware
supports.

How did you choose which error codes to translate? Did you actually see
them? Are those distinctions useful without knowing EFI spec? Maybe it's
better to just print EFI error in hex?

>       else
>        grub_error (GRUB_ERR_BAD_OS, "cannot load image");
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000219e050631f42f9d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 4 avr. 2025, 00:25, khal=
iid caliy &lt;<a href=3D"mailto:khaliidcaliy@gmail.com">khaliidcaliy@gmail.=
com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Wel=
l i apologies the error message were somehow bad on my previous<br>
patch, and needed some improvement.<br>
<br>
diff --git a/grub-core/loader/efi/chainloader.c<br>
b/grub-core/loader/efi/chainloader.c<br>
index 869307bf3..4fd46dfda 100644<br>
--- a/grub-core/loader/efi/chainloader.c<br>
+++ b/grub-core/loader/efi/chainloader.c<br>
@@ -346,6 +346,12 @@ grub_cmd_chainloader (grub_command_t cmd<br>
__attribute__ ((unused)),<br>
=C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 if (status =3D=3D GRUB_EFI_OUT_OF_RESOURCES)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_OUT_OF_MEMORY, &quot;out of=
 resources&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 else if (status =3D=3D GRUB_EFI_INVALID_PARAMETER)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;the im=
age supplied<br>
paramters are invalid&quot;);<br></blockquote></div></div><div dir=3D"auto"=
>Typo=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_co=
ntainer"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 else if (status =3D=3D GRUB_EFI_NOT_FOUND)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_FILE_NOT_FOUND, &quot;the =
image not found&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 else if (status =3D=3D GRUB_EFI_UNSUPPORTED)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_OS, &quot;grub doesn&#=
39;t support this image&quot;);<br></blockquote></div></div><div dir=3D"aut=
o">This has nothing to do with what GRUB supports. It&#39;s about what firm=
ware supports.=C2=A0</div><div dir=3D"auto"><br></div><div dir=3D"auto">How=
 did you choose which error codes to translate? Did you actually see them? =
Are those distinctions useful without knowing EFI spec? Maybe it&#39;s bett=
er to just print EFI error in hex?</div><div dir=3D"auto"><div class=3D"gma=
il_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0 =C2=A0 else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_OS, &quot;cannot load i=
mage&quot;);<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000219e050631f42f9d--


--===============4810824276798295977==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4810824276798295977==--

