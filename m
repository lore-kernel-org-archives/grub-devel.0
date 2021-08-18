Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mGOtg-0007Ji-3x
	for mharc-grub-devel@gnu.org; Wed, 18 Aug 2021 12:58:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45566)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1mGOte-0007HO-BS
 for grub-devel@gnu.org; Wed, 18 Aug 2021 12:58:34 -0400
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121]:56648)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1mGOtb-0002OM-Ka
 for grub-devel@gnu.org; Wed, 18 Aug 2021 12:58:34 -0400
Received: from mail-io1-f70.google.com (mail-io1-f70.google.com
 [209.85.166.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPS id 5BFE740670
 for <grub-devel@gnu.org>; Wed, 18 Aug 2021 16:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1629305906;
 bh=pGAwkTXwG7Kn24e/ZtOWt1zFpiI4Kl/o/fRMVxWXYB0=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=UOeC+Gv7LDy0IcFSyUTHOt/lSr15J1gRmxv8NMe6tBW/M8XVbCEVUmgHf2t6LmY01
 SaAOjeM+sN36kGtt6VXxkF/b2xEuBpE26dds5sV65JXipAuV53JDLw0eoYTkJTz6/G
 MW4o7NgozF1AnjRTo8rrAEe4m8oF6UF+ZCKpzIrDdBomKzLcgpb5wWusk13QG3qkC5
 mRlvUc6TB1GCdTjpxsve6lhlLQEnGIYMH1PrevZ+LP2nucs+canduGG3RfulejMpkb
 GQepnRRbv52JUU1hupkx6TyOob4VZRHMaarYrzvrED9taZODvTnM6ssQTftd4VW2P0
 YyH7zulHT+5Ew==
Received: by mail-io1-f70.google.com with SMTP id
 k6-20020a6b3c060000b0290568c2302268so1544346iob.16
 for <grub-devel@gnu.org>; Wed, 18 Aug 2021 09:58:26 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=pGAwkTXwG7Kn24e/ZtOWt1zFpiI4Kl/o/fRMVxWXYB0=;
 b=IaWw+DjUfpVgTXA3y0gXbpeqjrPaznSZaha0ndsftN2wRkEpxXkwRvk7OsEw0broY/
 25UW5+G0H71aVHOo1uxLfJE10D1qp40V85E5bhNaGK8PnzoloGnJgv41QZYylEPZHGF+
 xQnSLzN+T6uKEP8bF10zWgI2M2G5FfCQSmaxRJh+9+rfshp3DPqd2DQkbl8Ha7bDoPY+
 D6EeD1XHNrgfIOy4IDkjHIZmKVXsQ6II4jWrnzjSHYK3hmj8pyA9ZLu8l7D7k3Bu99p4
 tTethFrL5VKpd6GnxGO5gfBMVOqzF6/6NkDGnryoaFH0xnM0Uz3BwIZEphy6u0QnhXvt
 1xBg==
X-Gm-Message-State: AOAM532865zfkeoPMX235viaIyI7kbMNdjBjUaYqvHFo5YNfojr1jefg
 BEtIrF5eknRhYPetbQqB4vFjWNu5GcGKxL9LPwjBglzrw9a5usG98vFZK56BAAEBZrHV03CKauE
 /6K4f6g1XQhXuwNwLw9TtgKD4PkP/PD8wHPuzb0OYA0Sw
X-Received: by 2002:a05:6602:713:: with SMTP id
 f19mr8072239iox.140.1629305905204; 
 Wed, 18 Aug 2021 09:58:25 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzpZgPAVe6wlC4YcsKFcDUoOCgKEX3M5IWJnh9NSLBmuySUIt18D0i/VTv95RTAT5pyQ97G4NFUvx1mVG+NqgQ=
X-Received: by 2002:a05:6602:713:: with SMTP id
 f19mr8072227iox.140.1629305904982; 
 Wed, 18 Aug 2021 09:58:24 -0700 (PDT)
MIME-Version: 1.0
References: <20210806064508.4489-1-pvorel@suse.cz>
 <20210806064508.4489-2-pvorel@suse.cz>
In-Reply-To: <20210806064508.4489-2-pvorel@suse.cz>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Wed, 18 Aug 2021 17:58:14 +0100
Message-ID: <CADWks+b5X9Y64MN6k57K5Bq0NOtRAq3PYk7G-xXMao1e6PkaZQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] autogen.sh: Detect python
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Petr Vorel <pvorel@suse.cz>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary="000000000000b28bfb05c9d85788"
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Aug 2021 16:58:34 -0000

--000000000000b28bfb05c9d85788
Content-Type: text/plain; charset="UTF-8"

Personally I would just change it to "set PYTHON to python3 if not set" and
that's it.

Python2 is irrelevant.

On Fri, 6 Aug 2021, 07:45 Petr Vorel, <pvorel@suse.cz> wrote:

> It help to avoid error on distros which has only python3 binary:
> ./autogen.sh: line 20: python: command not found
>
> Using bash builtin 'command -v' to avoid requiring which as extra
> dependency (usable on containers).
>
> Keep the possibility to define PYTHON.
>
> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> ---
>  autogen.sh | 17 +++++++++++++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)
>
> diff --git a/autogen.sh b/autogen.sh
> index 31b0ced7e..46f9e1a6d 100755
> --- a/autogen.sh
> +++ b/autogen.sh
> @@ -7,8 +7,21 @@ if [ ! -e grub-core/lib/gnulib/stdlib.in.h ]; then
>    exit 1
>  fi
>
> -# Set ${PYTHON} to plain 'python' if not set already
> -: ${PYTHON:=python}
> +# Detect python
> +if [ -z "$PYTHON" ]; then
> +       for i in python python3 python2; do
> +               if command -v "$i" > /dev/null 2>&1; then
> +                       PYTHON="$i"
> +                       echo "Using $PYTHON" >&2
> +                       break
> +               fi
> +       done
> +
> +       if [ -z "$PYTHON" ]; then
> +               echo "python not found" >&2
> +               exit 1
> +       fi
> +fi
>
>  export LC_COLLATE=C
>  unset LC_ALL
> --
> 2.32.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b28bfb05c9d85788
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Personally I would just change it to &quot;set PYTHON to =
python3 if not set&quot; and that&#39;s it.<div dir=3D"auto"><br></div><div=
 dir=3D"auto">Python2 is irrelevant.</div></div><br><div class=3D"gmail_quo=
te"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, 6 Aug 2021, 07:45 Petr Vo=
rel, &lt;<a href=3D"mailto:pvorel@suse.cz">pvorel@suse.cz</a>&gt; wrote:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-=
left:1px #ccc solid;padding-left:1ex">It help to avoid error on distros whi=
ch has only python3 binary:<br>
./autogen.sh: line 20: python: command not found<br>
<br>
Using bash builtin &#39;command -v&#39; to avoid requiring which as extra<b=
r>
dependency (usable on containers).<br>
<br>
Keep the possibility to define PYTHON.<br>
<br>
Signed-off-by: Petr Vorel &lt;<a href=3D"mailto:pvorel@suse.cz" target=3D"_=
blank" rel=3D"noreferrer">pvorel@suse.cz</a>&gt;<br>
---<br>
=C2=A0autogen.sh | 17 +++++++++++++++--<br>
=C2=A01 file changed, 15 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/autogen.sh b/autogen.sh<br>
index 31b0ced7e..46f9e1a6d 100755<br>
--- a/autogen.sh<br>
+++ b/autogen.sh<br>
@@ -7,8 +7,21 @@ if [ ! -e grub-core/lib/gnulib/stdlib.in.h ]; then<br>
=C2=A0 =C2=A0exit 1<br>
=C2=A0fi<br>
<br>
-# Set ${PYTHON} to plain &#39;python&#39; if not set already<br>
-: ${PYTHON:=3Dpython}<br>
+# Detect python<br>
+if [ -z &quot;$PYTHON&quot; ]; then<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0for i in python python3 python2; do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if command -v &quot=
;$i&quot; &gt; /dev/null 2&gt;&amp;1; then<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0PYTHON=3D&quot;$i&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0echo &quot;Using $PYTHON&quot; &gt;&amp;2<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0break<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fi<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0done<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if [ -z &quot;$PYTHON&quot; ]; then<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;python n=
ot found&quot; &gt;&amp;2<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0exit 1<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0fi<br>
+fi<br>
<br>
=C2=A0export LC_COLLATE=3DC<br>
=C2=A0unset LC_ALL<br>
-- <br>
2.32.0<br>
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

--000000000000b28bfb05c9d85788--

