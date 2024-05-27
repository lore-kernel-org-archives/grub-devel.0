Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D2D74C25B79
	for <grub-devel@archiver.kernel.org>; Mon, 27 May 2024 13:54:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sBanY-0006pA-53; Mon, 27 May 2024 09:54:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sBanR-0006mf-Tl
 for grub-devel@gnu.org; Mon, 27 May 2024 09:53:53 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sBanO-0002rE-CA
 for grub-devel@gnu.org; Mon, 27 May 2024 09:53:53 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2e95afec7e6so25798971fa.0
 for <grub-devel@gnu.org>; Mon, 27 May 2024 06:53:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716818026; x=1717422826; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ykYQ++5jU3VobogF1hgEecx6FJ/9JEkiEgsqi/hNq28=;
 b=OdePzLy8shNzYwecoS0ekFPGNtSdd8koNtQu9Z8/uQwgLj2CsmA0hWHVI2rxc1Q4Sv
 bLwJeLjoImc41r4EFdcvTIvmfGieBpPDqRLcqfWSCosR9/XSJ3KaQSWOQJ8dJjGFbYk+
 wzGRhioTHofPNVN5jvj51+qXIqeyUUVtZShNDjxolNEb+wyNbEO0oW2d9AGD2S++jbsT
 qQA47txvWc3tpsty+pUB/9D49We/7STp2o8Vqz4DC+DnVUDlGqK0uLI8RL7UEcEkSn/L
 QVWt8d2GClLVcSQTbZzQ8kQTDBvlmbc9se9sHQ1Ps59SZrYikHXfMi5p2EO29BA14jPH
 GyMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716818026; x=1717422826;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ykYQ++5jU3VobogF1hgEecx6FJ/9JEkiEgsqi/hNq28=;
 b=aDCLLnTwZESSwImGzf2+bjD6AsdjggEiPrECPdFWXY2WaXItLGrVnuGwUGtf8k0Hdf
 VQTkJWS6IGdTZSFiEANhPBmVuoE63KpyarrxfPgmiPO9suGNzRY/v7w1EophXYBn7v2l
 ayrn1PCjfh9wmKEgbWeygkWEtL569CQybMnQB+taBw/YUhSszXpENI5mbnj57w6y7N2m
 QctExlOvimuXspx50ojlScN4TZA8ZI95Or9Ws/VCx3u6Fqd3OfJ/ASWLAC/YNZlCh/Bn
 O1a3/AT+3Skwg8xvvKFNv9CR0uHb4lIs6HdP/tJKVirMx9VZ2QqcvTUwOpDpuHZtDie7
 nwNg==
X-Gm-Message-State: AOJu0YxH5ZpewtJoWym2ZFMVsXY/lIi2LumrVGt1o6t3M574dL8ijUDq
 sD54c0mESe3n78hOm1uiRirBpEY4ZD32j0XHdKR78pxkbosghKl8Iz8zgGZJoISrR7/9hcx96Ir
 HQTmPtQGTSc3qQuSZUtJihxu2bcWYp4V+6pauyQ==
X-Google-Smtp-Source: AGHT+IEo+dhz5Vxt8ks9R/Tp6KfVuPub+Wvy2lSfa0Q7x7j2or5mYSjQqLVKfOq7yVknNND7yaxVviunaU/xaPfq5q4=
X-Received: by 2002:a2e:3c09:0:b0:2de:6f52:5c8d with SMTP id
 38308e7fff4ca-2e95a102eabmr25341631fa.21.1716818025975; Mon, 27 May 2024
 06:53:45 -0700 (PDT)
MIME-Version: 1.0
References: <20240527133719.39240-1-avnish@linux.ibm.com>
In-Reply-To: <20240527133719.39240-1-avnish@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 27 May 2024 16:53:33 +0300
Message-ID: <CAEaD8JN74uaymhBauo3jKDwEO0xSCBXKM=S6VAkuB-ucupiLRQ@mail.gmail.com>
Subject: Re: [PATCH] Mandatory install device check for PowerPC
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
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
Content-Type: multipart/mixed; boundary="===============7278654802476058328=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7278654802476058328==
Content-Type: multipart/alternative; boundary="00000000000095189806196fd804"

--00000000000095189806196fd804
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 27 mai 2024, 16:38, Avnish Chouhan <avnish@linux.ibm.com> a =C3=A9c=
rit :

> This patch adds a check on install_device while installing grub for
> PowerPC.
> If install_device is not mentioned in grub2-install, the error will be
> thrown.
> Running grub2-install on PowerPC without the install_device may
> result in boot corruption.
>
This breaks PowerMac booting which doesn't have install device.

>
> Signed-off-by: Avnish Chouhan <avnish@linux.ibm.com>
> ---
>  util/grub-install.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 5babc7a..192d2a8 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -970,6 +970,8 @@ main (int argc, char *argv[])
>      case GRUB_INSTALL_PLATFORM_POWERPC_IEEE1275:
>        if (install_device)
>         is_prep =3D 1;
> +      else
> +        grub_util_error ("%s", _("install device isn't specified"));
>        break;
>      case GRUB_INSTALL_PLATFORM_MIPS_ARC:
>      case GRUB_INSTALL_PLATFORM_MIPSEL_ARC:
> --
> 2.39.3
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000095189806196fd804
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 27 mai 2024, 16:38, Avnish Chouhan &lt;<a href=
=3D"mailto:avnish@linux.ibm.com">avnish@linux.ibm.com</a>&gt; a =C3=A9crit=
=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">This patch adds a check on =
install_device while installing grub for PowerPC.<br>
If install_device is not mentioned in grub2-install, the error will be thro=
wn.<br>
Running grub2-install on PowerPC without the install_device may <br>
result in boot corruption.<br></blockquote></div></div><div dir=3D"auto">Th=
is breaks PowerMac booting which doesn&#39;t have install device.</div><div=
 dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Signed-off-by: Avnish Chouhan &lt;<a href=3D"mailto:avnish@linux.ibm.com" t=
arget=3D"_blank" rel=3D"noreferrer">avnish@linux.ibm.com</a>&gt;<br>
---<br>
=C2=A0util/grub-install.c | 2 ++<br>
=C2=A01 file changed, 2 insertions(+)<br>
<br>
diff --git a/util/grub-install.c b/util/grub-install.c<br>
index 5babc7a..192d2a8 100644<br>
--- a/util/grub-install.c<br>
+++ b/util/grub-install.c<br>
@@ -970,6 +970,8 @@ main (int argc, char *argv[])<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_POWERPC_IEEE1275:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (install_device)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 is_prep =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_error (&quot;%s&quot;, _(&quot;insta=
ll device isn&#39;t specified&quot;));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_MIPS_ARC:<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_MIPSEL_ARC:<br>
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
</blockquote></div></div></div>

--00000000000095189806196fd804--


--===============7278654802476058328==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7278654802476058328==--

