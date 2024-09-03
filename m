Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97AB9CD343A
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 14:39:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slUFb-00011o-Ei; Tue, 03 Sep 2024 10:11:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slUFa-00011f-Nf
 for grub-devel@gnu.org; Tue, 03 Sep 2024 10:11:18 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slUFY-0000M4-C8
 for grub-devel@gnu.org; Tue, 03 Sep 2024 10:11:18 -0400
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-a86859e2fc0so602465766b.3
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 07:11:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725372673; x=1725977473; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=I0KzwjAl3+3IHgwZGgI2uWixxe+OQrrLMY3EUNf27F8=;
 b=kidA6iJbt7DPSdHWD1H1mO22qVC8KluNfhkyr/M/KePGMPYegCV4m9b7MoGmRGeWXt
 1alYQW8zGx23g6xd6v4iN5HQJDfyqNDWIRNKKDeq7NY2Tf0oDLeVJfdmtSL7KoZ6Qw/Q
 3BZ69QU27hK6e6ZDkQPyyaLS2jzvQqyI3qvMEm0YHkz0M7mu2gEUHiezmJ+Lr8wXN7zw
 0BLYHf0itrqRONBaozyDj4EU0wz6QDjYVqc4RShn+6oevyEo8xkxPWHBkdl0niTdKYd8
 CqIdB6dciYLhkAj8AkkW7PctyqusqBpqm0SNn8QBTMKZlEBM+Gf2gL3gxRl0nUiaHHUy
 Jnfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725372673; x=1725977473;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=I0KzwjAl3+3IHgwZGgI2uWixxe+OQrrLMY3EUNf27F8=;
 b=UBpdmE/sJvHIdX3SjfZk4MfditDonfdRO01mHMvjVtegPOkPAo2mGpuAK9YFeNHBqk
 FUIGRja6+Ydbxi7FdQiivwNHaaHoLUKKBQaUzQvAnESF3caJ/tUqlUpdjbgZ0dGKNvjU
 p8Ej0tk/EZJvYfCl51gFGUGZ+HV2MnJMo+h6F89DrcqtGdjamGkRUTahDzfWevCDCk6D
 aZxffKEsR2+uJ8ftkSVMiQ61RVk1xLJBw3BcR0cagSjJyO6zcInaHZVC4fPM6H7cthtZ
 I/O0iaZg3VfSX9++yOlGcYHQZqZI/sHWfhC6TXtaoPlJEHrommt22BT1T5XApBPmPke2
 tHYg==
X-Gm-Message-State: AOJu0YwvhRUlR53tMY9MAVEq9b9+6MmL343uOlO8T1l185kVoaRL2FbA
 0MEF4GGLJct8Nk1Gcj6tfDoAXpCcDKAcb3Nr20nst+2FZgg/iBiF1WgsBUDyaVy0ZOqFb3x2L3F
 kpdRA0jHNAH72JGYuIMGvoUWkuAg+Y9ED
X-Google-Smtp-Source: AGHT+IGB74qJyHxWb5GL0tktNynt0NwnedU+DRPB+VCg2RIPphrrzpGK1ocTjGgxCMjov2sWz7xxfTDpwlbHWoLOYBg=
X-Received: by 2002:a2e:a551:0:b0:2f3:ef3f:2289 with SMTP id
 38308e7fff4ca-2f64d53e841mr8261921fa.35.1725371077183; Tue, 03 Sep 2024
 06:44:37 -0700 (PDT)
MIME-Version: 1.0
References: <20240903080033.2047077-1-frediano.ziglio@cloud.com>
 <20240903080033.2047077-4-frediano.ziglio@cloud.com>
In-Reply-To: <20240903080033.2047077-4-frediano.ziglio@cloud.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 3 Sep 2024 16:44:26 +0300
Message-ID: <CAEaD8JM9LG5FfqniHg2LL2JC87-MCYQpX96NsNbkCbe7xWchWg@mail.gmail.com>
Subject: Re: [PATCH] relocator: Use .quad instead of .long
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62a.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, MIME_BOUND_DIGITS_15=0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============9130625189694007430=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============9130625189694007430==
Content-Type: multipart/alternative; boundary="0000000000002951960621374209"

--0000000000002951960621374209
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: phcoder@gmail.com

Le mar. 3 sept. 2024, 11:02, Frediano Ziglio via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> Used also in other assembly files.
> They are single 64-bit values.
>
> Signed-off-by: Frediano Ziglio <frediano.ziglio@cloud.com>
> ---
>  grub-core/lib/x86_64/relocator_asm.S | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/grub-core/lib/x86_64/relocator_asm.S
> b/grub-core/lib/x86_64/relocator_asm.S
> index fd9b2b44e..12728d8e1 100644
> --- a/grub-core/lib/x86_64/relocator_asm.S
> +++ b/grub-core/lib/x86_64/relocator_asm.S
> @@ -26,21 +26,21 @@ VARIABLE(grub_relocator_backward_start)
>         .byte   0x48
>         .byte   0xb8
>  VARIABLE(grub_relocator_backward_dest)
> -       .long   0, 0
> +       .quad   0
>         movq    %rax, %rdi
>
>         /* mov imm64, %rax */
>         .byte   0x48
>         .byte   0xb8
>  VARIABLE(grub_relocator_backward_src)
> -       .long   0, 0
> +       .quad   0
>         movq    %rax, %rsi
>
>         /* mov imm64, %rcx */
>         .byte   0x48
>         .byte   0xb9
>  VARIABLE(grub_relocator_backward_chunk_size)
> -       .long   0, 0
> +       .quad   0
>
>         add     %rcx, %rsi
>         add     %rcx, %rdi
> @@ -62,21 +62,21 @@ VARIABLE(grub_relocator_forward_start)
>         .byte   0x48
>         .byte   0xb8
>  VARIABLE(grub_relocator_forward_dest)
> -       .long   0, 0
> +       .quad   0
>         movq    %rax, %rdi
>
>         /* mov imm64, %rax */
>         .byte   0x48
>         .byte   0xb8
>  VARIABLE(grub_relocator_forward_src)
> -       .long   0, 0
> +       .quad   0
>         movq    %rax, %rsi
>
>         /* mov imm64, %rcx */
>         .byte   0x48
>         .byte   0xb9
>  VARIABLE(grub_relocator_forward_chunk_size)
> -       .long   0, 0
> +       .quad   0
>
>         /* Forward copy.  */
>         cld
> --
> 2.46.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000002951960621374209
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-by: <a href=3D"mailto:phcoder@gmail.com">phcoder=
@gmail.com</a></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">Le mar. 3 sept. 2024, 11:02, Frediano Ziglio via Grub-devel=
 &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Used also in other a=
ssembly files.<br>
They are single 64-bit values.<br>
<br>
Signed-off-by: Frediano Ziglio &lt;<a href=3D"mailto:frediano.ziglio@cloud.=
com" target=3D"_blank" rel=3D"noreferrer">frediano.ziglio@cloud.com</a>&gt;=
<br>
---<br>
=C2=A0grub-core/lib/x86_64/relocator_asm.S | 12 ++++++------<br>
=C2=A01 file changed, 6 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/grub-core/lib/x86_64/relocator_asm.S b/grub-core/lib/x86_64/re=
locator_asm.S<br>
index fd9b2b44e..12728d8e1 100644<br>
--- a/grub-core/lib/x86_64/relocator_asm.S<br>
+++ b/grub-core/lib/x86_64/relocator_asm.S<br>
@@ -26,21 +26,21 @@ VARIABLE(grub_relocator_backward_start)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00x48<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00xb8<br>
=C2=A0VARIABLE(grub_relocator_backward_dest)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.long=C2=A0 =C2=A00, 0<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.quad=C2=A0 =C2=A00<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 movq=C2=A0 =C2=A0 %rax, %rdi<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* mov imm64, %rax */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00x48<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00xb8<br>
=C2=A0VARIABLE(grub_relocator_backward_src)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.long=C2=A0 =C2=A00, 0<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.quad=C2=A0 =C2=A00<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 movq=C2=A0 =C2=A0 %rax, %rsi<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* mov imm64, %rcx */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00x48<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00xb9<br>
=C2=A0VARIABLE(grub_relocator_backward_chunk_size)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.long=C2=A0 =C2=A00, 0<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.quad=C2=A0 =C2=A00<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 add=C2=A0 =C2=A0 =C2=A0%rcx, %rsi<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 add=C2=A0 =C2=A0 =C2=A0%rcx, %rdi<br>
@@ -62,21 +62,21 @@ VARIABLE(grub_relocator_forward_start)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00x48<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00xb8<br>
=C2=A0VARIABLE(grub_relocator_forward_dest)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.long=C2=A0 =C2=A00, 0<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.quad=C2=A0 =C2=A00<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 movq=C2=A0 =C2=A0 %rax, %rdi<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* mov imm64, %rax */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00x48<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00xb8<br>
=C2=A0VARIABLE(grub_relocator_forward_src)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.long=C2=A0 =C2=A00, 0<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.quad=C2=A0 =C2=A00<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 movq=C2=A0 =C2=A0 %rax, %rsi<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* mov imm64, %rcx */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00x48<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .byte=C2=A0 =C2=A00xb9<br>
=C2=A0VARIABLE(grub_relocator_forward_chunk_size)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.long=C2=A0 =C2=A00, 0<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.quad=C2=A0 =C2=A00<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Forward copy.=C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 cld<br>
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

--0000000000002951960621374209--


--===============9130625189694007430==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============9130625189694007430==--

