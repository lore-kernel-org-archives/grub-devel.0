Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 91F44C2D0CD
	for <grub-devel@archiver.kernel.org>; Sat, 17 May 2025 11:10:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uGFQm-0000wE-Mr; Sat, 17 May 2025 07:10:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uGFQl-0000vs-0N
 for grub-devel@gnu.org; Sat, 17 May 2025 07:10:15 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uGFQi-0003eg-4w
 for grub-devel@gnu.org; Sat, 17 May 2025 07:10:14 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-326b683ac3aso42581061fa.0
 for <grub-devel@gnu.org>; Sat, 17 May 2025 04:10:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747480206; x=1748085006; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=YBywUC3Y2HcobWsdZ4A9ypj+VpTH57iuhFVEudszPWA=;
 b=mIKrND1UZBftOSwFW2fzfw5481eJgSY3sOjSdQGHtRYXgCymhRYaQC3EARJoJ7stmO
 1KujQCsdn03TeinLvnZh/+IDp94ft5DiQDpewVU+eUdgaMcnJZ7u4fbW2Q4GQbtnGUrh
 aPJheIWRmYNJlkpp0hiP8svLTvo8893GEFBFzH4/uHhm6m7K51aJyLzxoocCL5hkeYWO
 ZLcZZnxCeB69gbo4nnqI1RrWd7mKaULADgb3aagmiNYroZGY6iW6WmTyVVck7qkcU+3c
 JxohbJaISbcLZ5C6wbQ7jnnTK4XWmVWcikGWr3inrOv92ES3wMP4P8HtWYCWB8QvaDOz
 jeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747480206; x=1748085006;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=YBywUC3Y2HcobWsdZ4A9ypj+VpTH57iuhFVEudszPWA=;
 b=pCYNCJx4c6SnfuRU/sNnZPTqnh/s7ORKCW1fJYJ0DpLV/Cn4jjZN4hAaeGbKjP51h7
 z02TzuNG2R69y7LrsejEnxpTcYOMAIy7Q63ZzOKVoKtmlEz5aK1sb5kXZtDFQYZOJRm5
 EogAjw594kf0ItqYIAzqWekCFIlsL9HKcE81dwqOpFqaJ0QjSF1shITq6fCJUasq3zeU
 b9WvDnKOSedtfyjCELearTMxnbwXXIXZ+XiTxn2/CmbOGtgnpxnSNOwukhuixo/drcz8
 Ip1JyF4eamPd53X2jKwGr5BQ+5SkYWYIOdsz3cwYCG4IB8wOFZ4o4JxolFcgJg3xrLp2
 U4hg==
X-Gm-Message-State: AOJu0Yxivd0Bokh9Q0WN3fTecLSIwIBV7V7SMTnFrFKMqZyMtpFinj+J
 cKKvD9lQkRr/rC/roLNL3Z7NtXXMXKYmdIO/PIx7A5iYbYL6HwSagxn/hjff/l26fiL+iXB4VpT
 nNazb8jq8AlaRF10R+OsTjpQ5REQ5FAE=
X-Gm-Gg: ASbGncubti3RVvgyNDTbJ8pPvQB+nd8TE+Mg1KFPtsunfntWdxAMa7AIXRXiD9eF1kk
 4LetCtf1ELhr83/B1GnrLgxlyjNJPB5OdwpR5NIqGQsc4Z4kiP9GgDRF4x4hjHAv2w6MpPVtA31
 JPSkru7Do71LsmppAA2OKpIA78RcUdIpHK+OuyfPuPLcAA
X-Google-Smtp-Source: AGHT+IH0sHhG8z1zlzq6SPgyPVr2SS1HDcb3oodBF6yLvTwi+rw3th31L3Ao6UIjFWvOEoX8zX9paJlgIl60C7DmEKc=
X-Received: by 2002:a05:651c:4190:b0:30b:c328:3cdc with SMTP id
 38308e7fff4ca-328083fecc2mr17552501fa.2.1747480205377; Sat, 17 May 2025
 04:10:05 -0700 (PDT)
MIME-Version: 1.0
References: <20250517012646.73523-1-adhamilt@gmail.com>
 <20250517012646.73523-3-adhamilt@gmail.com>
In-Reply-To: <20250517012646.73523-3-adhamilt@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 17 May 2025 14:09:54 +0300
X-Gm-Features: AX0GCFtz_J-RpgN-Y8tNOpj7_uMCST0toeTBPIuwS7IsuEkFEkV6YY_X5ofZQ_A
Message-ID: <CAEaD8JPaS+3PWNVADZzrg-g9UgKULLD_b2D820Ben6kKpNGzCw@mail.gmail.com>
Subject: Re: [PATCH 2/3] fs/fshelp: Avoid possible NULL pointer deference
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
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
Content-Type: multipart/mixed; boundary="===============7589501715239862091=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7589501715239862091==
Content-Type: multipart/alternative; boundary="000000000000e4c726063552f075"

--000000000000e4c726063552f075
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Small comment, otherwise looks good

Le sam. 17 mai 2025, 04:26, Andrew Hamilton <adhamilt@gmail.com> a =C3=A9cr=
it :

> Avoid attempting to defererence a NULL pointer to call read_symlink when
> the given filesystem does not provide a read_symlink function. This could
> be triggered if the calling filesystem had a file marked as a symlink.
> This appears possible for HFS and was observed during fuzzing of NTFS.
>
> Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> ---
>  grub-core/fs/fshelp.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/fshelp.c b/grub-core/fs/fshelp.c
> index cb41934b4..a9d24a908 100644
> --- a/grub-core/fs/fshelp.c
> +++ b/grub-core/fs/fshelp.c
> @@ -226,7 +226,10 @@ find_file (char *currpath,
>             return grub_error (GRUB_ERR_SYMLINK_LOOP,
>                                N_("too deep nesting of symlinks"));
>
> -         symlink =3D read_symlink (ctx->currnode->node);
> +         if (read_symlink !=3D NULL)
> +           symlink =3D read_symlink (ctx->currnode->node);
> +         else
> +           return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("read_symlink is
> NULL"));
>

Not worth translating. Otherwise
Reviewed-by: Vladimir Serbinenko <phcoder@gmail.com>

>
>           if (!symlink)
>             return grub_errno;
> --
> 2.39.5
>
>

--000000000000e4c726063552f075
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div>Small comment, otherwise looks good<b=
r><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">Le sam. 17 mai 2025, 04:26, Andrew Hamilton &lt;<a href=
=3D"mailto:adhamilt@gmail.com">adhamilt@gmail.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">Avoid attempting to defererenc=
e a NULL pointer to call read_symlink when the given filesystem does not pr=
ovide a read_symlink function. This could be triggered if the calling files=
ystem had a file marked as a symlink.<br>
This appears possible for HFS and was observed during fuzzing of NTFS.<br>
<br>
Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" ta=
rget=3D"_blank" rel=3D"noreferrer">adhamilt@gmail.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/fshelp.c | 5 ++++-<br>
=C2=A01 file changed, 4 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/fshelp.c b/grub-core/fs/fshelp.c<br>
index cb41934b4..a9d24a908 100644<br>
--- a/grub-core/fs/fshelp.c<br>
+++ b/grub-core/fs/fshelp.c<br>
@@ -226,7 +226,10 @@ find_file (char *currpath,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_SYMLI=
NK_LOOP,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;too deep nesting of symlinks=
&quot;));<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0symlink =3D read_symlink (ctx-&gt;currno=
de-&gt;node);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (read_symlink !=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0symlink =3D read_symlink (ctx-&gt=
;currnode-&gt;node);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_A=
RGUMENT, N_(&quot;read_symlink is NULL&quot;));<br></blockquote></div></div=
><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote gm=
ail_quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex"></blockquote></div></di=
v><div dir=3D"auto">Not worth translating. Otherwise</div><div dir=3D"auto"=
>Reviewed-by: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">=
phcoder@gmail.com</a>&gt;</div><div dir=3D"auto"><div class=3D"gmail_quote =
gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 =
0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!symlink)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
-- <br>
2.39.5<br>
<br>
</blockquote></div></div></div>

--000000000000e4c726063552f075--


--===============7589501715239862091==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7589501715239862091==--

