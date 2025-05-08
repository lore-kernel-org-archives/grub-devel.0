Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C535AC3ABC0
	for <grub-devel@archiver.kernel.org>; Thu,  8 May 2025 16:59:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uD4aj-0003DT-C9; Thu, 08 May 2025 12:59:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uD4ag-00037K-Ug
 for grub-devel@gnu.org; Thu, 08 May 2025 12:59:22 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uD4ae-0003mB-EL
 for grub-devel@gnu.org; Thu, 08 May 2025 12:59:22 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-30effbfaf4aso12816301fa.3
 for <grub-devel@gnu.org>; Thu, 08 May 2025 09:59:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746723557; x=1747328357; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=PwOjlcp1NA9iPKYev6v1eSMQrS8TEKBAcNgYu+FCXBU=;
 b=cdigC5/X/aF66Wjv4lzD24rra+DIqyevna05HFXf1DlYANQn8ogC5Fqew+lTU9czxf
 wQtVgGqwoqqAt/MZ7lvrJ7JbzpT39gFmn69/rKY6Njx6IpA7B8kZ+bBnxlWtrya8Beha
 /e2IFhgJNZ5icFmPnzPQ1HZdkCWPt7qwA+qDQHaLRvjtj7uQ15I8OdMTHLjAz7GUvyMY
 t4bJDMYGSMLVVqjb0t12CVvKSDNjqDONjEpR+6W5/tqCpuA0CMMJB02Hr4vQhm1Sp8Ng
 ml/31Her0YlxZB3VxRSqbg0xtdBXFmx9Tj0kT6+RF6vdVlUmRNY2fjGsqAHFwaO1fgTu
 1yWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746723557; x=1747328357;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=PwOjlcp1NA9iPKYev6v1eSMQrS8TEKBAcNgYu+FCXBU=;
 b=Bkmqdks0s8+yfgQ3meaEP+4v51Hm13AS74j3sG0YLwwPfFsTjq8PwtDI9RwcdmKHFZ
 Wzv6Iys+PkzO0IO0g+RPCjz3pbGNZ1LLLMtFnwNXXc2CyccEalc67/mekH4IRBSofpTb
 e7MoLfKAUeO54etJqnjJF9VvgkLmTSbgexJ9yaYKMEvEk14WcIGkNPnkE4319fJ1pTWs
 ZH2BN5b+T3cntRCZuVoLMwAaDnpbORvRqlNa2be/IXiyqudOYCPmKWL8QnbNQ4Fh0DuG
 EEPNnv/ICXExrONf2CDvLRA6MnkYPF36mnt63vqPhDvwO2mmBdFl669DGKzoiPEMjJhn
 /WIQ==
X-Gm-Message-State: AOJu0YyEdzWRpl4wY/soBy2nNOjEC7n2KRMGK53omQry4MFae/OkIYV/
 9ODv8iiRDhLrxXWHrDLfA22W7E7LKPtiseEIi/mz5mrN0Fkh9aYksoMSjxUzJ0T7P++H6u7cU/s
 wQno9NqOaNLoNb32KbBofdbTmqnZdJJSuuN8=
X-Gm-Gg: ASbGnct09qWFCb8TiKW2tdH2ixVAKArEKTE9YHLtMIVVlS9dm5/SJCde6WfwboNkDJh
 c3Yn89nGytUbtXruHkx9hFzcLc3InGRSgG5QGmzHK7PkiXnptzLRfWE5Mc5xyaghAKXx9eMawrh
 axx+5CgWESg5EB4LmXp1ib
X-Google-Smtp-Source: AGHT+IGtkYutgVs2AoyZ1nge8vHFMNWOUFWC5rnpCzSkbwqFpqWlCGt9C7l878ib9lY/Zy82mfCogrMZ7cpYm4JyWi8=
X-Received: by 2002:a05:651c:154b:b0:326:ba31:bc1b with SMTP id
 38308e7fff4ca-326c45b6973mr958821fa.19.1746723556539; Thu, 08 May 2025
 09:59:16 -0700 (PDT)
MIME-Version: 1.0
References: <CADnyKV8JSoFbZwF-jdCrdJrQPPz6qwo9q9jt2YHt3MCS6KGMgg@mail.gmail.com>
In-Reply-To: <CADnyKV8JSoFbZwF-jdCrdJrQPPz6qwo9q9jt2YHt3MCS6KGMgg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 8 May 2025 19:59:06 +0300
X-Gm-Features: ATxdqUHNXyfhTuLrIL8kb323siCeDPZM--e0ZbKOdkFLqHCSdZqFxAjNnFxMa7Y
Message-ID: <CAEaD8JO+rhVXhW+LSEePv2_y-bV2Aoj8oKPGMEvwFWNUA2whpA@mail.gmail.com>
Subject: Re: [PATCH v2 0/1] loader/efi/chainloader: Enhance error message of
 chainloader
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22a;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22a.google.com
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
Content-Type: multipart/mixed; boundary="===============7044496428401717726=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7044496428401717726==
Content-Type: multipart/alternative; boundary="0000000000001bc3f50634a2c523"

--0000000000001bc3f50634a2c523
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I believe haphazard ad-hoc approach is not a way to go. I see 2 valid
approaches:
* Have a central EFI to grub error converter that would print error code
and message
* Just print EFI error code in hex and tell that only experts are
interested in those details

Regards
Vladimir 'phcoder' Serbinenko

Le mer. 7 mai 2025, 19:22, khaliid caliy <khaliidcaliy@gmail.com> a =C3=A9c=
rit :

> This patch addresses some undescriptive error messages that grub
> chainloader command returns when issue encountered, specifically
> during the loading of the uefi image or starting the image.
>
> As per uefi UEFI specification (2.11) boot service functions
> `StartImage()` and `LoadImage` return error codes that describe the
> issue happened, which the command didn't check and suppressed it. The
> current implementation of the command prints some generic error
> messages like "unknown error", "cannot load image". Which doesn't tell
> much of the nature of the issue and what happened.
>
> So my patch addresses the command error message and prints the error
> based on the return value of the functions or else prints the status
> code returned by the functions.
>
> diff --git a/grub-core/loader/efi/chainloader.c
> b/grub-core/loader/efi/chainloader.c
> index 869307bf3..c0ef37489 100644
> --- a/grub-core/loader/efi/chainloader.c
> +++ b/grub-core/loader/efi/chainloader.c
> @@ -91,7 +91,7 @@ grub_chainloader_boot (void *context)
>            }
>        }
>       else
> -       grub_error (GRUB_ERR_BAD_OS, "unknown error");
> +       grub_error (GRUB_ERR_BAD_OS, "cannot start image 0x%"
> PRIxGRUB_EFI_UINTN_T, status);
>     }
>
>   if (exit_data)
> @@ -346,8 +346,12 @@ grub_cmd_chainloader (grub_command_t cmd
> __attribute__ ((unused)),
>     {
>       if (status =3D=3D GRUB_EFI_OUT_OF_RESOURCES)
>        grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of resources");
> +      else if (status =3D=3D GRUB_EFI_UNSUPPORTED)
> +       grub_error(GRUB_ERR_BAD_OS, "image is not supported");
> +      else if (status =3D=3D GRUB_EFI_INVALID_PARAMETER)
> +       grub_error(GRUB_ERR_BAD_ARGUMENT, "invalid argument");
>       else
> -       grub_error (GRUB_ERR_BAD_OS, "cannot load image");
> +       grub_error (GRUB_ERR_BAD_OS, "cannot load image 0x%"
> PRIxGRUB_EFI_UINTN_T, status);
>
>       goto fail;
>     }
>
> Checking error messages is important and may save time for users or
> professionals. So please let me know for any improvement, adjustment
> or any other feedback.
>
> Thanks best regards khaalid
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000001bc3f50634a2c523
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>I believe haphazard ad-hoc approach is not a way to =
go. I see 2 valid approaches:</div><div dir=3D"auto">* Have a central EFI t=
o grub error converter that would print error code and message</div><div di=
r=3D"auto">* Just print EFI error code in hex and tell that only experts ar=
e interested in those details=C2=A0</div><div><br></div><div data-smartmail=
=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></=
div></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"=
ltr" class=3D"gmail_attr">Le mer. 7 mai 2025, 19:22, khaliid caliy &lt;<a h=
ref=3D"mailto:khaliidcaliy@gmail.com">khaliidcaliy@gmail.com</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This patch addresses=
 some undescriptive error messages that grub<br>
chainloader command returns when issue encountered, specifically<br>
during the loading of the uefi image or starting the image.<br>
<br>
As per uefi UEFI specification (2.11) boot service functions<br>
`StartImage()` and `LoadImage` return error codes that describe the<br>
issue happened, which the command didn&#39;t check and suppressed it. The<b=
r>
current implementation of the command prints some generic error<br>
messages like &quot;unknown error&quot;, &quot;cannot load image&quot;. Whi=
ch doesn&#39;t tell<br>
much of the nature of the issue and what happened.<br>
<br>
So my patch addresses the command error message and prints the error<br>
based on the return value of the functions or else prints the status<br>
code returned by the functions.<br>
<br>
diff --git a/grub-core/loader/efi/chainloader.c<br>
b/grub-core/loader/efi/chainloader.c<br>
index 869307bf3..c0ef37489 100644<br>
--- a/grub-core/loader/efi/chainloader.c<br>
+++ b/grub-core/loader/efi/chainloader.c<br>
@@ -91,7 +91,7 @@ grub_chainloader_boot (void *context)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 else<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_OS, &quot;unknown erro=
r&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_OS, &quot;cannot start=
 image 0x%&quot;<br>
PRIxGRUB_EFI_UINTN_T, status);<br>
=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 if (exit_data)<br>
@@ -346,8 +346,12 @@ grub_cmd_chainloader (grub_command_t cmd<br>
__attribute__ ((unused)),<br>
=C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 if (status =3D=3D GRUB_EFI_OUT_OF_RESOURCES)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_OUT_OF_MEMORY, &quot;out of=
 resources&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 else if (status =3D=3D GRUB_EFI_UNSUPPORTED)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error(GRUB_ERR_BAD_OS, &quot;image is not =
supported&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 else if (status =3D=3D GRUB_EFI_INVALID_PARAMETER)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error(GRUB_ERR_BAD_ARGUMENT, &quot;invalid=
 argument&quot;);<br>
=C2=A0 =C2=A0 =C2=A0 else<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_OS, &quot;cannot load =
image&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_OS, &quot;cannot load =
image 0x%&quot;<br>
PRIxGRUB_EFI_UINTN_T, status);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
=C2=A0 =C2=A0 }<br>
<br>
Checking error messages is important and may save time for users or<br>
professionals. So please let me know for any improvement, adjustment<br>
or any other feedback.<br>
<br>
Thanks best regards khaalid<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000001bc3f50634a2c523--


--===============7044496428401717726==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7044496428401717726==--

