Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B0EE6CEB2CB
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 23:25:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svPkw-0003Az-P8; Mon, 30 Sep 2024 19:24:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1svPku-0003Ap-O6
 for grub-devel@gnu.org; Mon, 30 Sep 2024 19:24:41 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1svPks-0002CI-GU
 for grub-devel@gnu.org; Mon, 30 Sep 2024 19:24:40 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2facf00b0c7so13106011fa.1
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 16:24:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727738676; x=1728343476; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=jVCMEqofuCyFtAh424S4KtpQVc/8x69myJtiI0VgZY8=;
 b=Inxht6KxKVZ023ZzurEwRDypUbi29MC+Bj5EkT+evDuAXz4cYuG9Cy4kAPV0tNS//p
 Lv3SlFMM/ZUKbpLXi8ENXtzv31I1lhsIYsaX8KgnUy8BDq481OtMbQ94rpXCvbYj2EtY
 oyvK1np/9Fsn1V/rObnfxBjSLzav2tVtPA5HPnLwBaefdeWe7yz+OOLc1+OTLXbLUq/X
 7R6cIMM7Zf0uCwAk1GtTXqEo0OCE7EcVG6sJn/itoiouS9Y8QM+i0kdARMFBEtzcS4i0
 kcZNeX+YPHtuV1d8PHdiZUj+o1UC9vy31QEia533hSQ4KDxjxsKDSSzHZ2xiHtqKvq0t
 aXZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727738676; x=1728343476;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=jVCMEqofuCyFtAh424S4KtpQVc/8x69myJtiI0VgZY8=;
 b=W8aNkSmpMWk/pZ3Q7fdkS13/9sviixOoYUcdkCkvfD66CBXGkzHwtfTdZXyPXvUsXI
 T6YeC73uuqTZ5mN1unC5UDWMipcSe5MHWgzoqDpadXEMI2fxlVCFR0Y5K8Cl4XaDWRX2
 BOgRSAC2TH/obnGtUK18m0W2+lHLeG29wMPFx2HNzVd5Yqe4kJUnrirex/Y6J6QvZ6Nt
 e/AQFSj8VYWWAWjpKQGLqSMtjWW1zYY2r70WNSKl0gDmvAXxEFv4jhCeFxd39YXZvYiO
 7y/s7tXc6ZRFsrjEf7OVZuCQ62iT+v4oGfORYxQ3SE1OFw/HSdKGnpyiGJdIuZH6wAsa
 uhRQ==
X-Gm-Message-State: AOJu0YxAj1790Vpc61ZCN/wT2xqgDJH+EU2gZrUxRJm7YVC61TYAJjrh
 FYvDmMaIZ82Q49tD1DfYo5HyfyRclm8eiFbqSq16GqzxQrpuu6x5FS6qPLxupoZ+pDBYodulKVi
 L+9bZ7t2smgRcBfpmNpo41h6/7dEnkg==
X-Google-Smtp-Source: AGHT+IGsMeH0V0qduK78hvviq3mqMNkYnmG8q4gyy/MyKqFUO5D0R0jkBaUwoYt8lIbQnEUbLyaZQlmjIeDfcrx3b0Y=
X-Received: by 2002:a05:651c:19a1:b0:2fa:cccc:b98f with SMTP id
 38308e7fff4ca-2fad86508c3mr4152331fa.2.1727738675728; Mon, 30 Sep 2024
 16:24:35 -0700 (PDT)
MIME-Version: 1.0
References: <20240930174349.1295414-1-lsandova@redhat.com>
 <20240930174349.1295414-15-lsandova@redhat.com>
In-Reply-To: <20240930174349.1295414-15-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 1 Oct 2024 02:24:25 +0300
Message-ID: <CAEaD8JNKASL=jg9s9QpZb1YS3TMjafLFfZuxBUt4aw1duRpKDA@mail.gmail.com>
Subject: Re: [PATCH 14/20] 10_linux.in 20_linux_xen.in: Don't say "GNU/Linux"
 in generated menus.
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
Content-Type: multipart/mixed; boundary="===============6590099032393639727=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6590099032393639727==
Content-Type: multipart/alternative; boundary="0000000000000819e806235e8289"

--0000000000000819e806235e8289
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Official stand of FSF and GNU project is that the correct name is
GNU/Linux. The only case where this could be justified is for non-GNU
variants like BusyBox distros or Android

Le lun. 30 sept. 2024, 20:48, Leo Sandoval <lsandova@redhat.com> a =C3=A9cr=
it :

> From: Peter Jones <pjones@redhat.com>
>
> [rharwood: say it even less]
> ---
>  grub-core/normal/main.c         | 2 +-
>  tests/util/grub-shell-tester.in | 2 +-
>  tests/util/grub-shell.in        | 2 +-
>  util/grub.d/10_linux.in         | 4 ++--
>  util/grub.d/20_linux_xen.in     | 4 ++--
>  5 files changed, 7 insertions(+), 7 deletions(-)
>
> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> index 1317279c0..568c2adfa 100644
> --- a/grub-core/normal/main.c
> +++ b/grub-core/normal/main.c
> @@ -218,7 +218,7 @@ grub_normal_init_page (struct grub_term_output *term,
>
>    grub_term_cls (term);
>
> -  msg_formatted =3D grub_xasprintf (_("GNU GRUB  version %s"),
> PACKAGE_VERSION);
> +  msg_formatted =3D grub_xasprintf (_("GRUB version %s"), PACKAGE_VERSIO=
N);
>    if (!msg_formatted)
>      return;
>
> diff --git a/tests/util/grub-shell-tester.in b/tests/util/
> grub-shell-tester.in
> index 8a87109b1..9a4319d4f 100644
> --- a/tests/util/grub-shell-tester.in
> +++ b/tests/util/grub-shell-tester.in
> @@ -56,7 +56,7 @@ for option in "$@"; do
>         usage
>         exit 0 ;;
>      -v | --version)
> -       echo "$0 (GNU GRUB ${PACKAGE_VERSION})"
> +       echo "$0 (GRUB ${PACKAGE_VERSION})"
>         exit 0 ;;
>      --modules=3D*)
>         ms=3D`echo "$option" | sed -e 's/--modules=3D//'`
> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> index 496e1bab3..e0570c88e 100644
> --- a/tests/util/grub-shell.in
> +++ b/tests/util/grub-shell.in
> @@ -243,7 +243,7 @@ for option in "$@"; do
>         usage
>         exit 0 ;;
>      -v | --version)
> -       echo "$0 (GNU GRUB ${PACKAGE_VERSION})"
> +       echo "$0 (GRUB ${PACKAGE_VERSION})"
>         exit 0 ;;
>      --trim)
>         trim=3D1 ;;
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index 00d4b220c..901745707 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -29,9 +29,9 @@ export TEXTDOMAINDIR=3D"@localedir@"
>  CLASS=3D"--class gnu-linux --class gnu --class os"
>
>  if [ "x${GRUB_DISTRIBUTOR}" =3D "x" ] ; then
> -  OS=3DGNU/Linux
> +  OS=3D"$(sed 's, release .*$,,g' /etc/system-release)"
>  else
> -  OS=3D"${GRUB_DISTRIBUTOR} GNU/Linux"
> +  OS=3D"${GRUB_DISTRIBUTOR}"
>    CLASS=3D"--class $(echo ${GRUB_DISTRIBUTOR} | tr 'A-Z' 'a-z' | cut -d'=
 '
> -f1|LC_ALL=3DC sed 's,[^[:alnum:]_],_,g') ${CLASS}"
>  fi
>
> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
> index 94dd8be13..98ee5bc58 100644
> --- a/util/grub.d/20_linux_xen.in
> +++ b/util/grub.d/20_linux_xen.in
> @@ -29,9 +29,9 @@ export TEXTDOMAINDIR=3D"@localedir@"
>  CLASS=3D"--class gnu-linux --class gnu --class os --class xen"
>
>  if [ "x${GRUB_DISTRIBUTOR}" =3D "x" ] ; then
> -  OS=3DGNU/Linux
> +  OS=3D"$(sed 's, release .*$,,g' /etc/system-release)"
>  else
> -  OS=3D"${GRUB_DISTRIBUTOR} GNU/Linux"
> +  OS=3D"${GRUB_DISTRIBUTOR}"
>    CLASS=3D"--class $(echo ${GRUB_DISTRIBUTOR} | tr 'A-Z' 'a-z' | cut -d'=
 '
> -f1|LC_ALL=3DC sed 's,[^[:alnum:]_],_,g') ${CLASS}"
>  fi
>
> --
> 2.46.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000819e806235e8289
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Official stand of FSF and GNU project is that the correct=
 name is GNU/Linux. The only case where this could be justified is for non-=
GNU variants like BusyBox distros or Android</div><br><div class=3D"gmail_q=
uote"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 30 sept. 2024, 20:48, L=
eo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com">lsandova@redhat.com<=
/a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: P=
eter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=3D"_blank" rel=
=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
<br>
[rharwood: say it even less]<br>
---<br>
=C2=A0grub-core/normal/main.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 2 +-<br>
=C2=A0tests/util/<a href=3D"http://grub-shell-tester.in" rel=3D"noreferrer =
noreferrer" target=3D"_blank">grub-shell-tester.in</a> | 2 +-<br>
=C2=A0tests/util/<a href=3D"http://grub-shell.in" rel=3D"noreferrer norefer=
rer" target=3D"_blank">grub-shell.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2 +-<=
br>
=C2=A0util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer noreferr=
er" target=3D"_blank">10_linux.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 4 =
++--<br>
=C2=A0util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D"noreferrer nore=
ferrer" target=3D"_blank">20_linux_xen.in</a>=C2=A0 =C2=A0 =C2=A0| 4 ++--<b=
r>
=C2=A05 files changed, 7 insertions(+), 7 deletions(-)<br>
<br>
diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c<br>
index 1317279c0..568c2adfa 100644<br>
--- a/grub-core/normal/main.c<br>
+++ b/grub-core/normal/main.c<br>
@@ -218,7 +218,7 @@ grub_normal_init_page (struct grub_term_output *term,<b=
r>
<br>
=C2=A0 =C2=A0grub_term_cls (term);<br>
<br>
-=C2=A0 msg_formatted =3D grub_xasprintf (_(&quot;GNU GRUB=C2=A0 version %s=
&quot;), PACKAGE_VERSION);<br>
+=C2=A0 msg_formatted =3D grub_xasprintf (_(&quot;GRUB version %s&quot;), P=
ACKAGE_VERSION);<br>
=C2=A0 =C2=A0if (!msg_formatted)<br>
=C2=A0 =C2=A0 =C2=A0return;<br>
<br>
diff --git a/tests/util/<a href=3D"http://grub-shell-tester.in" rel=3D"nore=
ferrer noreferrer" target=3D"_blank">grub-shell-tester.in</a> b/tests/util/=
<a href=3D"http://grub-shell-tester.in" rel=3D"noreferrer noreferrer" targe=
t=3D"_blank">grub-shell-tester.in</a><br>
index 8a87109b1..9a4319d4f 100644<br>
--- a/tests/util/<a href=3D"http://grub-shell-tester.in" rel=3D"noreferrer =
noreferrer" target=3D"_blank">grub-shell-tester.in</a><br>
+++ b/tests/util/<a href=3D"http://grub-shell-tester.in" rel=3D"noreferrer =
noreferrer" target=3D"_blank">grub-shell-tester.in</a><br>
@@ -56,7 +56,7 @@ for option in &quot;$@&quot;; do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 usage<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 exit 0 ;;<br>
=C2=A0 =C2=A0 =C2=A0-v | --version)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;$0 (GNU GRUB ${PACKAGE_VERSION})&quo=
t;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;$0 (GRUB ${PACKAGE_VERSION})&quot;<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 exit 0 ;;<br>
=C2=A0 =C2=A0 =C2=A0--modules=3D*)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ms=3D`echo &quot;$option&quot; | sed -e &#39;s/=
--modules=3D//&#39;`<br>
diff --git a/tests/util/<a href=3D"http://grub-shell.in" rel=3D"noreferrer =
noreferrer" target=3D"_blank">grub-shell.in</a> b/tests/util/<a href=3D"htt=
p://grub-shell.in" rel=3D"noreferrer noreferrer" target=3D"_blank">grub-she=
ll.in</a><br>
index 496e1bab3..e0570c88e 100644<br>
--- a/tests/util/<a href=3D"http://grub-shell.in" rel=3D"noreferrer norefer=
rer" target=3D"_blank">grub-shell.in</a><br>
+++ b/tests/util/<a href=3D"http://grub-shell.in" rel=3D"noreferrer norefer=
rer" target=3D"_blank">grub-shell.in</a><br>
@@ -243,7 +243,7 @@ for option in &quot;$@&quot;; do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 usage<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 exit 0 ;;<br>
=C2=A0 =C2=A0 =C2=A0-v | --version)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;$0 (GNU GRUB ${PACKAGE_VERSION})&quo=
t;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;$0 (GRUB ${PACKAGE_VERSION})&quot;<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 exit 0 ;;<br>
=C2=A0 =C2=A0 =C2=A0--trim)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 trim=3D1 ;;<br>
diff --git a/util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">10_linux.in</a> b/util/grub.d/<a href=3D"http:=
//10_linux.in" rel=3D"noreferrer noreferrer" target=3D"_blank">10_linux.in<=
/a><br>
index 00d4b220c..901745707 100644<br>
--- a/util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer noreferr=
er" target=3D"_blank">10_linux.in</a><br>
+++ b/util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer noreferr=
er" target=3D"_blank">10_linux.in</a><br>
@@ -29,9 +29,9 @@ export TEXTDOMAINDIR=3D&quot;@localedir@&quot;<br>
=C2=A0CLASS=3D&quot;--class gnu-linux --class gnu --class os&quot;<br>
<br>
=C2=A0if [ &quot;x${GRUB_DISTRIBUTOR}&quot; =3D &quot;x&quot; ] ; then<br>
-=C2=A0 OS=3DGNU/Linux<br>
+=C2=A0 OS=3D&quot;$(sed &#39;s, release .*$,,g&#39; /etc/system-release)&q=
uot;<br>
=C2=A0else<br>
-=C2=A0 OS=3D&quot;${GRUB_DISTRIBUTOR} GNU/Linux&quot;<br>
+=C2=A0 OS=3D&quot;${GRUB_DISTRIBUTOR}&quot;<br>
=C2=A0 =C2=A0CLASS=3D&quot;--class $(echo ${GRUB_DISTRIBUTOR} | tr &#39;A-Z=
&#39; &#39;a-z&#39; | cut -d&#39; &#39; -f1|LC_ALL=3DC sed &#39;s,[^[:alnum=
:]_],_,g&#39;) ${CLASS}&quot;<br>
=C2=A0fi<br>
<br>
diff --git a/util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D"noreferr=
er noreferrer" target=3D"_blank">20_linux_xen.in</a> b/util/grub.d/<a href=
=3D"http://20_linux_xen.in" rel=3D"noreferrer noreferrer" target=3D"_blank"=
>20_linux_xen.in</a><br>
index 94dd8be13..98ee5bc58 100644<br>
--- a/util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D"noreferrer nore=
ferrer" target=3D"_blank">20_linux_xen.in</a><br>
+++ b/util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D"noreferrer nore=
ferrer" target=3D"_blank">20_linux_xen.in</a><br>
@@ -29,9 +29,9 @@ export TEXTDOMAINDIR=3D&quot;@localedir@&quot;<br>
=C2=A0CLASS=3D&quot;--class gnu-linux --class gnu --class os --class xen&qu=
ot;<br>
<br>
=C2=A0if [ &quot;x${GRUB_DISTRIBUTOR}&quot; =3D &quot;x&quot; ] ; then<br>
-=C2=A0 OS=3DGNU/Linux<br>
+=C2=A0 OS=3D&quot;$(sed &#39;s, release .*$,,g&#39; /etc/system-release)&q=
uot;<br>
=C2=A0else<br>
-=C2=A0 OS=3D&quot;${GRUB_DISTRIBUTOR} GNU/Linux&quot;<br>
+=C2=A0 OS=3D&quot;${GRUB_DISTRIBUTOR}&quot;<br>
=C2=A0 =C2=A0CLASS=3D&quot;--class $(echo ${GRUB_DISTRIBUTOR} | tr &#39;A-Z=
&#39; &#39;a-z&#39; | cut -d&#39; &#39; -f1|LC_ALL=3DC sed &#39;s,[^[:alnum=
:]_],_,g&#39;) ${CLASS}&quot;<br>
=C2=A0fi<br>
<br>
-- <br>
2.46.1<br>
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

--0000000000000819e806235e8289--


--===============6590099032393639727==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6590099032393639727==--

