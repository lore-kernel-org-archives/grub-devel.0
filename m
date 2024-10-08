Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0848DCED267
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 05:09:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sy2TG-0005dt-N5; Tue, 08 Oct 2024 01:09:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2TF-0005dX-5e
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:09:17 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2TD-00052j-7O
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:09:16 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2fad15b3eeeso54247081fa.2
 for <grub-devel@gnu.org>; Mon, 07 Oct 2024 22:09:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728364152; x=1728968952; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=f6zGSif2qe+RkRBgqU1bDcVoO+bIStkLu3iGDu3lF2Q=;
 b=cBLJ+0AU9m1il741JydKSOh969TedhnDOnenDLRgnlkD7tX8UG1836Bn6Yv/Bb+VdF
 BRX+zfzPRIvGkcYhRSwHzd/U6gWAZXZL6HuDE/wI3MFDnbNo3siNCHOrJR4F3ZZNeUiJ
 eEWvDOIxdmjD7AFAVogM1Nr0aMA5opbvkJvVWdeEY97/BKp8qTkZOW9Zxg0HdRX6X9r7
 d7x+xor32tpj6K7107t1s/yWTEnU8AjIeSiYWrvSDWFcEmhG9bVfoYHHUUdLzuBVSxB7
 PD27+i3dwZ7AbmcJCaa/vHCRLdhYzpDN9fYqp81M8kXBOquH+BiDMqlpgJY6dW9hQcBm
 GRJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728364152; x=1728968952;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=f6zGSif2qe+RkRBgqU1bDcVoO+bIStkLu3iGDu3lF2Q=;
 b=V2HFpWp7M9JM9jiGliiErvllSQLBho87QkZ43nEON0wIbaUj5FfM+TJaeMg9qnKqoh
 2dGQk+rwW/rtptfnJlVS8ADEm/YUbDu76aXrzb+mjOsL3DQQdUeHrDmBEPIiGLmk1Zf0
 8KCVT2ykmgMywhDx7Ir7wBFOzBK9HqeCnFfcZTApWZ1Gfcn7S9RethbvDnf/Uk8bWkbW
 mMhnxBryYcy8SfuZOfpJKXqbqBf7qtC8qO4HVuBsFvQdHsvxLvyb0omh0BfyLVOxKoAy
 TOHSivihrb09b+5ByChKPzioRKlLKoZEnRJ+qdnEomwZB1QwSq3erFjGVg5tJulFpcCX
 vgoQ==
X-Gm-Message-State: AOJu0YwhMaxuiV1oESY8TwHNl5jUa/9o1d9duoGr5Lah2nQ665YtqhUO
 VBEaw3BhnfetDlYSzZlZRRT/OMJLwF1xlUG2NkfOTZX9QOcEmx5gvjDb3zXMc1BLDhUjq83yxfo
 zdhtIfSoaCnfKT00zt1HVeU3TLPHxlTD3
X-Google-Smtp-Source: AGHT+IHjxeMOsKuzgNaMqnT4zIkqmWcoHrLHXM8wQzkl36so3AaFxJ7AhWxf2gRqpGpGndDf+5XwtpP6T9FBnvzrX6Y=
X-Received: by 2002:a2e:a9a4:0:b0:2fa:c6b3:bf27 with SMTP id
 38308e7fff4ca-2faf3c015acmr68538891fa.6.1728364152393; Mon, 07 Oct 2024
 22:09:12 -0700 (PDT)
MIME-Version: 1.0
References: <20241007182110.1408064-1-lsandova@redhat.com>
 <20241007182110.1408064-12-lsandova@redhat.com>
In-Reply-To: <20241007182110.1408064-12-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 8 Oct 2024 08:09:03 +0300
Message-ID: <CAEaD8JMsB9q_m05expg7mBdmcv_dyeS7A84PekWY7On_X-m1hw@mail.gmail.com>
Subject: Re: [PATCH v1 28/37] btrfs: fix a bad null check
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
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
Content-Type: multipart/mixed; boundary="===============4872335832613551749=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4872335832613551749==
Content-Type: multipart/alternative; boundary="00000000000058981d0623f0231f"

--00000000000058981d0623f0231f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM
Reviewed-by: Vladimir Serbinenko phcoder@gmail.com


Le lun. 7 oct. 2024, 21:23, Leo Sandoval <lsandova@redhat.com> a =C3=A9crit=
 :

> From: Peter Jones <pjones@redhat.com>
>
> current gcc complains:
>
>   grub-core/fs/btrfs.c: In function =E2=80=98grub_cmd_btrfs_info=E2=80=99=
:
>   grub-core/fs/btrfs.c:2745:7: error: the comparison will always evaluate
> as =E2=80=98true=E2=80=99 for the address of =E2=80=98label=E2=80=99 will=
 never be NULL [-Werror=3Daddress]
>    2745 |   if (data->sblock.label)
>         |       ^~~~
>   grub-core/fs/btrfs.c:92:8: note: =E2=80=98label=E2=80=99 declared here
>      92 |   char label[0x100];
>         |        ^~~~~
>   cc1: all warnings being treated as errors
>
> Obviously this check should be on the first data byte instead of the
> symbol itself.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> ---
>  grub-core/fs/btrfs.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index f14fe9c1b..8e2b1e9f7 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -2625,7 +2625,7 @@ grub_cmd_btrfs_info (grub_command_t cmd
> __attribute__ ((unused)), int argc,
>        return grub_error (GRUB_ERR_BAD_ARGUMENT, "failed to open fs");
>      }
>
> -  if (data->sblock.label)
> +  if (data->sblock.label[0])
>      grub_printf("Label: '%s' ", data->sblock.label);
>    else
>      grub_printf("Label: none ");
> --
> 2.46.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000058981d0623f0231f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>LGTM=C2=A0<div dir=3D"auto">Reviewed-by: Vladimir Se=
rbinenko <a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a></div><b=
r><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le l=
un. 7 oct. 2024, 21:23, Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.=
com">lsandova@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">From: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com=
" target=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
<br>
current gcc complains:<br>
<br>
=C2=A0 grub-core/fs/btrfs.c: In function =E2=80=98grub_cmd_btrfs_info=E2=80=
=99:<br>
=C2=A0 grub-core/fs/btrfs.c:2745:7: error: the comparison will always evalu=
ate as =E2=80=98true=E2=80=99 for the address of =E2=80=98label=E2=80=99 wi=
ll never be NULL [-Werror=3Daddress]<br>
=C2=A0 =C2=A02745 |=C2=A0 =C2=A0if (data-&gt;sblock.label)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 =C2=A0 =C2=A0^~~~<br>
=C2=A0 grub-core/fs/btrfs.c:92:8: note: =E2=80=98label=E2=80=99 declared he=
re<br>
=C2=A0 =C2=A0 =C2=A092 |=C2=A0 =C2=A0char label[0x100];<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 =C2=A0 =C2=A0 ^~~~~<br>
=C2=A0 cc1: all warnings being treated as errors<br>
<br>
Obviously this check should be on the first data byte instead of the<br>
symbol itself.<br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=
=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/btrfs.c | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c<br>
index f14fe9c1b..8e2b1e9f7 100644<br>
--- a/grub-core/fs/btrfs.c<br>
+++ b/grub-core/fs/btrfs.c<br>
@@ -2625,7 +2625,7 @@ grub_cmd_btrfs_info (grub_command_t cmd __attribute__=
 ((unused)), int argc,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;=
failed to open fs&quot;);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 if (data-&gt;sblock.label)<br>
+=C2=A0 if (data-&gt;sblock.label[0])<br>
=C2=A0 =C2=A0 =C2=A0grub_printf(&quot;Label: &#39;%s&#39; &quot;, data-&gt;=
sblock.label);<br>
=C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0grub_printf(&quot;Label: none &quot;);<br>
-- <br>
2.46.2<br>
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

--00000000000058981d0623f0231f--


--===============4872335832613551749==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4872335832613551749==--

