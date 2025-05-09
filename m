Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B259EC3ABC3
	for <grub-devel@archiver.kernel.org>; Fri,  9 May 2025 12:35:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uDMwK-0001zG-Ke; Fri, 09 May 2025 08:34:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDMwI-0001yE-Hd
 for grub-devel@gnu.org; Fri, 09 May 2025 08:34:54 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDMwC-0002Vn-JA
 for grub-devel@gnu.org; Fri, 09 May 2025 08:34:54 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-30effbfaf61so24707151fa.0
 for <grub-devel@gnu.org>; Fri, 09 May 2025 05:34:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746794086; x=1747398886; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ZHghbapuzoBWQEaWzlrGIgetI7rIfpvDkRstob9Vf/Y=;
 b=St+5h+1ITIdnWhIWSkjF930z7AJSqJHLkk9gBFuL5nJ8sWEhcxML0eDBQq9/DbyLd4
 FQiuLL61IR2Y0m8NDv87MF3oBK4lD1pEoxZaN60W+TXPpe6Jg5EA9BNY1u7LdKRA6wDm
 0bEeSp5vql9DvVng2fNPLOJkb2iD9Ncv6xk19LLpnj+mSsx5cKnIOGNRuHQlH0cdAQKB
 s9ifrQGvS6T64NHlnAt+4lYqjqQCabQzFqME+/KGN0aYbWtO6scP28xISSEjs892ETnJ
 KQkQ5R1ue78eVaIWGFrdHBvBG+dAEcus4STO3YqVaXFyTtNEsraBMbaUCFowc5eV5KVf
 IAZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746794086; x=1747398886;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ZHghbapuzoBWQEaWzlrGIgetI7rIfpvDkRstob9Vf/Y=;
 b=dQnlj2kLVnbAyyT/yNVr2wbgn3cmrOBXy1Rm4GoVzSNqLn/9JYyX4J5fexUV/IPxmJ
 b0HRx0Gho9JWZbBt6N+XnmhObvCgQ5kOButbLc4Ban/7If49/E7a/vPavNrVjwY0tLeH
 p3FeOafOAeEDScM++JV9un6sWQozFodg10CyKKBBkGFu6GHNcmOS2QbuSCpHhjEWdX5r
 S7PDQSLMz2pHFY6Jd7Ef/60bLAqIse15Y/WQGGlcsyIa/NHkPDuBOXvBxlXnqCMXUgSA
 8PjhzvQhvoGvHYDEOqX2rXRHw8aef6HXOc41RAf/pwac+u+zXTc/7EJItlsFlI9rRcGu
 gkqQ==
X-Gm-Message-State: AOJu0Yxod2cYIpjKz9ez8yp1vMksQ4GjUSQPFg4r1cnpU3UVkvqk4pfB
 fLspWyDDX/hFO7XuE6GVNkqANkskhMpwnThbdVmfDFpzhj6RriYDjobBijPcnB8X8eiXmBZNMBL
 S1WSRVzZcpn/jY591E5wpLzThvRU3b2ZQ
X-Gm-Gg: ASbGncs3m6OElWSPy6ZhWEwVpVpARYnw4rlxpEHY3WF9k8QCVzeaa9mtsZKsVAGX4ZD
 tkmljgjLz9K8PUYXk1nqtFz/nsz54Hf2Y7Lixu6r+NBIIT3wfoGClmae7WevfGzBryAP+JAqq+Z
 BCCnQKQCUOijpz6HcdExXteQ==
X-Google-Smtp-Source: AGHT+IGsQmVIWMFA7/HUD945Z2y0YtmwXnNm7ALZb9aE6mz/iF09Ub6kH72z2ykGLs1e8/i3wmHkp9WxozD8uVCICjA=
X-Received: by 2002:a2e:bcc4:0:b0:309:22dc:6917 with SMTP id
 38308e7fff4ca-326c50a3a45mr14907301fa.19.1746794085417; Fri, 09 May 2025
 05:34:45 -0700 (PDT)
MIME-Version: 1.0
References: <20250508170214.26577-1-daniel.kiper@oracle.com>
 <20250508170214.26577-8-daniel.kiper@oracle.com>
In-Reply-To: <20250508170214.26577-8-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 9 May 2025 15:34:37 +0300
X-Gm-Features: AX0GCFv_WkdSt_cX2xeMjwQSPv1U6S55aSaIa2NZlYcsv_b0uj2mr9AEWYlGQFI
Message-ID: <CAEaD8JODZ=aoF1Z-jB-9+wmsM+uQ610Dp5bztXzzayu_eFBrqg@mail.gmail.com>
Subject: Re: [SECURITY PATCH 7/8] disk/cryptodisk: Wipe the passphrase from
 memory
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x234.google.com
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
Content-Type: multipart/mixed; boundary="===============5948908296709565318=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5948908296709565318==
Content-Type: multipart/alternative; boundary="000000000000f509400634b330ba"

--000000000000f509400634b330ba
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: Vladimir Serbinenko phcoder@gmail.com

Regards
Vladimir 'phcoder' Serbinenko

Le jeu. 8 mai 2025, 20:04, Daniel Kiper via Grub-devel <grub-devel@gnu.org>
a =C3=A9crit :

> From: Maxim Suhanov <dfirblog@gmail.com>
>
> Switching to another EFI boot application while there are secrets in
> RAM is dangerous, because not all firmware is wiping memory on free.
>
> To reduce the attack surface, wipe the passphrase acquired when
> unlocking an encrypted volume.
>
> Signed-off-by: Maxim Suhanov <dfirblog@gmail.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/disk/cryptodisk.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index 544a30d61..7065bcdcb 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -1302,6 +1302,7 @@ grub_cryptodisk_scan_device_real (const char *name,
>
>    if (askpass)
>      {
> +      grub_memset (cargs->key_data, 0, cargs->key_len);
>        cargs->key_len =3D 0;
>        grub_free (cargs->key_data);
>      }
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000f509400634b330ba
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Reviewed-by: Vladimir Serbinenko <a href=3D"mailto:p=
hcoder@gmail.com">phcoder@gmail.com</a></div><div><br></div><div data-smart=
mail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<b=
r></div></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">Le jeu. 8 mai 2025, 20:04, Daniel Kiper via G=
rub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&=
gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Maxim=
 Suhanov &lt;<a href=3D"mailto:dfirblog@gmail.com" target=3D"_blank" rel=3D=
"noreferrer">dfirblog@gmail.com</a>&gt;<br>
<br>
Switching to another EFI boot application while there are secrets in<br>
RAM is dangerous, because not all firmware is wiping memory on free.<br>
<br>
To reduce the attack surface, wipe the passphrase acquired when<br>
unlocking an encrypted volume.<br>
<br>
Signed-off-by: Maxim Suhanov &lt;<a href=3D"mailto:dfirblog@gmail.com" targ=
et=3D"_blank" rel=3D"noreferrer">dfirblog@gmail.com</a>&gt;<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/disk/cryptodisk.c | 1 +<br>
=C2=A01 file changed, 1 insertion(+)<br>
<br>
diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c<br>
index 544a30d61..7065bcdcb 100644<br>
--- a/grub-core/disk/cryptodisk.c<br>
+++ b/grub-core/disk/cryptodisk.c<br>
@@ -1302,6 +1302,7 @@ grub_cryptodisk_scan_device_real (const char *name,<b=
r>
<br>
=C2=A0 =C2=A0if (askpass)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 grub_memset (cargs-&gt;key_data, 0, cargs-&gt;key_len=
);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0cargs-&gt;key_len =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (cargs-&gt;key_data);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
-- <br>
2.11.0<br>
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

--000000000000f509400634b330ba--


--===============5948908296709565318==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5948908296709565318==--

