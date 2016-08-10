Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bXVne-0007Yp-85
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2016 11:52:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50584)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXVnb-0007WS-Eh
	for grub-devel@gnu.org; Wed, 10 Aug 2016 11:52:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXVnZ-0006Ih-6T
	for grub-devel@gnu.org; Wed, 10 Aug 2016 11:52:06 -0400
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:34947)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXVnY-0006IP-Re
	for grub-devel@gnu.org; Wed, 10 Aug 2016 11:52:05 -0400
Received: by mail-wm0-x241.google.com with SMTP id i5so10384450wmg.2
	for <grub-devel@gnu.org>; Wed, 10 Aug 2016 08:52:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=BbnpOC7sZZbTMBbxhT+buSFjecHmUk2IJyq2efOyoJk=;
	b=cKRjt/loIPzuQXOZxC/sKiHqr9FAsQhygazKRCD9J5ZQosu9aG1KRCOT5n9lH2ObXu
	E3OL6LbMJGPhpgEhg3jeqwCdRw7WihKSYicNs+lezOvF+0MjK6Npvl2un9IZYv5FCOYC
	kW6VzIcVovVt4hG5d7EcfEnjZipPL+DpXQe4hO8ih9oOaQmtha85OJWTm8IzV8LGJBmg
	Ynb7B4YMFpotog07wcy+3M4WkEG8aqLgNiQ9w1s0zKLhFIrKNBG54FtdElgbE1yXxsGe
	HwG/xr7bHwO7tJhEztwHZRljNaLufHvda+O+9XJyi2L9OOvnL9U8T4FDs6eYW7qyBorU
	9Pew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=BbnpOC7sZZbTMBbxhT+buSFjecHmUk2IJyq2efOyoJk=;
	b=k6WxmbTxKS0P8QSmZyF2IVDRS7a8eMG+uVDCe21oI5o+igYSJ1YmG0lKQKDXKWV2QW
	i/vWDyDxBsdNEKcJ/fWcjcwjfzhVI3Peqw0VDml6ArGIE5Eo8yNaQulhafvBSuuHgbMd
	/hgIABxVVGl1uPg+k4hNckGZ8CE/i1+TzAdliXeNy/R4DwlaN4c0aVkaKeISqVrwnX8y
	jfj22WJkgKSWLyfWXL0AcXVA8xg/7E+uPxB2CLgnq7Q3VB1FyTXjxOheWJciVLN4gbX2
	w16OeqoLliYQ+NbhRNlXqvpIMkA3p9xnn8dtqG06SS2qEOcZ222RiXe1tGJXAVgMhgXh
	oK4Q==
X-Gm-Message-State: AEkoouvp+/lopUu3no6y4IN6w75CM+ooZW/ItZdAdBlYQe9h96Lyk6ynOIjohWLh24nczkF+j/G+4CcHGLvX2A==
X-Received: by 10.28.206.8 with SMTP id e8mr3834313wmg.57.1470844324099; Wed,
	10 Aug 2016 08:52:04 -0700 (PDT)
MIME-Version: 1.0
References: <1470206088-16151-1-git-send-email-mchang@suse.com>
	<1470206088-16151-2-git-send-email-mchang@suse.com>
In-Reply-To: <1470206088-16151-2-git-send-email-mchang@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 10 Aug 2016 15:51:53 +0000
Message-ID: <CAEaD8JOxhuFMqwNKeWY6QqxT6cSaX1=vbR+fQyUUvdgimZgNaA@mail.gmail.com>
Subject: Re: [PATCH 1/8] misc: fix invalid character recongition in strto*l
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ken Lin <ken.lin@hpe.com>, Michael Chang <mchang@suse.com>
Content-Type: multipart/alternative; boundary=94eb2c19437e7556650539b9a171
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::241
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 10 Aug 2016 15:52:08 -0000

--94eb2c19437e7556650539b9a171
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Fixed, thank you for reporting. I also added a unit test for this. I didn't
use your solution and instead option for a more readable one

Le Wed, Aug 3, 2016 =C3=A0 8:36 AM, Michael Chang <mchang@suse.com> a =C3=
=A9crit :

> From: Aaron Miller <aaronmiller@fb.com>
>
> Would previously allow digits larger than the base and didn't check that
> subtracting the difference from 0-9 to lowercase letters for characters
> larger than 9 didn't result in a value lower than 9, which allowed the
> parses: ` =3D 9, _ =3D 8, ^ =3D 7, ] =3D 6, \ =3D 5, and [ =3D 4
> ---
>  grub-core/kern/misc.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index d1a54df..3a14d67 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -394,9 +394,13 @@ grub_strtoull (const char *str, char **end, int base=
)
>        if (digit > 9)
>         {
>           digit +=3D '0' - 'a' + 10;
> -         if (digit >=3D (unsigned long) base)
> +         /* digit <=3D 9 check is needed to keep chars larger than
> +            '9' but less than 'a' from being read as numbers */
> +         if (digit >=3D (unsigned long) base || digit <=3D 9)
>             break;
>         }
> +      if (digit >=3D (unsigned long) base)
> +       break;
>
>        found =3D 1;
>
> --
> 2.6.6
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c19437e7556650539b9a171
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Fixed, thank you for reporting. I also added a unit test f=
or this. I didn&#39;t use your solution and instead option for a more reada=
ble one</div><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0Wed, A=
ug 3, 2016 =C3=A0=C2=A08:36 AM, Michael Chang &lt;<a href=3D"mailto:mchang@=
suse.com">mchang@suse.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">From: Aaron Miller &lt;<a href=3D"mailto:aaronmiller@fb.=
com" target=3D"_blank">aaronmiller@fb.com</a>&gt;<br>
<br>
Would previously allow digits larger than the base and didn&#39;t check tha=
t<br>
subtracting the difference from 0-9 to lowercase letters for characters<br>
larger than 9 didn&#39;t result in a value lower than 9, which allowed the<=
br>
parses: ` =3D 9, _ =3D 8, ^ =3D 7, ] =3D 6, \ =3D 5, and [ =3D 4<br>
---<br>
=C2=A0grub-core/kern/misc.c | 6 +++++-<br>
=C2=A01 file changed, 5 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c<br>
index d1a54df..3a14d67 100644<br>
--- a/grub-core/kern/misc.c<br>
+++ b/grub-core/kern/misc.c<br>
@@ -394,9 +394,13 @@ grub_strtoull (const char *str, char **end, int base)<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (digit &gt; 9)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 digit +=3D &#39;0&#39; - &#39;a&#39; + 1=
0;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (digit &gt;=3D (unsigned long) base)<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* digit &lt;=3D 9 check is needed to ke=
ep chars larger than<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &#39;9&#39; but less than &#39;a=
&#39; from being read as numbers */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (digit &gt;=3D (unsigned long) base |=
| digit &lt;=3D 9)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 if (digit &gt;=3D (unsigned long) base)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0found =3D 1;<br>
<br>
--<br>
2.6.6<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c19437e7556650539b9a171--

