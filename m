Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlbP4-0008MB-9D
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 11:54:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60510)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1hlbP1-0008J8-SG
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:54:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1hlbP0-0003il-H5
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:54:35 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:46743)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hlbP0-0003ha-5u
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:54:34 -0400
Received: by mail-ed1-x543.google.com with SMTP id d4so6290059edr.13
 for <grub-devel@gnu.org>; Thu, 11 Jul 2019 08:54:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=8GKrT0QBE3A9g0CubIJM9MxwPbbXAVDbU9Z8sI7Abn8=;
 b=KP98w6y11yJiPNLdwwlcYo3qv+YzHgZ5mZca2ysEj2kDuCt1W9R6xRnwiDW+q1XiO5
 LtwkbHPsr85Ag9grRygtuRmeCsgoXNUijtwMOUx0HpJGwEUodEqMQrn9uzQg7C8Zw4N+
 T+QJBUj7mEXEukTfo6K6bnMdAOm508fltigEpvTrOTrupKDPzXV7h2pA4IKxdQXDRVdS
 K7Xa32U1fp7wOCPBl97zowVUwITj2rhreTxZFw4jVnXVhapgehhXgv4S4d77+B4hvkux
 cvHmFcmFNtfnoyBc0DQlyGZR/65tK5OicCA/o3XV0jP1fsOjF5W51fmdv2Z2ktCtbGtM
 ay7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=8GKrT0QBE3A9g0CubIJM9MxwPbbXAVDbU9Z8sI7Abn8=;
 b=P8RNPhY2Z40gwlzd60KdeL4utSn0geiPLWWlytmNhFRGITA8xl9E25uPchhA7LSYMn
 WCLP6vJTMirj97VQZcKO+Vb0VvD76UhyaW/NQaFyulHuPb1W1JxMK8u7zk+my6xX81Va
 9BSh49EKOVBLiHL3vBXhooIo1ILyNv8d6sAozbaBGQpX4+GFSgYq1cEirgd7cG3pJNM8
 ZA4Pxak5BFNK3dFYF+tXv03M/GpqMzw8LbI4IhyJPbEnmpjqCcRdLqgQUM+N4XAK0Qnx
 xc8Rp1yTb1ZB8qI5/GFvfHKk4H9CC57PKL4Z+0j84DKQET2vSUyaWZhT6qlcX1QYy6HU
 GwxQ==
X-Gm-Message-State: APjAAAU4er3Bd2DHT+RjuCta47IYd6jKgctzhqdSCw7qQsAQndDJVmXa
 IQbImpkMl77SiJ682T+aBY8HF3wD4dHG2OT+3wRPHb+8
X-Google-Smtp-Source: APXvYqz2eKA224c4oe6nViawzOxaUYiaL53JC72B+rZCRFZTfUC369XUMrldbzm5AkBLinhvapq/uAKRx0cbiLqE3P0=
X-Received: by 2002:a17:906:7c8d:: with SMTP id
 w13mr3796553ejo.264.1562860472579; 
 Thu, 11 Jul 2019 08:54:32 -0700 (PDT)
MIME-Version: 1.0
References: <20190604113916.31758-1-leif.lindholm@linaro.org>
In-Reply-To: <20190604113916.31758-1-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 11 Jul 2019 17:54:20 +0200
Message-ID: <CAEaD8JNpgcn_7P4cKtyi53rvecZ3GRGixSS4dFwhnJsqeAw2=A@mail.gmail.com>
Subject: Re: [PATCH] configure: disable arm movw/movt relocations for GCC
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000004d3958058d69cffc"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::543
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
X-List-Received-Date: Thu, 11 Jul 2019 15:54:37 -0000

--0000000000004d3958058d69cffc
Content-Type: text/plain; charset="UTF-8"

LGTM

On Tue, 4 Jun 2019, 13:40 Leif Lindholm, <leif.lindholm@linaro.org> wrote:

> When building for arm, we already disable movw/movt relocations for clang,
> since they are incompatible with PE.
>
> When building with bare metal GCC toolchains (like the one used in the
> travis ci scripts), we end up with these relocations again. So add an
> additional test for the '-mword-relocations' flag used by GCC.
>
> Reported-by: Alexander Graf <agraf@csgraf.de>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>
> Note: unless this is added before the travis-ci set, the arm ci build
> will fail when enabled.
>
> ---
>
>  configure.ac | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/configure.ac b/configure.ac
> index 08b518fcc..e7725a546 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1198,7 +1198,8 @@ if test "x$target_cpu" = xarm; then
>    AC_CACHE_CHECK([for options to disable movt and movw],
> grub_cv_target_cc_mno_movt, [
>      grub_cv_target_cc_mno_movt=no
>      for cand in "-mno-movt" \
> -               "-mllvm -arm-use-movt=0"; do
> +               "-mllvm -arm-use-movt=0" \
> +               "-mword-relocations"; do
>        if test x"$grub_cv_target_cc_mno_movt" != xno ; then
>          break
>        fi
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000004d3958058d69cffc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">LGTM</div><br><div class=3D"gmail_quote"><div dir=3D"ltr"=
 class=3D"gmail_attr">On Tue, 4 Jun 2019, 13:40 Leif Lindholm, &lt;<a href=
=3D"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt; wrote=
:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex">When building for arm, we already=
 disable movw/movt relocations for clang,<br>
since they are incompatible with PE.<br>
<br>
When building with bare metal GCC toolchains (like the one used in the<br>
travis ci scripts), we end up with these relocations again. So add an<br>
additional test for the &#39;-mword-relocations&#39; flag used by GCC.<br>
<br>
Reported-by: Alexander Graf &lt;<a href=3D"mailto:agraf@csgraf.de" target=
=3D"_blank" rel=3D"noreferrer">agraf@csgraf.de</a>&gt;<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank" rel=3D"noreferrer">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
<br>
Note: unless this is added before the travis-ci set, the arm ci build<br>
will fail when enabled.<br>
<br>
---<br>
<br>
=C2=A0<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a> | 3 ++-<br>
=C2=A01 file changed, 2 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" =
target=3D"_blank">configure.ac</a> b/<a href=3D"http://configure.ac" rel=3D=
"noreferrer noreferrer" target=3D"_blank">configure.ac</a><br>
index 08b518fcc..e7725a546 100644<br>
--- a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a><br>
+++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a><br>
@@ -1198,7 +1198,8 @@ if test &quot;x$target_cpu&quot; =3D xarm; then<br>
=C2=A0 =C2=A0AC_CACHE_CHECK([for options to disable movt and movw], grub_cv=
_target_cc_mno_movt, [<br>
=C2=A0 =C2=A0 =C2=A0grub_cv_target_cc_mno_movt=3Dno<br>
=C2=A0 =C2=A0 =C2=A0for cand in &quot;-mno-movt&quot; \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;-mllvm -arm-u=
se-movt=3D0&quot;; do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;-mllvm -arm-u=
se-movt=3D0&quot; \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;-mword-reloca=
tions&quot;; do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if test x&quot;$grub_cv_target_cc_mno_movt&quot;=
 !=3D xno ; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0fi<br>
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

--0000000000004d3958058d69cffc--

