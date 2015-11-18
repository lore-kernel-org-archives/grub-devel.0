Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zz80C-0008Ce-IW
	for mharc-grub-devel@gnu.org; Wed, 18 Nov 2015 14:02:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36443)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zz80A-0008CB-2x
	for grub-devel@gnu.org; Wed, 18 Nov 2015 14:02:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zz808-0005Aa-Sl
	for grub-devel@gnu.org; Wed, 18 Nov 2015 14:02:42 -0500
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:34772)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zz808-0005AU-Mc
	for grub-devel@gnu.org; Wed, 18 Nov 2015 14:02:40 -0500
Received: by wmvv187 with SMTP id v187so293665548wmv.1
	for <grub-devel@gnu.org>; Wed, 18 Nov 2015 11:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=NCx84vPyTm7A/jSOioIijKwrn5toCh3ZMlD2cWsh3Us=;
	b=tGtAGLQQHuAIB/H69pw4CWx4PyjRPnvTbw739XQIYtNNqhL+0/YkcMr7UCvWd3s9Ag
	lRL+TC2odFLJIt+3qOTltDFDl01pz2VSm5UIDas4HCv9GzQ6VfiRQ6B0wZLagS52Fss6
	iw4KhIo6EnsUkOb+oLu6hhq8clJu/Zo8IwT7nVslSAHmNQC5RAW45VxVletjqkttbm6s
	UOai48kzueG7HB/xZp8W4YW3lshps0m4oqxrIe9uANeHVOSsJahih+GtI9Z5e/tDiM5p
	iGWFaLJHt/PQav8g/0zdbbw2K13Kyut+0XbG1pzRkZzenNs58GAXMKwo45ELlTWFPwGW
	pkmQ==
MIME-Version: 1.0
X-Received: by 10.194.6.226 with SMTP id e2mr4182196wja.109.1447873358676;
	Wed, 18 Nov 2015 11:02:38 -0800 (PST)
Received: by 10.27.30.149 with HTTP; Wed, 18 Nov 2015 11:02:38 -0800 (PST)
Received: by 10.27.30.149 with HTTP; Wed, 18 Nov 2015 11:02:38 -0800 (PST)
In-Reply-To: <1447872667-4652-1-git-send-email-arvidjaar@gmail.com>
References: <1447872667-4652-1-git-send-email-arvidjaar@gmail.com>
Date: Wed, 18 Nov 2015 20:02:38 +0100
Message-ID: <CAEaD8JP9DBeoE+8oesnvC2m5P-WVwWX_9T1jLNoTCLytW_ozrg@mail.gmail.com>
Subject: Re: [PATCH] unix: do not close stdin in grub_passwd_get
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b5d354e3948b10524d549cd
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Wed, 18 Nov 2015 19:02:43 -0000

--047d7b5d354e3948b10524d549cd
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead.
Le 18 nov. 2015 7:52 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9c=
rit :

> This makes it impossible to read from stdin without controlling tty:
>
> 10:/mnt # echo -e passwd\\npasswd | setsid ./grub-mkpasswd-pbkdf2
> Enter password:
> Reenter password: ./grub-mkpasswd-pbkdf2: error: failure to read password=
.
> 10:/mnt
>
> ---
>
> Is there anything I missed and we *want* to close stdin under some
> conditions?
>
>  grub-core/osdep/unix/password.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/osdep/unix/password.c
> b/grub-core/osdep/unix/password.c
> index 4b9507b..9996b24 100644
> --- a/grub-core/osdep/unix/password.c
> +++ b/grub-core/osdep/unix/password.c
> @@ -54,7 +54,8 @@ grub_password_get (char buf[], unsigned buf_size)
>    grub_memset (buf, 0, buf_size);
>    if (!fgets (buf, buf_size, stdin))
>      {
> -      fclose (in);
> +      if (in !=3D stdin)
> +       fclose (in);
>        return 0;
>      }
>    ptr =3D buf + strlen (buf) - 1;
> @@ -67,7 +68,8 @@ grub_password_get (char buf[], unsigned buf_size)
>    grub_xputs ("\n");
>    grub_refresh ();
>
> -  fclose (in);
> +  if (in !=3D stdin)
> +    fclose (in);
>
>    return 1;
>  }
> --
> tg: (50d6f38..) bnc/954519 (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b5d354e3948b10524d549cd
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p>Go ahead. </p><div class=3D"gmail_quote">Le=C2=A018 nov. 2015 7:52 PM, &=
quot;Andrei Borzenkov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvi=
djaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">This makes it impossible to read from stdin without=
 controlling tty:<br>
<br>
10:/mnt # echo -e passwd\\npasswd | setsid ./grub-mkpasswd-pbkdf2<br>
Enter password:<br>
Reenter password: ./grub-mkpasswd-pbkdf2: error: failure to read password.<=
br>
10:/mnt<br>
<br>
---<br>
<br>
Is there anything I missed and we *want* to close stdin under some conditio=
ns?<br>
<br>
=C2=A0grub-core/osdep/unix/password.c | 6 ++++--<br>
=C2=A01 file changed, 4 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/grub-core/osdep/unix/password.c b/grub-core/osdep/unix/passwor=
d.c<br>
index 4b9507b..9996b24 100644<br>
--- a/grub-core/osdep/unix/password.c<br>
+++ b/grub-core/osdep/unix/password.c<br>
@@ -54,7 +54,8 @@ grub_password_get (char buf[], unsigned buf_size)<br>
=C2=A0 =C2=A0grub_memset (buf, 0, buf_size);<br>
=C2=A0 =C2=A0if (!fgets (buf, buf_size, stdin))<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 fclose (in);<br>
+=C2=A0 =C2=A0 =C2=A0 if (in !=3D stdin)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0fclose (in);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0ptr =3D buf + strlen (buf) - 1;<br>
@@ -67,7 +68,8 @@ grub_password_get (char buf[], unsigned buf_size)<br>
=C2=A0 =C2=A0grub_xputs (&quot;\n&quot;);<br>
=C2=A0 =C2=A0grub_refresh ();<br>
<br>
-=C2=A0 fclose (in);<br>
+=C2=A0 if (in !=3D stdin)<br>
+=C2=A0 =C2=A0 fclose (in);<br>
<br>
=C2=A0 =C2=A0return 1;<br>
=C2=A0}<br>
--<br>
tg: (50d6f38..) bnc/954519 (depends on: master)<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--047d7b5d354e3948b10524d549cd--

