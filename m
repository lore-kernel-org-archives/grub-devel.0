Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9DEB1D358F1
	for <grub-devel@archiver.kernel.org>; Thu, 29 Jan 2026 09:53:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vlOhi-000451-Ky; Thu, 29 Jan 2026 04:52:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vlOhh-00043l-OK
 for grub-devel@gnu.org; Thu, 29 Jan 2026 04:52:45 -0500
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vlOhg-0007Ih-2M
 for grub-devel@gnu.org; Thu, 29 Jan 2026 04:52:45 -0500
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-385da75c6e6so7667861fa.2
 for <grub-devel@gnu.org>; Thu, 29 Jan 2026 01:52:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1769680361; cv=none;
 d=google.com; s=arc-20240605;
 b=R0p8i2pGJXc7G33UuvQpB8X6t1dffqfkXZEaI+x+EWEzCgO2SwNMk3797rCYUQVvXn
 PY1kDVDZaiLnyvkLryiscGR5i0rgTUfQ0wTDpCmrHlUB8ro2lNg2reuBoI2z71pfBbjy
 pHHfAHGu7in/3pDaI47EM9t7O2Ul4qKPZpvQALKHAAE0rvLjLs0DS6K1GYc16kgH2azV
 3yqhcpo/l7LBy3Wb6ol9D2swPNUNn3SVg/TT/SjXz+WSUytCrV6NZpQple0+OYpUSDGG
 /SgEsC+vA6ySQG7GMjBW8cF8aI8M6YCRo2y5Gf/ZRDAGD/N4GsH5WRnISmfWlOFCVIDR
 SvkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=7htZUyz3uhrBQgxA58OaAAS9rsYi67ZOENjpmwtZ1WI=;
 fh=Sgh+NUriKTPGHBx/NTPB27tK0n5fyiFtym5mtBHNwSU=;
 b=D7d2o7ZpTh0suwLsZVnSMe2QWQU26ye6n2V/a6GDVL9ELE1qupDKbqIeO7Z0VDMsmv
 A4u5MWb8yRQzFlx987qhmcxK331vAIr+sBRYsOe2hUqBwlvDS6+ny6hCex2obUiiaWdK
 9UvB8Xw7mtL7J4bwYeOHGpZd8ImX8y1thhNhTiyx6pp55ybPXDehNbNNFOI6rYPubu6C
 ntYVJdOrMTlR+24MmWaNEtIrgWMYrB98iN4/faOjUCnfJj2gK3QTQidqjHLNXksPlh7R
 7xwwWYTQUy08omPyBS5dWtRrVCPAhdVhhzgue8YZYi8zTKczE1/SKMVGPYZC9qX9/TYi
 3srw==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1769680361; x=1770285161; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=7htZUyz3uhrBQgxA58OaAAS9rsYi67ZOENjpmwtZ1WI=;
 b=cTsX6UTCQ8AA28higzz9MtoIQLU8+7DcFHJQna7l6e0GiFE4LDgLz/4mnhO+xHhI91
 3CBjv2U/62LlTOXmJ3VZaceidUopFD2hAx/YzE6cZKgEJmPLBaEJvSxMT2O5j99LNeqR
 fdf4ZpCpp255gvdJTSeNUP6wUFpHujyN6WGrENmepRwRV9PdQOEIHMzTESTTREl3RuCW
 xfsbEBZHjGXzuX2nq0VF4A1Hl2tFPTKuHxsw5fi4rTHpdwpJgeyX1nM6SPTb29RyZc6l
 z+86lIRUwSlSQdK3RFJOVL+tpaGacXwjFvsVolZJdJFIdUoY3ri1uW/b2HZpTWa2IIVe
 A00g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769680361; x=1770285161;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7htZUyz3uhrBQgxA58OaAAS9rsYi67ZOENjpmwtZ1WI=;
 b=M6EeEOGlaqPnHTKgzoMHJqEu4/cS+RhKON7ho2H7S85/ueV5YMgcwtjIq7RWwXqhzb
 g+xx11WWg1eTQGdYLuEmnwc6YiHfq9Q8DbUeRvXMW94uU6UhuLzhnElF7jbTy8GGqisZ
 sGBIS5aQyTfrVVSvBw3OP3r+u1/2Y9Wnyu5FsKl+zaA9U/9DssMjFwpoG1mSufIxC8j+
 FRrbuUHkeA1O1SVLYwNJGdoLL3DB28KLo4yNUVg/iLl4Kn8QPXU0wacFNDJtss/igfG5
 a7rh82ofAAT31AlpArlQReRZoRXaaR2cvEuzU/wXM6HKli57nUCQlm3nKLlUq9r7GbXO
 iemA==
X-Gm-Message-State: AOJu0YyLLldDaaMdrRL1qyeix19Qwyb25li6rl7vVZ4fnqSugwKzEs6g
 IBoEvKrUzTBCWOspeC4ZloNtBEADe0VZnKgHGrnKrG0ruDo3CCcAFEQ9cRiRa8D/8M351CXDtYi
 hXJ8ku/FTcpGmiQeQtdncYjPlWi/KkPA=
X-Gm-Gg: AZuq6aKIO+RGDoubYopedOiho99ZWxXfMl4fIYAfDGoVU6kMXYoyDzvtvVKUz7URGi3
 rE2SgfcA7zfg9SpoNH9tn8gvTNAnCSr0WJCBVvb5dBmu/vOqBW97oZz5A5m9nXnaXZ47JYYOvg0
 ldiTZF5vbk4na/Z6h28DrHRZH+NKTUBWIul2BalEw06PmCtodeVordbIj2lyPWA0KcZrZmyNvBZ
 8JMbKEZEfp+SSGW+QTyDH7bkYAneBnT17d7iQ590JS8R8EKQUqgaDptN1idbrgxn2D8EC8M
X-Received: by 2002:a05:651c:1a0c:b0:383:32d:8ca9 with SMTP id
 38308e7fff4ca-3861c83fa4cmr37021141fa.4.1769680360249; Thu, 29 Jan 2026
 01:52:40 -0800 (PST)
MIME-Version: 1.0
References: <20260127134814.2312-1-avnish@linux.ibm.com>
In-Reply-To: <20260127134814.2312-1-avnish@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 29 Jan 2026 12:52:30 +0300
X-Gm-Features: AZwV_QjT0tQgQoNItdYy014nvj_9CdLIhno6EdsQtKv3F_P9cZGNKV8spHW9FD0
Message-ID: <CAEaD8JNudbWx=vrma-cZHOe_UB-vP7ewPhYdBg+W5TZQKX5CNg@mail.gmail.com>
Subject: Re: [PATCH v4] Mandatory install device check for PowerPC
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Michael Chang <mchang@suse.com>, msuchanek@suse.com, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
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
Content-Type: multipart/mixed; boundary="===============3866939802845860624=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3866939802845860624==
Content-Type: multipart/alternative; boundary="0000000000003d1b3e064983d107"

--0000000000003d1b3e064983d107
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

How does it handle PPC macs? They don't use install device

Regards
Vladimir 'phcoder' Serbinenko

Le mar. 27 janv. 2026, 16:48, Avnish Chouhan <avnish@linux.ibm.com> a
=C3=A9crit :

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
>  util/grub-install.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 0602465..f7389b3 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -1289,6 +1289,19 @@ main (int argc, char *argv[])
>               is_prep =3D 0;
>             }
>         }
> +#if defined(__powerpc__)
> +     else
> +       {
> +         /*
> +          * As the machine has been detected as PowerPC and not a
> PowerMac. We need to check
> +          * whether the install_device has been mentioned while
> installing. If no device has been
> +          * mentioned, we need to exit and mark it as an error as the
> install_device is required for
> +          * PowerPC installation. An installation with no device
> mentioned may lead to corruptions.
> +          */
> +          if (!install_device)
> +            grub_util_error ("%s", _("install device isn't specified,
> required for PowerPC"));
> +       }
> +#endif /* __powerpc__ */
>      }
>
>    size_t ndev =3D 0;
> --
> 2.50.1 (Apple Git-155)
>
>

--0000000000003d1b3e064983d107
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>How does it handle PPC macs? They don&#39;t use inst=
all device</div><div><br></div><div data-smartmail=3D"gmail_signature">Rega=
rds<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div></div><br><div class=
=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr=
">Le mar. 27 janv. 2026, 16:48, Avnish Chouhan &lt;<a href=3D"mailto:avnish=
@linux.ibm.com">avnish@linux.ibm.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">This patch adds a check on install_device whi=
le installing grub for PowerPC.<br>
If install_device is not mentioned in grub2-install and machine is detected=
<br>
as PowerPC, the error will be thrown and it will terminates the grub2-insta=
ll<br>
operation. Running grub2-install on PowerPC without the install_device may<=
br>
result in bootlist corruption. When no install device is specified, it atte=
mpts<br>
to load images from the filesystem, which leads to nvram bootlist corruptio=
n.<br>
The idea is to fail the operation and avoid creating the invalid boot entry=
.<br>
<br>
Signed-off-by: Avnish Chouhan &lt;<a href=3D"mailto:avnish@linux.ibm.com" t=
arget=3D"_blank" rel=3D"noreferrer">avnish@linux.ibm.com</a>&gt;<br>
---<br>
=C2=A0util/grub-install.c | 13 +++++++++++++<br>
=C2=A01 file changed, 13 insertions(+)<br>
<br>
diff --git a/util/grub-install.c b/util/grub-install.c<br>
index 0602465..f7389b3 100644<br>
--- a/util/grub-install.c<br>
+++ b/util/grub-install.c<br>
@@ -1289,6 +1289,19 @@ main (int argc, char *argv[])<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 is_prep =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+#if defined(__powerpc__)<br>
+=C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * As the machine has been detected as P=
owerPC and not a PowerMac. We need to check<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * whether the install_device has been m=
entioned while installing. If no device has been<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * mentioned, we need to exit and mark i=
t as an error as the install_device is required for<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * PowerPC installation. An installation=
 with no device mentioned may lead to corruptions.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!install_device)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_error (&quot;%s&quot;,=
 _(&quot;install device isn&#39;t specified, required for PowerPC&quot;));<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+#endif /* __powerpc__ */<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0size_t ndev =3D 0;<br>
-- <br>
2.50.1 (Apple Git-155)<br>
<br>
</blockquote></div>

--0000000000003d1b3e064983d107--


--===============3866939802845860624==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3866939802845860624==--

