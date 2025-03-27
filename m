Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 59615C3600E
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 18:13:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txrip-00059T-Rd; Thu, 27 Mar 2025 14:12:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txrin-00058v-6O
 for grub-devel@gnu.org; Thu, 27 Mar 2025 14:12:53 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txril-0001pg-0a
 for grub-devel@gnu.org; Thu, 27 Mar 2025 14:12:52 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-5499c8fa0f3so1409044e87.2
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 11:12:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743099168; x=1743703968; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=PBWYZrXr+M2j8ebXemys83mlLk09LkFXx1cBtgaeBTk=;
 b=K3zrRkHbbhDpxysxho9GQSPbzIQUTCpbt8avzR/kL0Y0gjWKfEhcZ8zR+jdotwT4dz
 LmYRxkWJjE2ETURAcrJ//ImSydi0IDPFUN7PTyYVeyVdTw/jyAP1j/13+yS8oRJmnDh7
 0Qr9+6c7N+WytkKJXDpX1fw2UEbInj0aJI5eub0hTUA/ZqKNxay8thWS9EkP1OkekSMD
 p7uwPA7w0rkGc2nnlcSQ/LFNBgG+FHiD+JjoAqHVA33sUEKXHJUC968oxn5g2xjsYGxm
 MYoPHX0SOSCWxhanK1ATYQkzSUaN1whq+ojIt4kVBr7aJQoZitDuFrrnxqIaX0N4YU9T
 kLLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743099168; x=1743703968;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=PBWYZrXr+M2j8ebXemys83mlLk09LkFXx1cBtgaeBTk=;
 b=ld5sS8vcyORiqzquTuzwk6mwOZF1VStnSskDJxIg4E843GBLmsx7HIVzX6yy55Mgsx
 HkDOYkV+3qTZFIZ2X8644l+Q73sP/MLP6I0uFDkzZAPbb87g/Ssz73x15Fq2MsngTpSz
 JIPD2JstanqcpWwgGtyVJn1kHgrXvMGqDHlQHl4ORGzGaCbETl53LcFnOeFZPf73mrt+
 64mvtXWOWm1gto1B1EdYKqy7gTRojCZq5FMhuRnWTT7GLFdHHMpswV3zmlFw24wqkA/L
 einNvqnGGLpvc4Few6w5FNfKv48sgJMO+Rnn5bl0cXHGUPxdW84xViS+d+z8wbbl9mW9
 T+yw==
X-Gm-Message-State: AOJu0Yyp66XmxVeXmKl5QWjMu4+0zLsmbzsG3m18y6MzjCOybGMLPY/1
 El0bdbTiSk61OWUakExytKWuNt6yJwTF1C+jJmWmy4m2uJXgkY9m742H2bh3vsXUGkXY3wDmIho
 zBKh6daC4UNw/vlXLjK2s7vDiZnN/lg==
X-Gm-Gg: ASbGncve/T25Vhv0R92RaIO1ZPLon+rAz1KGRZ0bmc/SogiEtdnfmCoBJG7ScIpKY0D
 fxngFpv5X3kOxmI6/2yFFwHyBhg2fJWBzQgvM/Uv/mNjRfYZ6pnzdBEjJQr6UGCZ2j7oFDSyTox
 3h9a4TPnh0vCbFrjaWARAxwf4reA==
X-Google-Smtp-Source: AGHT+IE/k066RNwxdqQQO1tCVauVdcej5VTryh64Dhvq2ewl0I0NTpzDg55WbRwFW+OI7byELVZloDhn8lenRQze36M=
X-Received: by 2002:a05:6512:3ca8:b0:549:4416:df02 with SMTP id
 2adb3069b0e04-54b01222151mr1922733e87.41.1743099168333; Thu, 27 Mar 2025
 11:12:48 -0700 (PDT)
MIME-Version: 1.0
References: <20250327175635.925615-1-lidong.chen@oracle.com>
 <20250327175635.925615-6-lidong.chen@oracle.com>
In-Reply-To: <20250327175635.925615-6-lidong.chen@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Mar 2025 21:12:39 +0300
X-Gm-Features: AQ5f1Jq2LlUhTUwet1SJEQOcaBMZFHkUIikEhjLYCLP3aheTIHUTnKYanCKeJjU
Message-ID: <CAEaD8JMHF=5tK914=1KRmL7dVrh74qbqKW2oxtRHxKfnxdwzPA@mail.gmail.com>
Subject: Re: [PATCH 5/5] loader/xnu: Fix memory leak
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Ross Philipson <ross.philipson@oracle.com>, 
 Lidong Chen <lidong.chen@oracle.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x131.google.com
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
Content-Type: multipart/mixed; boundary="===============7692014052200664958=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7692014052200664958==
Content-Type: multipart/alternative; boundary="000000000000bcaaf9063156e671"

--000000000000bcaaf9063156e671
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-By : Vladimir Serbinenko<phcoder@gmail.com>

Le jeu. 27 mars 2025, 20:57, Lidong Chen via Grub-devel <grub-devel@gnu.org=
>
a =C3=A9crit :

> In grub_xnu_load_kext_from_dir(), when the call to grub_device_open()
> failed, it simply cleaned up previously allocated memory and returned
> GRUB_ERR_NONE. However, it neglected to free ctx->newdirname which is
> allocated before the call to grub_device_open().
>
> Fixes: CID 473859
>
> Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
> ---
>  grub-core/loader/xnu.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/grub-core/loader/xnu.c b/grub-core/loader/xnu.c
> index 4cca55df9..80831386e 100644
> --- a/grub-core/loader/xnu.c
> +++ b/grub-core/loader/xnu.c
> @@ -1258,6 +1258,7 @@ grub_xnu_load_kext_from_dir (char *dirname, const
> char *osbundlerequired,
>        grub_device_close (dev);
>      }
>    grub_free (device_name);
> +  grub_free (ctx.newdirname);
>
>    return GRUB_ERR_NONE;
>  }
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000bcaaf9063156e671
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-By : Vladimir Serbinenko&lt;<a href=3D"mailto:ph=
coder@gmail.com">phcoder@gmail.com</a>&gt;</div><br><div class=3D"gmail_quo=
te gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 27 =
mars 2025, 20:57, Lidong Chen via Grub-devel &lt;<a href=3D"mailto:grub-dev=
el@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">In grub_xnu_load_kext_from_dir(), when the call to =
grub_device_open()<br>
failed, it simply cleaned up previously allocated memory and returned<br>
GRUB_ERR_NONE. However, it neglected to free ctx-&gt;newdirname which is<br=
>
allocated before the call to grub_device_open().<br>
<br>
Fixes: CID 473859<br>
<br>
Signed-off-by: Lidong Chen &lt;<a href=3D"mailto:lidong.chen@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">lidong.chen@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/xnu.c | 1 +<br>
=C2=A01 file changed, 1 insertion(+)<br>
<br>
diff --git a/grub-core/loader/xnu.c b/grub-core/loader/xnu.c<br>
index 4cca55df9..80831386e 100644<br>
--- a/grub-core/loader/xnu.c<br>
+++ b/grub-core/loader/xnu.c<br>
@@ -1258,6 +1258,7 @@ grub_xnu_load_kext_from_dir (char *dirname, const cha=
r *osbundlerequired,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_device_close (dev);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0grub_free (device_name);<br>
+=C2=A0 grub_free (ctx.newdirname);<br>
<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0}<br>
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
</blockquote></div>

--000000000000bcaaf9063156e671--


--===============7692014052200664958==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7692014052200664958==--

