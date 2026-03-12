Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 297E3106ACD3
	for <grub-devel@archiver.kernel.org>; Thu, 12 Mar 2026 17:21:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0jiu-00034O-AM; Thu, 12 Mar 2026 13:21:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1w0jis-000342-Ko
 for grub-devel@gnu.org; Thu, 12 Mar 2026 13:21:22 -0400
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1w0jiq-0003UH-GB
 for grub-devel@gnu.org; Thu, 12 Mar 2026 13:21:22 -0400
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-b941762394aso163018066b.1
 for <grub-devel@gnu.org>; Thu, 12 Mar 2026 10:21:19 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1773336078; cv=none;
 d=google.com; s=arc-20240605;
 b=ZuJSJmAPrh2QVlO/e6q+1SXuzqtg8VxLB07MNf3RdShtAfSPs4YofmQUiWPe1Jd7XM
 jGSOIjB6quKe0hEKfkbpswmHsnMvVE/FDvBSFNE3RKC4Y6SvhmX0OrdfpdDvigJ1U2gm
 0Hw4D2BfUwQw9bUfRhnilw226ZmIkELlB8icOHDYfQ2SWh4Z6fW2ZEYCDqIcPTJ8BvZM
 Wn5cFEjzsimLFmx10jFPOFcv7LqsSRKQVEXRdik8tN9XRp94Tn/ndeWT1Kv61+b5MErC
 CZj+yqiw1gHiskIoYX4dwz0qOb+cyEz2Rs9AhZ6waYl3fZfRiLh6h0tTpMddLPVPbQcK
 mY4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=6e92RuVPIbyxsAkmoMrqNeUPJeZp/VBJUyR0uyTMOTQ=;
 fh=m5jCd5M6XKI1NXz/oOQr2flQneyuOwwHDX8JRqvh6QU=;
 b=jY4SqI3tcPuIFu8NG57Ry8ujATxyKooNbudHXujY8sqGM/KEaIs7cLHEIletQ0GqJl
 ctWFPfgH6kpOP9JPdOmLyXR1s5HkSGNhUm14NKpNofKYz3Dua7S1Qsm5/nTO+iWzixmM
 ObCI/CfBT1Tw80oOrh6aQXB267KxIYYpHSVdotT81nntLDBVQq3kfFbkCTZSWwBFdUjh
 cjR8/3jkUQ1fiUk9cZsYkXTXW3yWXMwzPygvOqnaYmyq2hPfjnxJRlLbOk8lHRcXaF9y
 wiPFp+w2wC7gqGI2Y+NaecJNKt/WxOdjSM9YGQhHP88fJcwlHI2RwtwF2mZ8CFZVdbZo
 hamg==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1773336078; x=1773940878; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=6e92RuVPIbyxsAkmoMrqNeUPJeZp/VBJUyR0uyTMOTQ=;
 b=TiCFwVLxif0VjPB9bwJnc2/Q5rfEVICpLE3p6PUk5oD7ByJSieahGSH9gV4Ls0fpEI
 pOii8AZQlb9efe0m07E4QIUyXNP6EoiCt1x1yoIl3TlDaEVHbOk0HEF+zK065a1MU8Ga
 IWCIJCJczFL+odSsS84cJJ5E++xuB9Y6xk2Ex9/61jp1RkjUC7zwMatVqT1ft53er0X6
 dnMaIAfPU1Fq5NOpe39KmsyP6Y5FgwD+TMVSsfaAgsxIpVBgKwzFcLV7WlmcA0RJVbWd
 QDlzM4J+tlMCrsnQyckEFmN6CesvEwywyRxErdCCl0JAWe0JwRthMVlmr7i8uqsSBGWl
 diBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1773336078; x=1773940878;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6e92RuVPIbyxsAkmoMrqNeUPJeZp/VBJUyR0uyTMOTQ=;
 b=AEP1DvpTp93iwgBjcIbtIROzbGd7D5XLBr4qx7FhKALhj1ZqwOrP3EAUoJutK0OTBf
 GdvdWBarU+renVcgY4vHmrgAaXPoa64sqZ30Tyb23SNfwKtvEcnD4Jj2seF7HC61rif0
 1R8MSBa5fzYLuZc/0wIy3Q+phD2Z+AD+RkAA7a4BK4RhKDu1wEgYvtPvn4Rju4VKNjEQ
 a2gkqkFaNUmBI/MWVPARkbs6aqTPXuSVE41VSXax0lmZDWHOyqO3gB6h3YOSdv+J8/Dj
 PD6cynnRUaigoc1ghPPI+dYGp+sKUkSAd84mLFSO9Fvi2/SBG3URl0qzx0e+h1cRZpCx
 YKnw==
X-Gm-Message-State: AOJu0YxCwWEm+Ho9I1UTDLOcAYETKr6Mz7QIqeBbuQyp9GPHXq+5Wnnv
 2kVv+Plsc2HItf39/oy+npXpjmvKqsMJewir6LPhP1OxQ2PJI4z5gOQjgalDcpZyhmutcyAPhOe
 luhmQnsOs8rMF3Z71gfBl4h9hNqrvuy43Ag==
X-Gm-Gg: ATEYQzwq5+vwGDSI62XrIJzVh1NcnNdOX7vdLPYrIqBh1CcbJNIzQK0qNf270oZLLN+
 MbFMNmBgSD+FSv3JVFQcn8Sf1pE5osHmwIBtCqqxUBwzNDCqpg68yf29S90XRhxVeQqOG6YOsEh
 FTLDHbAqwOei2N2b2RlJqBp8Nq1hTjqL5La5wBGq9MCmQnmLEae5anUFYAGmnmfJYoJ6J5zAUnm
 UKzoRI8zQaP+WE1WocTuEOLP2kwCKcFAbGehhg3yKbIK4F3OU6TCrfCidLV6SGGLdwn6W/6jAX/
 CE2v34Vefn3vF2X95dRdVMte3ds3JUxQWCJp/b6i1g==
X-Received: by 2002:a17:907:9450:b0:b87:d255:39ff with SMTP id
 a640c23a62f3a-b976513eb4emr13307066b.32.1773336077173; Thu, 12 Mar 2026
 10:21:17 -0700 (PDT)
MIME-Version: 1.0
References: <20260312163042.2189685-1-lsandova@redhat.com>
 <20260312163042.2189685-2-lsandova@redhat.com>
In-Reply-To: <20260312163042.2189685-2-lsandova@redhat.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 12 Mar 2026 13:21:06 -0400
X-Gm-Features: AaiRm53Y--90UTdPusZ3GSxsJ9mfAyR5Ep7bZ167mRoXzoqFQv088VbupDUlZ3A
Message-ID: <CA+04=DZOG5B6uPRF=zPmMj3bQZXtWdpc1vjE3jKquJvFrB7ACA@mail.gmail.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: update new GRUB git repository and
 mailing list
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x629.google.com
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
Content-Type: multipart/mixed; boundary="===============3356813202269861693=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3356813202269861693==
Content-Type: multipart/alternative; boundary="000000000000f288d5064cd6fae4"

--000000000000f288d5064cd6fae4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Will this info be updated on the
https://www.gnu.org/software/grub/
 site?

Do you think this patch post will get the attention from all the key users
of Grub (like distribution maintainers, Buildroot, Yocto, etc.) to start
planning to update their build tools to point to a new place?

Will some pointer be left in place from the current Git and mailing list to
the new location, and archive of the current list for future reference?

Thanks,
Andrew

On Thu, Mar 12, 2026 at 12:31=E2=80=AFPM Leo Sandoval via Grub-devel <
grub-devel@gnu.org> wrote:

> We are announcing the new place where the GRUB repository [1] will be
> hosted
> and its corresponding mailing list [2]. The repository at freedesktop [1]
> would
> become soon the upstream repository, so new contributions will need to
> be done through merge-requests.
>
> The decision to migrate to a more modern repository system (freedesktop i=
s
> indeed a gitlab instance) is clear and based on several proposed
> options, freedesktop turned out to be the best option. More
> information about this migration is comming soon.
>
> [1] https://gitlab.freedesktop.org/gnu-grub/grub/
> [2]
> https://lists.freedesktop.org/postorius/lists/grub-devel.lists.freedeskto=
p.org/
>
> Signed-off-by: Marta Lewandowska <mlewando@redhat.com>
> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  MAINTAINERS | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index eeef70f42f..2d7dcc2073 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14,10 +14,9 @@ file to get more information how to properly report
> this kind of bugs to
>  the maintainers.
>
>  The GRUB development happens on the grub-devel mailing list [1]. The
> latest
> -GRUB source code is available at Savannah git repository [2].
> -
> -Users can ask for help on the help-grub mailing list [3].
> +GRUB source code is available at freedesktop git repository [2].
>
> +Users can also ask for help on the same grub-devel mailing list [1].
>
>  List of past GRUB maintainers and people who strongly contributed to the
> project
>
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> @@ -32,6 +31,5 @@ strongly contributed to the project:
>    - Yoshinori K. Okuji.
>
>
> -[1] https://lists.gnu.org/mailman/listinfo/grub-devel
> -[2]
> https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&view=3Dview+git+reposit=
ory
> -[3]
> <https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&view=3Dview+git+reposi=
tory-[3]>
> https://lists.gnu.org/mailman/listinfo/help-grub
> +[1]
> https://lists.freedesktop.org/postorius/lists/grub-devel.lists.freedeskto=
p.org/
> +[2] https://gitlab.freedesktop.org/gnu-grub/grub/
> --
> 2.52.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000f288d5064cd6fae4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Will this info be updated on the=C2=A0<div style=3D"font-=
size:inherit"><a href=3D"https://www.gnu.org/software/grub/" style=3D"font-=
size:inherit">https://www.gnu.org/software/grub/</a></div>=C2=A0site?</div>=
<div dir=3D"auto"><br></div><div dir=3D"auto">Do you think this patch post =
will get the attention from all the key users of Grub (like distribution ma=
intainers, Buildroot, Yocto, etc.) to start planning to update their build =
tools to point to a new place?</div><div dir=3D"auto"><br></div><div dir=3D=
"auto">Will some pointer be left in place from the current Git and mailing =
list to the new location, and archive of the current list for future refere=
nce?</div><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks,</div><div d=
ir=3D"auto">Andrew</div><div><br><div class=3D"gmail_quote gmail_quote_cont=
ainer"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Mar 12, 2026 at 12:31=
=E2=80=AFPM Leo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub-devel@gn=
u.org">grub-devel@gnu.org</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-lef=
t-style:solid;padding-left:1ex;border-left-color:rgb(204,204,204)">We are a=
nnouncing the new place where the GRUB repository [1] will be hosted<br>
and its corresponding mailing list [2]. The repository at freedesktop [1] w=
ould<br>
become soon the upstream repository, so new contributions will need to<br>
be done through merge-requests.<br>
<br>
The decision to migrate to a more modern repository system (freedesktop is<=
br>
indeed a gitlab instance) is clear and based on several proposed<br>
options, freedesktop turned out to be the best option. More<br>
information about this migration is comming soon.<br>
<br>
[1] <a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/" rel=3D"norefe=
rrer" target=3D"_blank">https://gitlab.freedesktop.org/gnu-grub/grub/</a><b=
r>
[2] <a href=3D"https://lists.freedesktop.org/postorius/lists/grub-devel.lis=
ts.freedesktop.org/" rel=3D"noreferrer" target=3D"_blank">https://lists.fre=
edesktop.org/postorius/lists/grub-devel.lists.freedesktop.org/</a><br>
<br>
Signed-off-by: Marta Lewandowska &lt;<a href=3D"mailto:mlewando@redhat.com"=
 target=3D"_blank">mlewando@redhat.com</a>&gt;<br>
Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" targ=
et=3D"_blank">lsandova@redhat.com</a>&gt;<br>
Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" =
target=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0MAINTAINERS | 10 ++++------<br>
=C2=A01 file changed, 4 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/MAINTAINERS b/MAINTAINERS<br>
index eeef70f42f..2d7dcc2073 100644<br>
--- a/MAINTAINERS<br>
+++ b/MAINTAINERS<br>
@@ -14,10 +14,9 @@ file to get more information how to properly report this=
 kind of bugs to<br>
=C2=A0the maintainers.<br>
<br>
=C2=A0The GRUB development happens on the grub-devel mailing list [1]. The =
latest<br>
-GRUB source code is available at Savannah git repository [2].<br>
-<br>
-Users can ask for help on the help-grub mailing list [3].<br>
+GRUB source code is available at freedesktop git repository [2].<br>
<br>
+Users can also ask for help on the same grub-devel mailing list [1].<br>
<br>
=C2=A0List of past GRUB maintainers and people who strongly contributed to =
the project<br>
=C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D<br>
@@ -32,6 +31,5 @@ strongly contributed to the project:<br>
=C2=A0 =C2=A0- Yoshinori K. Okuji.<br>
<br>
<br>
-[1] <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
-[2] <a href=3D"https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&amp;view=
=3Dview+git+repository-[3]" rel=3D"noreferrer" target=3D"_blank">https://gi=
t.savannah.gnu.org/gitweb/?p=3Dgrub.git&amp;view=3Dview+git+repository<br>
-[3]</a> <a href=3D"https://lists.gnu.org/mailman/listinfo/help-grub" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/he=
lp-grub</a><br>
+[1] <a href=3D"https://lists.freedesktop.org/postorius/lists/grub-devel.li=
sts.freedesktop.org/" rel=3D"noreferrer" target=3D"_blank">https://lists.fr=
eedesktop.org/postorius/lists/grub-devel.lists.freedesktop.org/</a><br>
+[2] <a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/" rel=3D"noref=
errer" target=3D"_blank">https://gitlab.freedesktop.org/gnu-grub/grub/</a><=
br>
-- <br>
2.52.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--000000000000f288d5064cd6fae4--


--===============3356813202269861693==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3356813202269861693==--

