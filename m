Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 288B4C3ABCB
	for <grub-devel@archiver.kernel.org>; Sun, 11 May 2025 21:43:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uEERk-00010Y-QV; Sun, 11 May 2025 17:42:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uEERk-00010O-0m
 for grub-devel@gnu.org; Sun, 11 May 2025 17:42:56 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uEERh-0003oX-JI
 for grub-devel@gnu.org; Sun, 11 May 2025 17:42:55 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-326cd354cf3so7558671fa.1
 for <grub-devel@gnu.org>; Sun, 11 May 2025 14:42:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746999770; x=1747604570; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=rtr1b3IR5r0/1Sg/9PTFjG76vEIhnM0yVZ+WcoVxCGM=;
 b=ICJXJOnXttY8Sr1RjgKp54k4t4wK14/HLHNohfl3BEuhl9HJdgCdWX35jW7yucTfls
 hfshArC2cYJ1YgoW0HMVLP81NLmd/dBbpniVUCMQH3Ue2xr7t8fmAjzXJe3gvOr/b7UM
 RX8TmZ0TK3Jo6dLI56dIhXxPIJlLtk9KkRTHI8Ci7bPHNXRnP1ShNlZMqJjF5kWunJ5S
 KUiuiF1HFZf+umyNnURz1wjPRVhWt/sXYyMOkUcHSZQxchItVY6NTMpwNA/N4SJQxEDc
 xiGPzumLkB9EBdQJkj0JGNXaS28SJusyL4HDDiTTbje2vvVRDJpYI9U0lytSr30dTcWQ
 gHgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746999770; x=1747604570;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=rtr1b3IR5r0/1Sg/9PTFjG76vEIhnM0yVZ+WcoVxCGM=;
 b=v8fdGBw/crF6psjk0d839BXNEG6n5Uj++tWe9/NoiSkxS0/3WL/juEPFnpLu+b+KbU
 t/HYaBcOZNBoL4StNUQettBYoFs+Qe2rLPKKTzWRZvZrAjxbCK+J4zxmdtPilg/YZv+J
 +yY/O8oHpaRw/LMoTGjwgZby9jdJyttaxGPaD7SDMPkch47hJggRewxx77qrFo0elkCf
 4sWAeNErN1b0mKpRgfGv7TZbLNhYMNcsYyT12rO/4uwulAphx3l7t5QRujz2iq+LqZ5A
 zcCW1jhg0MpxLUjfJi0p7WLm8ctRX+7/xFWz0gR4XI2zMKRIyjOyam5uC1miONbmORKM
 gmXQ==
X-Gm-Message-State: AOJu0YzucK/3LCG4/2TNcLZ3Hl9/+W5VkputDTloQXhIDrMz5iyNqDQ9
 IV21bIq4bd+CDWM7HgzlgOMjuuUEoilBp4VMs+3RTofYd3/Bf1g4UcFyLGVkBBMuNiJy2dZ2SaX
 31imdgCZIQwjiMOSZRXaAL6fhyflL3DLf
X-Gm-Gg: ASbGncvcXpxfNCxSL7Zecm2/UL1qZAkAv2xXZCfPPZNQXv74O7ghxjqIS8FvmjoJcRv
 Jt4nGK3fEP+HKlrK1HkExVFyiUKgat3R225V8quxjyWdzH6pog5mptvg2rBFcyzG8/DJ0glFmrw
 9wupR+Tup+XvNQA1lvbRPH2MtmQp+Ver5ayA==
X-Google-Smtp-Source: AGHT+IEpyYzgqCBBa8DrzWG8j7x4eyaVZUe36RuDbEhEBfUYg3Kk+I6CTssI+5DrOq+0JsyHxBbHTXj+kKmuykJWxBM=
X-Received: by 2002:a05:651c:211b:b0:30b:b7c3:ea4d with SMTP id
 38308e7fff4ca-326c457b321mr39751061fa.12.1746999770261; Sun, 11 May 2025
 14:42:50 -0700 (PDT)
MIME-Version: 1.0
References: <20250511143515.693-1-khaliidcaliy@gmail.com>
In-Reply-To: <20250511143515.693-1-khaliidcaliy@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 12 May 2025 00:42:39 +0300
X-Gm-Features: AX0GCFtwdV2yolMvwU4ezavhcesuVOB614P3SXBWOhJtihGAa5jBgpHhB7m8w1g
Message-ID: <CAEaD8JNqV2SuKJZBhBEBA4_k_4z4i_EVU3vkrU2Ws7266fNMPA@mail.gmail.com>
Subject: Re: [PATCH v4] commands/efi: add command to dump all uefi runtime
 variables
To: The development of GNU GRUB <grub-devel@gnu.org>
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
Content-Type: multipart/mixed; boundary="===============7473132589395866848=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7473132589395866848==
Content-Type: multipart/alternative; boundary="000000000000baae1d0634e314c2"

--000000000000baae1d0634e314c2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le dim. 11 mai 2025, 17:36, khaalid cali <khaliidcaliy@gmail.com> a =C3=A9c=
rit :

> From: khaalid <khaliidcaly@gmail.com>
>
> I followed the suggestion and implemented the option parsing using extcmd=
.
> However, I feel this command is not ideal to have any arguments. Similar
> commands like
> lsefi, lsefimmap, and lsefisystab don=E2=80=99t take arguments=E2=80=94th=
ey simply dump
> data.
> Since this command also just dumps variables and doesn=E2=80=99t do anyth=
ing more,
> adding options might introduce inconsistency.
>
> Returning grub_err_t for `dump_variable_data` isn't ideal neither for
> two reasons:
>  - First the only place the function fail is if
> `grub_efi_get_variable_with_attributes`
>    fail; this function returns EFI_STATUS mostly, so even if it fails and
> sets errno then
>    `grub_error` already overrided it so we get GRUB_ERR_IO always.
>  - Second `dump_variable_data` is expected to fail because not every
>    variable can neccessarily retrieved, some will fail due security
> restrictions. So it is better
>    if we skip failed variables and move on to the next one.
>
If you want to ignore error, you need to reset grub_errno to GRUB_ERR_NONE,
not call grub_error. Then you can keep it void

>
> +static void
> +dump_variable_data(const char *variable_name, grub_guid_t *variable_guid=
)
> +{
> +    grub_efi_status_t status;
> +    grub_efi_uint32_t attributes;
> +    grub_size_t data_size;
> +    void *data;
> +
> +    status =3D grub_efi_get_variable_with_attributes(variable_name,
> variable_guid,
> +                                                   &data_size, &data,
> &attributes);
> +    if (status !=3D GRUB_EFI_SUCCESS)
> +    {
> +        grub_error(GRUB_ERR_IO, "failed to retrieve variable data 0x%"
> PRIxGRUB_EFI_UINTN_T, status);
>
Already said.

+        return;
> +    }
> +
> +    grub_printf(_("Attributes:\n"));
>
Actually grub_puts_ is preferred when they're are no arguments. Sorry, I
forgot this.

> +                       variable_name =3D grub_realloc(variable_name,
> variable_name_size * sizeof(grub_efi_char16_t));
> +                       if (variable_name =3D=3D NULL)
>
Please have a look at how to handle errors with realloc. You need to keep a
copy of old pointer in case you have to free it. Some places in our
codebase have similar memory leaks but it's not a reason to introduce more.

> +                               return grub_errno;
> +               }
>
>

--000000000000baae1d0634e314c2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le dim. 11 mai 2025, 17:36, khaa=
lid cali &lt;<a href=3D"mailto:khaliidcaliy@gmail.com">khaliidcaliy@gmail.c=
om</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From=
: khaalid &lt;<a href=3D"mailto:khaliidcaly@gmail.com" target=3D"_blank" re=
l=3D"noreferrer">khaliidcaly@gmail.com</a>&gt;<br>
<br>
I followed the suggestion and implemented the option parsing using extcmd.<=
br>
However, I feel this command is not ideal to have any arguments. Similar co=
mmands like<br>
lsefi, lsefimmap, and lsefisystab don=E2=80=99t take arguments=E2=80=94they=
 simply dump data.<br>
Since this command also just dumps variables and doesn=E2=80=99t do anythin=
g more, adding options might introduce inconsistency.<br>
<br>
Returning grub_err_t for `dump_variable_data` isn&#39;t ideal neither for<b=
r>
two reasons:<br>
=C2=A0- First the only place the function fail is if `grub_efi_get_variable=
_with_attributes`<br>
=C2=A0 =C2=A0fail; this function returns EFI_STATUS mostly, so even if it f=
ails and sets errno then<br>
=C2=A0 =C2=A0`grub_error` already overrided it so we get GRUB_ERR_IO always=
.<br>
=C2=A0- Second `dump_variable_data` is expected to fail because not every<b=
r>
=C2=A0 =C2=A0variable can neccessarily retrieved, some will fail due securi=
ty restrictions. So it is better<br>
=C2=A0 =C2=A0if we skip failed variables and move on to the next one.<br></=
blockquote></div></div><div dir=3D"auto">If you want to ignore error, you n=
eed to reset grub_errno to GRUB_ERR_NONE, not call grub_error. Then you can=
 keep it void=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_=
quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex"><br>
+static void<br>
+dump_variable_data(const char *variable_name, grub_guid_t *variable_guid)<=
br>
+{<br>
+=C2=A0 =C2=A0 grub_efi_status_t status;<br>
+=C2=A0 =C2=A0 grub_efi_uint32_t attributes;<br>
+=C2=A0 =C2=A0 grub_size_t data_size;<br>
+=C2=A0 =C2=A0 void *data;<br>
+<br>
+=C2=A0 =C2=A0 status =3D grub_efi_get_variable_with_attributes(variable_na=
me, variable_guid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;data_size, &amp;data, &amp;attribute=
s);<br>
+=C2=A0 =C2=A0 if (status !=3D GRUB_EFI_SUCCESS)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error(GRUB_ERR_IO, &quot;failed to retrie=
ve variable data 0x%&quot; PRIxGRUB_EFI_UINTN_T, status);<br></blockquote><=
/div></div><div dir=3D"auto">Already said.=C2=A0</div><div dir=3D"auto"><br=
></div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 grub_printf(_(&quot;Attributes:\n&quot;));<br></blockquote><=
/div></div><div dir=3D"auto">Actually grub_puts_ is preferred when they&#39=
;re are no arguments. Sorry, I forgot this.</div><div dir=3D"auto"><div cla=
ss=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0variable_name =3D grub_realloc(variable_name, variable_name_size =
* sizeof(grub_efi_char16_t));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0if (variable_name =3D=3D NULL)<br></blockquote></div></div><div d=
ir=3D"auto">Please have a look at how to handle errors with realloc. You ne=
ed to keep a copy of old pointer in case you have to free it. Some places i=
n our codebase have similar memory leaks but it&#39;s not a reason to intro=
duce more.</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_con=
tainer"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br><br>
</blockquote></div></div></div>

--000000000000baae1d0634e314c2--


--===============7473132589395866848==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7473132589395866848==--

