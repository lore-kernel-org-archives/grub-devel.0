Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 33768D5B149
	for <grub-devel@archiver.kernel.org>; Sat, 13 Dec 2025 10:02:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vUMSL-0001Cn-Ib; Sat, 13 Dec 2025 05:02:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vUMS7-0001BQ-Ul
 for grub-devel@gnu.org; Sat, 13 Dec 2025 05:02:15 -0500
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vUMS6-0006n1-1R
 for grub-devel@gnu.org; Sat, 13 Dec 2025 05:02:15 -0500
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-594285c6509so2335663e87.0
 for <grub-devel@gnu.org>; Sat, 13 Dec 2025 02:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1765620131; x=1766224931; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=I3loSuABEn0v3jjjvIn8Wu3s+2CQHp1HS1TJFeQDz1U=;
 b=ahdcnsy3x5Hnsw0tc2LeipvM53K7LOppeOF5hPy8+j0cbT0LYyCKap+0DBMMdUnKBv
 y43mzKU5HGJoi2f97uUTgTGZic+M/oNGH+qUZaIFowQkhBDZKMmHdYpPcnaTCFsM58XT
 AtYJfRMSZzjtgx/3OIUktmwkGggGLkbX/4F+Be/QOSzJNXy2w8CcDoK/UBbCvcte/+Xw
 njI8Y/OqroQrX2wx2HHyUj4LFEh8jWErr0cXGbP+nMmMVcWPfzQ0Lm1egJ7RDG21g397
 Q8HflXWDojXiGBYTep8zlK1eztWb8TqBm3HqR7oScgc1wraubTkgcxjNgh65E5I1kHL/
 r5BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765620131; x=1766224931;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=I3loSuABEn0v3jjjvIn8Wu3s+2CQHp1HS1TJFeQDz1U=;
 b=Pvg45AGssl25Mj7h4E9Gc0wBglrEP8T95PKOquRcrbwYqIo2/SAhJeT7L0s8XbEpPd
 0R+pI6pbKfx7H5vl57n8hYHqcqdrl1VNvSjjc5mDFQqHIx/kpTUzmNXTYABHGsTuEgzZ
 m8E936Ct8lnMBDwGxwm7ATX14szqdBWE1WlSn4LXzdS0Nnh/6ieXNQqd0lB4madnj/Cw
 9fZIelC9Dew3zKZ3PyNtCSGk/BX1P+0whGrlpXPJ6ow88DlL7rYe1NJkFWbp/4fJP3xY
 dfehsEra5SjmkLjrBzo+d/9gvli8DCfWpyC2rZMlxfpOX6+jHV2mHIQpQPFbxq4vFAVG
 UneA==
X-Gm-Message-State: AOJu0YwKsN2BlWCl+/9eXxThVHE3jgvGe5IEJTepo+COUbW1f2NErQkF
 Va7TYsQxADSBII/S3zOCoog2ugH+nPhqYNWb46VtR0je/n9Q5O7Rnoqbnkk8UzNW3TZSeBXXf1t
 uZaQ7pcvjdS5oCPUweZGvgamG84ZV4wiG7bKh
X-Gm-Gg: AY/fxX408r/8+DQeicznGUM3j4hSCCxu1vSig5FR1eqRnUcYFjAOvUHkeHNStMcGdRh
 0fDk0Fc2uhx2/9pKsGzj0MAWFhzk+QQJjMPwZXKUwugOXFD9lgc7Xm6CiL/tqnx3fjnNeSleUgv
 3iOkEfN+dk5Iu4/KElN2kyotcbXPILKjWreQbCY1hOqmX9WWOJfZOzfUs02rOGVnTnVzJM2OJKl
 B5XfM6Rl2Esijx/q7U9txKDesfiEhLrANbHyMMIuv8NL+EePJ/+uJA+s965rAe97u8ow3QD
X-Google-Smtp-Source: AGHT+IH2tMhUWO/+9nn7abAF1z8+mMQ8Mvu2s+cbLk/XR3HPvE02M64ute0/excjuIi9v+zP1RQ2qiz3ACuXdUi+JvI=
X-Received: by 2002:a05:6512:39ca:b0:598:eecb:c4f6 with SMTP id
 2adb3069b0e04-598faa793femr1446483e87.37.1765620130795; Sat, 13 Dec 2025
 02:02:10 -0800 (PST)
MIME-Version: 1.0
References: <20251213033352.190971-1-heinrich.schuchardt@canonical.com>
In-Reply-To: <20251213033352.190971-1-heinrich.schuchardt@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 13 Dec 2025 13:02:01 +0300
X-Gm-Features: AQt7F2qxt_Z1TnmynTX6Pv8LS9G-smFmWAqyfNc5YFVS_TOl1FMA6hU4D-D2D8s
Message-ID: <CAEaD8JMtW_JqS-CoHGABza1hAvUejAoKU4LCyH0fXW_4Ny8nwA@mail.gmail.com>
Subject: Re: [PATCH 1/1] commands/efi/lsefisystab: MEMORY_ATTRIBUTES_TABLE,
 TCG2_FINAL_EVENTS
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x134.google.com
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
Content-Type: multipart/mixed; boundary="===============0493544348670550249=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0493544348670550249==
Content-Type: multipart/alternative; boundary="000000000000b454890645d278db"

--000000000000b454890645d278db
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-By: Vladimir Serbinenko <phcoder@gmail.com>

Regards
Vladimir 'phcoder' Serbinenko

Le sam. 13 d=C3=A9c. 2025, 09:22, Heinrich Schuchardt via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> Let the lsefisystab command recognize the following table GUIDs:
>
> * EFI_MEMORY_ATTRIBUTES_TABLE_GUID
> * EFI_TCG2_FINAL_EVENTS_TABLE_GUID
>
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> ---
>  grub-core/commands/efi/lsefisystab.c |  2 ++
>  include/grub/efi/api.h               | 10 ++++++++++
>  2 files changed, 12 insertions(+)
>
> diff --git a/grub-core/commands/efi/lsefisystab.c
> b/grub-core/commands/efi/lsefisystab.c
> index ffb24fc3b..015d36fe0 100644
> --- a/grub-core/commands/efi/lsefisystab.c
> +++ b/grub-core/commands/efi/lsefisystab.c
> @@ -47,6 +47,7 @@ static const struct guid_mapping guid_mappings[] =3D
>      { GRUB_EFI_HOB_LIST_GUID, "HOB LIST"},
>      { GRUB_EFI_IMAGE_SECURITY_DATABASE_GUID, "IMAGE EXECUTION
> INFORMATION"},
>      { GRUB_EFI_LZMA_CUSTOM_DECOMPRESS_GUID, "LZMA CUSTOM DECOMPRESS"},
> +    { GRUB_EFI_MEMORY_ATTRIBUTES_TABLE_GUID, "MEMORY ATTRIBUTES TABLE"},
>      { GRUB_EFI_MEMORY_TYPE_INFORMATION_GUID, "MEMORY TYPE INFO"},
>      { GRUB_EFI_MPS_TABLE_GUID, "MPS"},
>      { GRUB_EFI_RT_PROPERTIES_TABLE_GUID, "RT PROPERTIES"},
> @@ -54,6 +55,7 @@ static const struct guid_mapping guid_mappings[] =3D
>      { GRUB_EFI_SMBIOS_TABLE_GUID, "SMBIOS"},
>      { GRUB_EFI_SMBIOS3_TABLE_GUID, "SMBIOS3"},
>      { GRUB_EFI_SYSTEM_RESOURCE_TABLE_GUID, "SYSTEM RESOURCE TABLE"},
> +    { GRUB_EFI_TCG2_FINAL_EVENTS_TABLE_GUID, "TCG2 FINAL EVENTS TABLE"},
>      { GRUB_EFI_TIANO_CUSTOM_DECOMPRESS_GUID, "TIANO CUSTOM DECOMPRESS"},
>      { GRUB_EFI_TSC_FREQUENCY_GUID, "TSC FREQUENCY"},
>    };
> diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> index 9ae908729..f7e9c46a5 100644
> --- a/include/grub/efi/api.h
> +++ b/include/grub/efi/api.h
> @@ -389,6 +389,16 @@
>      { 0xa1, 0x92, 0xbf, 0x1d, 0x57, 0xd0, 0xb1, 0x89 } \
>    }
>
> +#define GRUB_EFI_MEMORY_ATTRIBUTES_TABLE_GUID \
> +  { 0xdcfa911d, 0x26eb, 0x469f, \
> +    { 0xa2, 0x20, 0x38, 0xb7, 0xdc, 0x46, 0x12, 0x20 } \
> +  }
> +
> +#define GRUB_EFI_TCG2_FINAL_EVENTS_TABLE_GUID \
> +  { 0x1e2ed096, 0x30e2, 0x4254, \
> +    { 0xbd, 0x89, 0x86, 0x3b, 0xbe, 0xf8, 0x23, 0x25 } \
> +  }
> +
>  struct grub_efi_sal_system_table
>  {
>    grub_uint32_t signature;
> --
> 2.51.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b454890645d278db
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Reviewed-By: Vladimir Serbinenko &lt;<a href=3D"mail=
to:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</div><div><br></div><div da=
ta-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serb=
inenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_container">=
<div dir=3D"ltr" class=3D"gmail_attr">Le sam. 13 d=C3=A9c. 2025, 09:22, Hei=
nrich Schuchardt via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">g=
rub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">Let the lsefisystab command recognize the following table GUIDs:=
<br>
<br>
* EFI_MEMORY_ATTRIBUTES_TABLE_GUID<br>
* EFI_TCG2_FINAL_EVENTS_TABLE_GUID<br>
<br>
Signed-off-by: Heinrich Schuchardt &lt;<a href=3D"mailto:heinrich.schuchard=
t@canonical.com" target=3D"_blank" rel=3D"noreferrer">heinrich.schuchardt@c=
anonical.com</a>&gt;<br>
---<br>
=C2=A0grub-core/commands/efi/lsefisystab.c |=C2=A0 2 ++<br>
=C2=A0include/grub/efi/api.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0| 10 ++++++++++<br>
=C2=A02 files changed, 12 insertions(+)<br>
<br>
diff --git a/grub-core/commands/efi/lsefisystab.c b/grub-core/commands/efi/=
lsefisystab.c<br>
index ffb24fc3b..015d36fe0 100644<br>
--- a/grub-core/commands/efi/lsefisystab.c<br>
+++ b/grub-core/commands/efi/lsefisystab.c<br>
@@ -47,6 +47,7 @@ static const struct guid_mapping guid_mappings[] =3D<br>
=C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_HOB_LIST_GUID, &quot;HOB LIST&quot;},<br>
=C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_IMAGE_SECURITY_DATABASE_GUID, &quot;IMAGE EX=
ECUTION INFORMATION&quot;},<br>
=C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_LZMA_CUSTOM_DECOMPRESS_GUID, &quot;LZMA CUST=
OM DECOMPRESS&quot;},<br>
+=C2=A0 =C2=A0 { GRUB_EFI_MEMORY_ATTRIBUTES_TABLE_GUID, &quot;MEMORY ATTRIB=
UTES TABLE&quot;},<br>
=C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_MEMORY_TYPE_INFORMATION_GUID, &quot;MEMORY T=
YPE INFO&quot;},<br>
=C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_MPS_TABLE_GUID, &quot;MPS&quot;},<br>
=C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_RT_PROPERTIES_TABLE_GUID, &quot;RT PROPERTIE=
S&quot;},<br>
@@ -54,6 +55,7 @@ static const struct guid_mapping guid_mappings[] =3D<br>
=C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_SMBIOS_TABLE_GUID, &quot;SMBIOS&quot;},<br>
=C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_SMBIOS3_TABLE_GUID, &quot;SMBIOS3&quot;},<br=
>
=C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_SYSTEM_RESOURCE_TABLE_GUID, &quot;SYSTEM RES=
OURCE TABLE&quot;},<br>
+=C2=A0 =C2=A0 { GRUB_EFI_TCG2_FINAL_EVENTS_TABLE_GUID, &quot;TCG2 FINAL EV=
ENTS TABLE&quot;},<br>
=C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_TIANO_CUSTOM_DECOMPRESS_GUID, &quot;TIANO CU=
STOM DECOMPRESS&quot;},<br>
=C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_TSC_FREQUENCY_GUID, &quot;TSC FREQUENCY&quot=
;},<br>
=C2=A0 =C2=A0};<br>
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h<br>
index 9ae908729..f7e9c46a5 100644<br>
--- a/include/grub/efi/api.h<br>
+++ b/include/grub/efi/api.h<br>
@@ -389,6 +389,16 @@<br>
=C2=A0 =C2=A0 =C2=A0{ 0xa1, 0x92, 0xbf, 0x1d, 0x57, 0xd0, 0xb1, 0x89 } \<br=
>
=C2=A0 =C2=A0}<br>
<br>
+#define GRUB_EFI_MEMORY_ATTRIBUTES_TABLE_GUID \<br>
+=C2=A0 { 0xdcfa911d, 0x26eb, 0x469f, \<br>
+=C2=A0 =C2=A0 { 0xa2, 0x20, 0x38, 0xb7, 0xdc, 0x46, 0x12, 0x20 } \<br>
+=C2=A0 }<br>
+<br>
+#define GRUB_EFI_TCG2_FINAL_EVENTS_TABLE_GUID \<br>
+=C2=A0 { 0x1e2ed096, 0x30e2, 0x4254, \<br>
+=C2=A0 =C2=A0 { 0xbd, 0x89, 0x86, 0x3b, 0xbe, 0xf8, 0x23, 0x25 } \<br>
+=C2=A0 }<br>
+<br>
=C2=A0struct grub_efi_sal_system_table<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_uint32_t signature;<br>
-- <br>
2.51.0<br>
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

--000000000000b454890645d278db--


--===============0493544348670550249==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0493544348670550249==--

