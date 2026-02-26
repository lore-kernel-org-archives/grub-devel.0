Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42D50FC590B
	for <grub-devel@archiver.kernel.org>; Thu, 26 Feb 2026 08:16:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvWX5-0006u2-7W; Thu, 26 Feb 2026 03:15:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <miklelappo@gmail.com>)
 id 1vvWX2-0006to-Lz
 for grub-devel@gnu.org; Thu, 26 Feb 2026 03:15:36 -0500
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <miklelappo@gmail.com>)
 id 1vvWX0-0000Ml-OK
 for grub-devel@gnu.org; Thu, 26 Feb 2026 03:15:36 -0500
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-1271257ae53so636050c88.1
 for <grub-devel@gnu.org>; Thu, 26 Feb 2026 00:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1772093732; cv=none;
 d=google.com; s=arc-20240605;
 b=EH934fh6isTGhjhufV9BWXMOysIfZHGZbHNMlwspgggEAppnXfczylkwH8Z8XvDLP7
 zBr9/3cy+c5DytzWH7gA9v9jzpJwGLkiEuJCTs5pBegSjANe7gDhPwfw7PZsZGugRDNC
 EcPggRD9UKp/DkISqb4nbpZz6l/aERRihlh97ksewvOltwVvIIpwgC1MVzHMs2MfpKI3
 utb1BRsVo57mHOsYSIWUB20xHcfVSGJW3U2keX/7vTiQmdB4uPa3T4R7R33kvY/i/xDs
 UMMnm4cTjDUZ0kzUZbAIUkI00VqPoUJB4TAg/Erb8DZz5l1iNvd3HJpoRqinfeFlrxCR
 OjIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :dkim-signature;
 bh=Eq3vIf4fVsJf93z1B71SESI42Qy8zimZH10Ngvid9r0=;
 fh=kd9rz5g+RQWceCOowHgl/Bu/3RJytZijhlvA2qE8Hyg=;
 b=YWxZCxds6usLFtZXy6Yp8b4lOtDq5E9zsyRdNi0q18/gzYfBo/nsf0yPjs2pZhlyIt
 6Au62cCEz5I9BpaobO+iikpNNWhf6MknDN98obew1RCsZNe5yxBrjS8wPGzzwzmc7esU
 jYBJ0mEZqXFu1EQVSEq9b7ZlsK6h+8c8sYMzhnFAT4ktqE/o9DD3s7H73Ma9Rkamcs6A
 SB/0dJrWPIXAiCCPkvHRPXv+PFvy9I3FPHsCCUH/nD1Mv0SAlRAX1iE9Nl7EaGSq7wZH
 2exoxtRHOyqYXzL1I8o9bBRK6nqYQONYzFIJj0XA27ztwZSY3dLT5+AkOK4tGHp56ceH
 IG6w==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772093732; x=1772698532; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Eq3vIf4fVsJf93z1B71SESI42Qy8zimZH10Ngvid9r0=;
 b=LCE2qJQRbnLaQRdC+9uYQoTCnhSPhWjnhTDRfhDnsMQIPzP4f/RePm+zNdyh0JQgjc
 wDi3sWtvuh3H6CTc42I/W3Oe2YJAlrovCpiHV2JjpFVUp3b2N+3ZdR6mRhx/Agj+o5Ro
 e/Lg2zCGAskVDb2B53o64ixkJNHGEl2A48xolJO46cFUfXMHsOw7P7Knezc24VmQ/UEP
 qHTnLCdgqtBfQ1H/ogIbFsq7YhGuAlBQ2Sg2Bvbke9vl0bsoo7fCs6v4kuixiRSFibmd
 T/Iwx7QAZZITfxxDr0L5juAfyWlIIW7SAwZw1nsBFnAzC4QqeQcOtWeaq0eXs9+0dVis
 +zyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772093732; x=1772698532;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Eq3vIf4fVsJf93z1B71SESI42Qy8zimZH10Ngvid9r0=;
 b=mdjlNYrILJ5yaOJ9qgFo8qheIA78vBglf+v5PbnooZ244xQ8Ym7bLgo8FcAv8qT5uZ
 2HKudcHktuSJqoIItBHFvUUfZvpOauvskNqkldqwCDYa+vAYFlccxm323SXgfZscLev0
 FWQnyDo5uuYdnQkSOG0YemYS2jYoZuvwTSYeXRURFXtyFt/lLYDNyukaRdRbIMVUxlIL
 hrJcNTfZfG3NZuGy3TUSk5piRvA9WEfb6tpmyPMm0fmtm8lgDmsKvjxyUdPrmYxKSsyO
 /7WQI2z/y3bDDTIk+t2wlovg5L2euVbHwvUPs/uw/ftq3LWK7KTzLp2lWv6pzE8l0LJH
 j2jQ==
X-Gm-Message-State: AOJu0Yz9oq7/Ha/04sC7Yk92ArkLdce/8QnQb291PNaHHNcIne/klKmi
 duf4J5Bmrs5+UOzEdWZKdaXG8u/kEjLfDpPbGJcgMpWwtCMie7cXLFrdJtP8igOTYscQziQQt53
 LfS2FF0aLaix3pB9427hfB7HrKQQSFwx5MsfX
X-Gm-Gg: ATEYQzzSKCZUS0WKT19BR2x1a1ge0htxudvBpJjlCS1TRZyLlC1KJlOgfAbyuCkGzAM
 2c9Xp4l8mSO8xGiwc8kndSwwN1KtrDaMuuUa39b2rNM67Sj81TdQyDkMvcBXIo7OvG1Yr7lDr/Q
 4Hcgh8nDbIjTpbnUwLxNFqdqzUswGdccVph1+1gIrK7pNeF5kuwsmx9pIVdicOlmtbpJ3MNtkPm
 P8uiCPqSpcUPJy/Pejhl9O+LL7hftSro/1hKeuVUHDJ9JS3EEkAGllB+vOqoCn0lC+rzbzWlLqr
 GG9f
X-Received: by 2002:a05:7022:689a:b0:11b:b622:cad9 with SMTP id
 a92af1059eb24-12789cb6373mr725718c88.21.1772093731790; Thu, 26 Feb 2026
 00:15:31 -0800 (PST)
MIME-Version: 1.0
References: <20260225130657.397722-1-miklelappo@gmail.com>
In-Reply-To: <20260225130657.397722-1-miklelappo@gmail.com>
From: Mikle Lappo <miklelappo@gmail.com>
Date: Thu, 26 Feb 2026 09:14:55 +0100
X-Gm-Features: AaiRm52oo_SC3XVLnMel8yby2XBaEP5yVjnKn70S1XniMilbPCjPxCJOiN9E06I
Message-ID: <CAEnBdDqaBMen8voCOcEKBiUtEV1KsKHVCiLUQ_rG6cUbaEtqcg@mail.gmail.com>
Subject: Re: [PATCH] loader/efi/fdt: Ensure FDT blob is 8-byte aligned
To: grub-devel@gnu.org, heinrich.schuchardt@canonical.com, 
 daniel.kiper@oracle.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::122c;
 envelope-from=miklelappo@gmail.com; helo=mail-dl1-x122c.google.com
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
Content-Type: multipart/mixed; boundary="===============6847191042415737431=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6847191042415737431==
Content-Type: multipart/alternative; boundary="00000000000064633d064bb5b920"

--00000000000064633d064bb5b920
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Add maintainers into CC

On Wed, Feb 25, 2026 at 2:07=E2=80=AFPM <miklelappo@gmail.com> wrote:

> From: Mikhail Lappo <miklelappo@gmail.com>
>
> libfdt requires the FDT blob to be 8-byte aligned. The alignment is
> validated in fdt_check_header(), and misaligned blobs may be rejected
> or cause failures on architectures that enforce strict alignment.
>
> Currently the blob is allocated with grub_malloc(), which does not
> guarantee 8-byte alignment. Replace it with grub_memalign(8, size)
> to ensure the required alignment.
>
> Signed-off-by: Mikhail Lappo <miklelappo@gmail.com>
> ---
>  grub-core/loader/efi/fdt.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
> index e510b3491..f25d362d3 100644
> --- a/grub-core/loader/efi/fdt.c
> +++ b/grub-core/loader/efi/fdt.c
> @@ -38,6 +38,7 @@ static void *fdt;
>  #define FDT_ADDR_SIZE_EXTRA ((2 * grub_fdt_prop_entry_size
> (sizeof(grub_uint32_t))) + \
>                               sizeof (FDT_ADDR_CELLS_STRING) + \
>                               sizeof (FDT_SIZE_CELLS_STRING))
> +#define FDT_BLOB_ALIGNMENT 8
>
>  static const struct grub_arg_option options_fdtdump[] =3D {
>    {"prop",     'p', 0, N_("Get property."), N_("prop"), ARG_TYPE_STRING}=
,
> @@ -145,7 +146,7 @@ grub_cmd_devicetree (grub_command_t cmd __attribute__
> ((unused)),
>      goto out;
>
>    size =3D grub_file_size (dtb);
> -  blob =3D grub_malloc (size);
> +  blob =3D grub_memalign (FDT_BLOB_ALIGNMENT, size);
>    if (!blob)
>      goto out;
>
> --
> 2.44.0
>
>

--00000000000064633d064bb5b920
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Add maintainers into CC</div><br><div class=3D"gmail_=
quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, =
Feb 25, 2026 at 2:07=E2=80=AFPM &lt;<a href=3D"mailto:miklelappo@gmail.com"=
>miklelappo@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-st=
yle:solid;border-left-color:rgb(204,204,204);padding-left:1ex">From: Mikhai=
l Lappo &lt;<a href=3D"mailto:miklelappo@gmail.com" target=3D"_blank">mikle=
lappo@gmail.com</a>&gt;<br>
<br>
libfdt requires the FDT blob to be 8-byte aligned. The alignment is<br>
validated in fdt_check_header(), and misaligned blobs may be rejected<br>
or cause failures on architectures that enforce strict alignment.<br>
<br>
Currently the blob is allocated with grub_malloc(), which does not<br>
guarantee 8-byte alignment. Replace it with grub_memalign(8, size)<br>
to ensure the required alignment.<br>
<br>
Signed-off-by: Mikhail Lappo &lt;<a href=3D"mailto:miklelappo@gmail.com" ta=
rget=3D"_blank">miklelappo@gmail.com</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/efi/fdt.c | 3 ++-<br>
=C2=A01 file changed, 2 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c<br>
index e510b3491..f25d362d3 100644<br>
--- a/grub-core/loader/efi/fdt.c<br>
+++ b/grub-core/loader/efi/fdt.c<br>
@@ -38,6 +38,7 @@ static void *fdt;<br>
=C2=A0#define FDT_ADDR_SIZE_EXTRA ((2 * grub_fdt_prop_entry_size (sizeof(gr=
ub_uint32_t))) + \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof (FDT_ADDR_CELLS_STRING) + \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof (FDT_SIZE_CELLS_STRING))<br>
+#define FDT_BLOB_ALIGNMENT 8<br>
<br>
=C2=A0static const struct grub_arg_option options_fdtdump[] =3D {<br>
=C2=A0 =C2=A0{&quot;prop&quot;,=C2=A0 =C2=A0 =C2=A0&#39;p&#39;, 0, N_(&quot=
;Get property.&quot;), N_(&quot;prop&quot;), ARG_TYPE_STRING},<br>
@@ -145,7 +146,7 @@ grub_cmd_devicetree (grub_command_t cmd __attribute__ (=
(unused)),<br>
=C2=A0 =C2=A0 =C2=A0goto out;<br>
<br>
=C2=A0 =C2=A0size =3D grub_file_size (dtb);<br>
-=C2=A0 blob =3D grub_malloc (size);<br>
+=C2=A0 blob =3D grub_memalign (FDT_BLOB_ALIGNMENT, size);<br>
=C2=A0 =C2=A0if (!blob)<br>
=C2=A0 =C2=A0 =C2=A0goto out;<br>
<br>
-- <br>
2.44.0<br>
<br>
</blockquote></div></div>

--00000000000064633d064bb5b920--


--===============6847191042415737431==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6847191042415737431==--

