Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7BA8DCD3437
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 14:08:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slUCd-0000cP-6i; Tue, 03 Sep 2024 10:08:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slUCb-0000VP-Er
 for grub-devel@gnu.org; Tue, 03 Sep 2024 10:08:13 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slUCZ-0008Ja-LC
 for grub-devel@gnu.org; Tue, 03 Sep 2024 10:08:13 -0400
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-5becd359800so5517147a12.0
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 07:08:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725372489; x=1725977289; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=qs/uRwBHMRLqExjk6dpF+WoFEMDqBH243BHix6fuB5c=;
 b=fxEeWaLKSh5ufXZiEjgctIzS88BOwZnWYh6s1T14TfApeu13A/TwJHWBeUjrzzs6Wc
 izTrdDQjB6dAf6Z/Qy9y+O9iaMsOyCqTB3Tj2Hw6SH8e8BvgWg5fZzhKOmm4rCXn1Nxg
 VtEGSmTI2Oa9/vT0G9ULHDpV9oi0wBojJ9QrLKJzAHwRMT2yB6kPnlN4rOfIt9oA22Rp
 AJo3MDCN/sMiNb5D9Zd+Hjo3a7LSy71Anyy7OiMFZMB3I3aU8dR5jeJBEG0zs8qaHymI
 IzOmjQlmkIWR7K1EEoY0he3fpRMz3Wc8Y8qN61AFUgM9/4YhaHdx5l99QnQl5/73IxR0
 aBNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725372489; x=1725977289;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=qs/uRwBHMRLqExjk6dpF+WoFEMDqBH243BHix6fuB5c=;
 b=HZy13vErS/1DL1p5FpPcWXiGU9l4tpc5iY0w5Hs03UdlQaJjKOb9l0lFPJD31X/b99
 3lwfU187AyXa+Y5pZVRnIsOsbrn5Nmuk1ossM5lx3ySxit9AIyVCoSUQ0ScmtlFNoVbb
 xIhMEQHJnHTWHdOSsb+QhP0WcV/hqYGFK5Pq6uC423tpICtM6Ia/40RTTj6MZu9yck8C
 gg2d8Cus7E4+V8G9pwcHb7l0ntTS3vOP0nPz+LP2n7cedIi5TvsoOk0J2PV8lk+M8uow
 KaqSNSKRhdYuiLe3mhQvLPI08xUje5o7q5hPMIWkPwYW6yn5I9ctBI21Y5kTU9v+Yywm
 9u0g==
X-Gm-Message-State: AOJu0YwmXjb9kPBbN9LSNyw2acPzGfxclUBC48bk84hSXQrAwOgczSNl
 /C2WdspVcqdv+Dzt6nkQ1iZ44BPrthqIe3sWW0Yk3IVlGzm5ne8/ptsq6Nwzh7NgWgArUiTfJAm
 W6VH6qMVWgqfcI5sO2hXG59wQLb01HHvq
X-Google-Smtp-Source: AGHT+IED51jucJ/MTWSlceDKhqn6RuXWqYLZI6aD8ta24wM6px6wWnPObaWip9MU9vrzYnB7VIGm+zqgi42gmiBJQ7g=
X-Received: by 2002:a2e:a989:0:b0:2ef:232c:6938 with SMTP id
 38308e7fff4ca-2f61e025793mr96061781fa.6.1725371037201; Tue, 03 Sep 2024
 06:43:57 -0700 (PDT)
MIME-Version: 1.0
References: <20240903080033.2047077-1-frediano.ziglio@cloud.com>
 <20240903080033.2047077-2-frediano.ziglio@cloud.com>
In-Reply-To: <20240903080033.2047077-2-frediano.ziglio@cloud.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 3 Sep 2024 16:43:46 +0300
Message-ID: <CAEaD8JM29uGPoWqUf1f=HptTNzQXLEieexp-ojiE2ihChxy1Xw@mail.gmail.com>
Subject: Re: [PATCH] loader/efi: Reuse len variable
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52b.google.com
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
Content-Type: multipart/mixed; boundary="===============6270738062038431397=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6270738062038431397==
Content-Type: multipart/alternative; boundary="000000000000c741860621373f16"

--000000000000c741860621373f16
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This also sets a variable at it's end. Can you adjust the commit message?
Or even split it?

Le mar. 3 sept. 2024, 11:02, Frediano Ziglio via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> Signed-off-by: Frediano Ziglio <frediano.ziglio@cloud.com>
> ---
>  grub-core/loader/efi/linux.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
> index 803d2541d..1ffbcf9ce 100644
> --- a/grub-core/loader/efi/linux.c
> +++ b/grub-core/loader/efi/linux.c
> @@ -226,7 +226,7 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr,
> grub_size_t size, char *args)
>    loaded_image->load_options_size =3D len =3D
>      (grub_strlen (args) + 1) * sizeof (grub_efi_char16_t);
>    loaded_image->load_options =3D
> -    grub_efi_allocate_any_pages (GRUB_EFI_BYTES_TO_PAGES
> (loaded_image->load_options_size));
> +    grub_efi_allocate_any_pages (GRUB_EFI_BYTES_TO_PAGES (len));
>    if (!loaded_image->load_options)
>      return grub_errno;
>
> @@ -240,7 +240,8 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr,
> grub_size_t size, char *args)
>    /* When successful, not reached */
>    grub_error (GRUB_ERR_BAD_OS, "start_image() returned 0x%"
> PRIxGRUB_EFI_UINTN_T, status);
>    grub_efi_free_pages ((grub_addr_t) loaded_image->load_options,
> -                      GRUB_EFI_BYTES_TO_PAGES
> (loaded_image->load_options_size));
> +                      GRUB_EFI_BYTES_TO_PAGES (len));
> +  loaded_image->load_options =3D NULL;
>  unload:
>    b->unload_image (image_handle);
>
> --
> 2.46.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000c741860621373f16
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">This also sets a variable at it&#39;s end. Can you adjust=
 the commit message? Or even split it?</div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">Le mar. 3 sept. 2024, 11:02, Frediano=
 Ziglio via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel=
@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">Signed-off-by: Frediano Ziglio &lt;<a href=3D"mailto:frediano.ziglio@clou=
d.com" target=3D"_blank" rel=3D"noreferrer">frediano.ziglio@cloud.com</a>&g=
t;<br>
---<br>
=C2=A0grub-core/loader/efi/linux.c | 5 +++--<br>
=C2=A01 file changed, 3 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c<br=
>
index 803d2541d..1ffbcf9ce 100644<br>
--- a/grub-core/loader/efi/linux.c<br>
+++ b/grub-core/loader/efi/linux.c<br>
@@ -226,7 +226,7 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr, grub_=
size_t size, char *args)<br>
=C2=A0 =C2=A0loaded_image-&gt;load_options_size =3D len =3D<br>
=C2=A0 =C2=A0 =C2=A0(grub_strlen (args) + 1) * sizeof (grub_efi_char16_t);<=
br>
=C2=A0 =C2=A0loaded_image-&gt;load_options =3D<br>
-=C2=A0 =C2=A0 grub_efi_allocate_any_pages (GRUB_EFI_BYTES_TO_PAGES (loaded=
_image-&gt;load_options_size));<br>
+=C2=A0 =C2=A0 grub_efi_allocate_any_pages (GRUB_EFI_BYTES_TO_PAGES (len));=
<br>
=C2=A0 =C2=A0if (!loaded_image-&gt;load_options)<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
<br>
@@ -240,7 +240,8 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr, grub_=
size_t size, char *args)<br>
=C2=A0 =C2=A0/* When successful, not reached */<br>
=C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_OS, &quot;start_image() returned 0x%&=
quot; PRIxGRUB_EFI_UINTN_T, status);<br>
=C2=A0 =C2=A0grub_efi_free_pages ((grub_addr_t) loaded_image-&gt;load_optio=
ns,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 GRUB_EFI_BYTES_TO_PAGES (loaded_image-&gt;load_options_size));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 GRUB_EFI_BYTES_TO_PAGES (len));<br>
+=C2=A0 loaded_image-&gt;load_options =3D NULL;<br>
=C2=A0unload:<br>
=C2=A0 =C2=A0b-&gt;unload_image (image_handle);<br>
<br>
-- <br>
2.46.0<br>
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

--000000000000c741860621373f16--


--===============6270738062038431397==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6270738062038431397==--

