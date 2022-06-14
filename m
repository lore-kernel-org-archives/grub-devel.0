Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o19pI-0000jv-5G
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 12:55:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52538)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1o19pF-0000fq-Uh
 for grub-devel@gnu.org; Tue, 14 Jun 2022 12:55:34 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631]:37658)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1o19pE-0003VC-9f
 for grub-devel@gnu.org; Tue, 14 Jun 2022 12:55:33 -0400
Received: by mail-ej1-x631.google.com with SMTP id gl15so18382146ejb.4
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 09:55:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=0HGsMLaWQtEwlO5cjO0Mg25PJlXOPX1jKN6MtnDgPLY=;
 b=mt4OKJgknH2kKuz3Z2fRYdxXpkx/kU89Urm1oWJe4vbReNFbA+cXUxBtcSBU0tYD65
 3dHo5QO3V0ITzZTf6Rvu+Z4HcL5BeRF1iTm+I8ci6AvNyTCO/rsLDEbh3sZUsbD+RCVS
 ppc0BX2Jxx7q8pxUcM2y908ZGgnTC8UjnyHRzVS+hNdbV1ZLuizXiJHwcf38bR7ZnugR
 QovfguG8HaIVwkoiI1YY4fUrAJSfIGjCbFV0GBZYfykDoSFoFDJ4O1w3tS46A+ucEvbL
 iCWdAi/C/IwuaQK7DS3Z7lhwXgg+BqHzVVrVkyS+v16ddAj+TQ57ZOK6jyCnaT8+btrT
 0Tyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=0HGsMLaWQtEwlO5cjO0Mg25PJlXOPX1jKN6MtnDgPLY=;
 b=ybL9C645XyPd5VsFcJbLQN4gPhul2IskCLzeXC8LiaaO0ArxsMA36YjFBzt7Wsa0ga
 TTVHJWUZ1PM5PfBpp1hEVAXOtQHzPc+sdeK5OR51JCI1LPeQy4vdayv8lp+V992G7v4Y
 AE4pbGM+5N9XbjK/dRuGON0yJjcYrMoMIFTE8BRaJa0aTCT0Dw+BeybdBKFykSbKqEPK
 gT682d102saEHNyj5QMV7jjbfwQK+jvJeeRXDC70AH7i6o8QQKyuPyEHBwAy3YBH+w+Z
 g3pHEvZjnNkbQpdbh71iEEH/x9VdSsXsr4cakYaY+JGdZhrkgDFewVj6LiZFQ2GistfN
 /2kQ==
X-Gm-Message-State: AJIora8zQ//U7AENMPaPfLhQdY6MWTrikQcX1RRZkbFh8WpCm5S9XtKU
 /oRm4y1WhhoqnFenMX42mj1XekNbDuA3bB8+ShfxUYW6
X-Google-Smtp-Source: ABdhPJy8DjgznHctSc5Zhrt4AZ8B2Odw3Z5s41XWAkWxJ9GtUcGTPnRR+inXh1Won9UXbjqPwVebqSbXNZQQT710jTM=
X-Received: by 2002:a17:906:848b:b0:718:c04a:5131 with SMTP id
 m11-20020a170906848b00b00718c04a5131mr4966571ejx.70.1655225730035; Tue, 14
 Jun 2022 09:55:30 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1655213266.git.darren.kenny@oracle.com>
 <27577c50039bf5debf47faefa9f03d8bc9d128e8.1655213266.git.darren.kenny@oracle.com>
In-Reply-To: <27577c50039bf5debf47faefa9f03d8bc9d128e8.1655213266.git.darren.kenny@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 14 Jun 2022 18:55:18 +0200
Message-ID: <CAEaD8JNVbZpjdk7ize2JYuUVNY58yP7E5GuheMdYVG2okekmFw@mail.gmail.com>
Subject: Re: [PATCH 1/1] gensymlist: fix clang build with exporting of
 __builtin_trap
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000a976ac05e16b4599"
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x631.google.com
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
X-List-Received-Date: Tue, 14 Jun 2022 16:55:34 -0000

--000000000000a976ac05e16b4599
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Correct solution is to provide __builtin_trap ourselves. Likely it would be
a wrapper around grub_abort

Le mar. 14 juin 2022, 15:37, Darren Kenny <darren.kenny@oracle.com> a
=C3=A9crit :

> clang expands the abort function to __builtin_trap, but that cannot be
> exported.
>
> The script that generates the symlist.c file should also exclude any
> symbols that start with __builtin_.
>
> Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
> ---
>  grub-core/gensymlist.sh | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/grub-core/gensymlist.sh b/grub-core/gensymlist.sh
> index 5074ef6aad58..a2e5b85d0a71 100644
> --- a/grub-core/gensymlist.sh
> +++ b/grub-core/gensymlist.sh
> @@ -58,6 +58,7 @@ EOF
>
>  (while read LINE; do echo $LINE; done) \
>    | grep -v '^#' \
> +  | grep -v 'EXPORT_FUNC *(__builtin_[a-zA-Z0-9_]*)' \
>    | sed -n \
>          -e '/EXPORT_FUNC *([a-zA-Z0-9_]*)/{s/.*EXPORT_FUNC
> *(\([a-zA-Z0-9_]*\)).*/      {"\1", \1, 1},/;p;}' \
>          -e '/EXPORT_VAR *([a-zA-Z0-9_]*)/{s/.*EXPORT_VAR
> *(\([a-zA-Z0-9_]*\)).*/      {"\1", (void *) \&\1, 0},/;p;}' \
> --
> 2.31.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000a976ac05e16b4599
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Correct solution is to provide __builtin_trap ourselves. =
Likely it would be a wrapper around grub_abort</div><br><div class=3D"gmail=
_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 14 juin 2022, 15:37, =
Darren Kenny &lt;<a href=3D"mailto:darren.kenny@oracle.com">darren.kenny@or=
acle.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">clang expands the abort function to __builtin_trap, but that cannot be<br=
>
exported.<br>
<br>
The script that generates the symlist.c file should also exclude any<br>
symbols that start with __builtin_.<br>
<br>
Signed-off-by: Darren Kenny &lt;<a href=3D"mailto:darren.kenny@oracle.com" =
target=3D"_blank" rel=3D"noreferrer">darren.kenny@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/gensymlist.sh | 1 +<br>
=C2=A01 file changed, 1 insertion(+)<br>
<br>
diff --git a/grub-core/gensymlist.sh b/grub-core/gensymlist.sh<br>
index 5074ef6aad58..a2e5b85d0a71 100644<br>
--- a/grub-core/gensymlist.sh<br>
+++ b/grub-core/gensymlist.sh<br>
@@ -58,6 +58,7 @@ EOF<br>
<br>
=C2=A0(while read LINE; do echo $LINE; done) \<br>
=C2=A0 =C2=A0| grep -v &#39;^#&#39; \<br>
+=C2=A0 | grep -v &#39;EXPORT_FUNC *(__builtin_[a-zA-Z0-9_]*)&#39; \<br>
=C2=A0 =C2=A0| sed -n \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0-e &#39;/EXPORT_FUNC *([a-zA-Z0-9_]*)/{s/=
.*EXPORT_FUNC *(\([a-zA-Z0-9_]*\)).*/=C2=A0 =C2=A0 =C2=A0 {&quot;\1&quot;, =
\1, 1},/;p;}&#39; \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0-e &#39;/EXPORT_VAR *([a-zA-Z0-9_]*)/{s/.=
*EXPORT_VAR *(\([a-zA-Z0-9_]*\)).*/=C2=A0 =C2=A0 =C2=A0 {&quot;\1&quot;, (v=
oid *) \&amp;\1, 0},/;p;}&#39; \<br>
-- <br>
2.31.1<br>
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

--000000000000a976ac05e16b4599--

