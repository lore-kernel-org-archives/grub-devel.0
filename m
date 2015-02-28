Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YRlrq-0003DW-1N
	for mharc-grub-devel@gnu.org; Sat, 28 Feb 2015 13:11:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58277)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRlrn-00039O-3D
	for grub-devel@gnu.org; Sat, 28 Feb 2015 13:11:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRlrl-0007np-K1
	for grub-devel@gnu.org; Sat, 28 Feb 2015 13:11:54 -0500
Received: from mail-we0-x231.google.com ([2a00:1450:400c:c03::231]:43011)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRlrl-0007nB-9b
	for grub-devel@gnu.org; Sat, 28 Feb 2015 13:11:53 -0500
Received: by wesu56 with SMTP id u56so25983269wes.10
	for <grub-devel@gnu.org>; Sat, 28 Feb 2015 10:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=aqVW18FrDXamHmNV4oKez8Ndw7A9U51bDlKme+7OhKY=;
	b=E1Ps+MrhoaTY12edbOmrgDD9Vym8spwdRhwLRidFKi+RXccWY/+5Zr7ionUp3satm7
	F4FIiI8E4JJLcypNrnxWcc1p+fNF1D9ZuOxRD6hjRhLQlYTyFg2fDXzjv4T70aLyoOpV
	aW52EnPNLXrUxFBTNYsJgtz5QmYcLVLnjFlEUAQrX0sgwq50E6AOM+t6X3bFK5jewlEH
	Kr1933DLik4xm7jSbvJUcgm9ZKF/RI1Cv2rgsDuf68lj0KS4QNcV7uVS2pqWVIzpfY/M
	TIhqz5UpCKAHwam/PkVTqpPoLOcHCZmJ3ZFXCaxIZgEK97m2PT+EMV6aU+zwbzTiMyS+
	XQZg==
MIME-Version: 1.0
X-Received: by 10.194.108.162 with SMTP id hl2mr39759758wjb.81.1425147111838; 
	Sat, 28 Feb 2015 10:11:51 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Sat, 28 Feb 2015 10:11:51 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Sat, 28 Feb 2015 10:11:51 -0800 (PST)
In-Reply-To: <20150228204536.2e6b197f@opensuse.site>
References: <20150228204536.2e6b197f@opensuse.site>
Date: Sat, 28 Feb 2015 19:11:51 +0100
Message-ID: <CAEaD8JOUnOoohQ=AroSTbkdA_nVdHjW+nODPb9kLTB7yOdTtOw@mail.gmail.com>
Subject: Re: normal does not load if there was an error processing embedded
	config
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0102f2125a9c32051029eb0c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 28 Feb 2015 18:11:56 -0000

--089e0102f2125a9c32051029eb0c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Could you use grub-print-error rather than just resetting error? And we
should do it after every command in embedded config
Le 2015-02-28 6:45 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cri=
t :

> Resetting grub_errno to GRUB_ERR_NONE before loading normal does allow
> it to proceed.
>
> At this point I'm not sure what is the correct behavior. Either
> explicitly check for error and simply do not even try to automatically
> jump into normal (it is still possible to load it manually) or reset
> grub_errno and ignore.
>
> The problem was exposed by someone trying to build minimal possible
> image using grub-mkrescue and so omitting most partition modules. This
> resulted in insmod for partition modules failure in embedded config.
>
> I still tend to think the following patch matches current behavior - we
> do not abort processing embedded config on error either. Alternative
> would be to check and abort processing as soon as error is encountered.
>
>
>
> From: Andrei Borzenkov <arvidjaar@gmail.com>
> Subject: [PATCH] kernel: reset grub_errno before loading normal
>
> If last command in embedded config set grub_errno, loading of
> normal fails. As we do not really check for any errors during
> processing of embedded config and cannot handle error that happened
> in the middle of it, just ignore error and hope for best.
>
> ---
>  grub-core/kern/main.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c
> index 9cad0c4..2e46e2c 100644
> --- a/grub-core/kern/main.c
> +++ b/grub-core/kern/main.c
> @@ -304,6 +304,8 @@ grub_main (void)
>
>    if (load_config)
>      grub_parser_execute (load_config);
> +  /* Reset error, otherwise loading of normal fails */
> +  grub_errno =3D GRUB_ERR_NONE;
>
>    grub_boot_time ("After execution of embedded config. Attempt to go to
> normal mode");
>
> --
> tg: (018f79d..) u/reset-error-before-normal (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0102f2125a9c32051029eb0c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Could you use grub-print-error rather than just resetting er=
ror? And we should do it after every command in embedded config</p>
<div class=3D"gmail_quote">Le 2015-02-28 6:45 PM, &quot;Andrei Borzenkov&qu=
ot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; =
a =C3=A9crit :<br type=3D"attribution"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Reset=
ting grub_errno to GRUB_ERR_NONE before loading normal does allow<br>
it to proceed.<br>
<br>
At this point I&#39;m not sure what is the correct behavior. Either<br>
explicitly check for error and simply do not even try to automatically<br>
jump into normal (it is still possible to load it manually) or reset<br>
grub_errno and ignore.<br>
<br>
The problem was exposed by someone trying to build minimal possible<br>
image using grub-mkrescue and so omitting most partition modules. This<br>
resulted in insmod for partition modules failure in embedded config.<br>
<br>
I still tend to think the following patch matches current behavior - we<br>
do not abort processing embedded config on error either. Alternative<br>
would be to check and abort processing as soon as error is encountered.<br>
<br>
<br>
<br>
From: Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar=
@gmail.com</a>&gt;<br>
Subject: [PATCH] kernel: reset grub_errno before loading normal<br>
<br>
If last command in embedded config set grub_errno, loading of<br>
normal fails. As we do not really check for any errors during<br>
processing of embedded config and cannot handle error that happened<br>
in the middle of it, just ignore error and hope for best.<br>
<br>
---<br>
=C2=A0grub-core/kern/main.c | 2 ++<br>
=C2=A01 file changed, 2 insertions(+)<br>
<br>
diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c<br>
index 9cad0c4..2e46e2c 100644<br>
--- a/grub-core/kern/main.c<br>
+++ b/grub-core/kern/main.c<br>
@@ -304,6 +304,8 @@ grub_main (void)<br>
<br>
=C2=A0 =C2=A0if (load_config)<br>
=C2=A0 =C2=A0 =C2=A0grub_parser_execute (load_config);<br>
+=C2=A0 /* Reset error, otherwise loading of normal fails */<br>
+=C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
<br>
=C2=A0 =C2=A0grub_boot_time (&quot;After execution of embedded config. Atte=
mpt to go to normal mode&quot;);<br>
<br>
--<br>
tg: (018f79d..) u/reset-error-before-normal (depends on: master)<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--089e0102f2125a9c32051029eb0c--

