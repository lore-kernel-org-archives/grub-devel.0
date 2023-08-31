Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E0243C83F2F
	for <grub-devel@archiver.kernel.org>; Thu, 31 Aug 2023 18:37:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbmXS-00007n-2p; Thu, 31 Aug 2023 14:37:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qbmXM-0008KQ-UR
 for grub-devel@gnu.org; Thu, 31 Aug 2023 14:37:02 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qbmXK-0001ag-CJ
 for grub-devel@gnu.org; Thu, 31 Aug 2023 14:37:00 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-401b393df02so12266805e9.1
 for <grub-devel@gnu.org>; Thu, 31 Aug 2023 11:36:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1693507015; x=1694111815; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=lemg8v5Iz9IK8nvp9D6QBS4bWrtlESerd3xyNG9qgwY=;
 b=j4S7KQdE7+AzamS4Ipfs8rzCVzPH8jVxm0z7AaISQgg7G6TCz89kc/IDSo/5D0M52H
 SONWFX57O7JZaFiRP+MtOuxUM9Cu2FpVuqLXv61WNkhmxvjEbJRwjhdnP8qf3ccOhdhv
 XrLNNmqblyLzUO/QaH5AzSJ+t828knFfptZB0574tYyL6FFBJw50C0gXGSXLqqL7rdCD
 E5MUurpE3yu2+sFU1BamzL8kTE5rjSMQICPEApSfyfC1F18qO0Hw2KIjOicJSiy+avlf
 Jd9/voU32Ep8+YzEn+QdIttYGzfKRn1ywuBjgGFihS0Bn8MdUSS9Kt+NsWEdzhrumQRz
 wowQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1693507015; x=1694111815;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=lemg8v5Iz9IK8nvp9D6QBS4bWrtlESerd3xyNG9qgwY=;
 b=lqsodhWN5GKiI4Are5kUHtCXbzwmtl/IOHvzJUI1BGmytuQ9J6665rmsewkdINKL3W
 Uf5JYWqAYl0duBOgZtu4UPYfNvGnAHUFNDkeHrJVTbh+sNABp/5K2m9F8GQ9tnr0OEYL
 7sbK7coglgiuUEp9jNPsb5IG8kmI5lVfn9yuR6x0B+Xcy65Nzd+7Q2nX08xc3N2+wFWd
 64piQJKouINTKvmquCS/EgfZCvXHhnQ7AA3/72jip5NFPkU/R9As274YHT0+sZUfNZaI
 WHBr9FQqZeqmQFKWCxqSTdi9nYpk3tHTuJRFnwl19pBsBBNlHxrpGkoN0RaZrrv/bLTk
 q9Ig==
X-Gm-Message-State: AOJu0Yx8y89LUUq/I/ZpQhhvLvMeb++jrScjUmWZWFgJj/LXqnVaDY1X
 4Z+KH+p1F1d3iS/N7jVmwzuLbMEjjI+anxMv8Y6SQ7xrXB4=
X-Google-Smtp-Source: AGHT+IFblQbRufqHgxV3agxTLRvIuYpIDZnCFOdDblJLULbE5iVStjU3AUogRn+hxPc9CpCUb9VyAYHbT6/W7gkje68=
X-Received: by 2002:a7b:ce92:0:b0:402:d72:bee5 with SMTP id
 q18-20020a7bce92000000b004020d72bee5mr153908wmj.21.1693507014405; Thu, 31 Aug
 2023 11:36:54 -0700 (PDT)
MIME-Version: 1.0
References: <20230814213840.1943084-1-development@efficientek.com>
In-Reply-To: <20230814213840.1943084-1-development@efficientek.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 31 Aug 2023 20:36:43 +0200
Message-ID: <CAEaD8JMAGe1U1DnNcBOnnDR+3FJ=xBd9=MSuoETw1sUnjxC8ew@mail.gmail.com>
Subject: Re: [PATCH] efi: Change grub_efi_boolean_t from char to enum
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x331.google.com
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
Content-Type: multipart/mixed; boundary="===============6350832891532338983=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6350832891532338983==
Content-Type: multipart/alternative; boundary="00000000000004b35e06043c54bf"

--00000000000004b35e06043c54bf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I see little value in using enum here and too much compiler variance about
how it's handled. Compiler is pretty much allowed to choose any type for
enum. If we go this route at all we should at very least do a compile time
assert. Ideally I would keep it as-is. C unlike C++ does nothing to enforce
enum. Feel free to put GRUB_EFI_TRUE and FALSE into unnamed enum

Le lun. 14 ao=C3=BBt 2023, 23:39, Glenn Washburn <development@efficientek.c=
om> a
=C3=A9crit :

> This allows using GRUB_EFI_TRUE and GRUB_EFI_FALSE with proper type and
> value checking. The UEFI 2.10 specification, in section 2.3.1, table 2.3,
> says the size of the boolean is 1 byte and may only contain the values 0 =
or
> 1. In order to have the enum be 1-byte in size instead of the default
> int-sized, add the packed attribute to the enum.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  include/grub/efi/api.h | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> index 5934db1c992b..be7c128dfb42 100644
> --- a/include/grub/efi/api.h
> +++ b/include/grub/efi/api.h
> @@ -552,7 +552,13 @@ enum grub_efi_reset_type
>  typedef enum grub_efi_reset_type grub_efi_reset_type_t;
>
>  /* Types.  */
> -typedef char grub_efi_boolean_t;
> +enum GRUB_PACKED grub_efi_boolean
> +  {
> +    GRUB_EFI_FALSE,
> +    GRUB_EFI_TRUE
> +  };
> +typedef enum grub_efi_boolean grub_efi_boolean_t;
> +
>  #if GRUB_CPU_SIZEOF_VOID_P =3D=3D 8
>  typedef grub_int64_t grub_efi_intn_t;
>  typedef grub_uint64_t grub_efi_uintn_t;
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000004b35e06043c54bf
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>I see little value in using enum here and too much c=
ompiler variance about how it&#39;s handled. Compiler is pretty much allowe=
d to choose any type for enum. If we go this route at all we should at very=
 least do a compile time assert. Ideally I would keep it as-is. C unlike C+=
+ does nothing to enforce enum. Feel free to put GRUB_EFI_TRUE and FALSE in=
to unnamed enum<br><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D=
"gmail_attr">Le lun. 14 ao=C3=BBt 2023, 23:39, Glenn Washburn &lt;<a href=
=3D"mailto:development@efficientek.com">development@efficientek.com</a>&gt;=
 a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This allows us=
ing GRUB_EFI_TRUE and GRUB_EFI_FALSE with proper type and<br>
value checking. The UEFI 2.10 specification, in section 2.3.1, table 2.3,<b=
r>
says the size of the boolean is 1 byte and may only contain the values 0 or=
<br>
1. In order to have the enum be 1-byte in size instead of the default<br>
int-sized, add the packed attribute to the enum.<br>
<br>
Signed-off-by: Glenn Washburn &lt;<a href=3D"mailto:development@efficientek=
.com" target=3D"_blank" rel=3D"noreferrer">development@efficientek.com</a>&=
gt;<br>
---<br>
=C2=A0include/grub/efi/api.h | 8 +++++++-<br>
=C2=A01 file changed, 7 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h<br>
index 5934db1c992b..be7c128dfb42 100644<br>
--- a/include/grub/efi/api.h<br>
+++ b/include/grub/efi/api.h<br>
@@ -552,7 +552,13 @@ enum grub_efi_reset_type<br>
=C2=A0typedef enum grub_efi_reset_type grub_efi_reset_type_t;<br>
<br>
=C2=A0/* Types.=C2=A0 */<br>
-typedef char grub_efi_boolean_t;<br>
+enum GRUB_PACKED grub_efi_boolean<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 GRUB_EFI_FALSE,<br>
+=C2=A0 =C2=A0 GRUB_EFI_TRUE<br>
+=C2=A0 };<br>
+typedef enum grub_efi_boolean grub_efi_boolean_t;<br>
+<br>
=C2=A0#if GRUB_CPU_SIZEOF_VOID_P =3D=3D 8<br>
=C2=A0typedef grub_int64_t grub_efi_intn_t;<br>
=C2=A0typedef grub_uint64_t grub_efi_uintn_t;<br>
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
</blockquote></div></div></div>

--00000000000004b35e06043c54bf--


--===============6350832891532338983==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6350832891532338983==--

