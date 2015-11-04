Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZtwL0-0006Gj-8k
	for mharc-grub-devel@gnu.org; Wed, 04 Nov 2015 06:34:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36335)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtwKt-0006GR-TI
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:34:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtwKs-0005m0-Kh
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:34:39 -0500
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:38569)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtwKs-0005lj-Bi
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:34:38 -0500
Received: by wicll6 with SMTP id ll6so30043433wic.1
	for <grub-devel@gnu.org>; Wed, 04 Nov 2015 03:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=B8ncBdPne4e7ZJ66lJiwIqHiFj6YPC7AMHi7uNjrlrk=;
	b=xOyytDqlNIi2SAdTnh4ET9iOtqznWZZ0eaOLG6GcfFn3Nqp2/dEolTcSCD9sHtBuyx
	mTFkZ8mCP41aT31fskZn17iKunpITr5PTX/5J2gUfyb8jeCyu+ldtIn6J+a+3OGc8ZbO
	qsCf6XZ0kJ6r/4E4p1hYZTXlEAxftAhVMkZ4qZhXFZWa3iO+NLxcor4XsRzI/EQZEIAL
	Ax1lQFGt41IpZstwCjHVk/B+/waYVzJ54ngr/CffzVwO68yo6wwGmRK2E7G9ER6wjYBJ
	iMnJ7eLNa5GTYzzH9ail1ASeGNXwxajGGNSC+E3DdJAdx57iVPM7FLe+kFlicdL/oz3y
	9A4A==
MIME-Version: 1.0
X-Received: by 10.194.116.100 with SMTP id jv4mr1234365wjb.67.1446636877896;
	Wed, 04 Nov 2015 03:34:37 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 03:34:37 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 03:34:37 -0800 (PST)
In-Reply-To: <1442599722-29899-1-git-send-email-arvidjaar@gmail.com>
References: <NeKxEDn+XBwvdbqqBiQhSysUtD+GShojRNeZEa2p+r2DbDO2w@mail.gmail.com>
	<1442599722-29899-1-git-send-email-arvidjaar@gmail.com>
Date: Wed, 4 Nov 2015 12:34:37 +0100
Message-ID: <CAEaD8JOKaUgsyX7y9Std1i_efr0uVn3yQpgEjmxfYAxKhH=jeg@mail.gmail.com>
Subject: Re: [PATCH] file: ignore host disk in blocklist check
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1130d26a39e4be0523b565a0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::231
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
X-List-Received-Date: Wed, 04 Nov 2015 11:34:44 -0000

--001a1130d26a39e4be0523b565a0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 18 sept. 2015 8:09 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9=
crit :
>
> It cannot work anyway because host disk cannot be read. This fixes hostfs
access
> on native Windows build where filenames start with '\' or do not have
initial
> separator at all (d:\foo).
>
> Issue was observed when running grub-fstest on Windows. On UNIX image
name is
> canonicalized to always start with `/' so this was not noticed.
>
> This has side effect of allowing relative path names on host, but this
already
> was the case with `ls' command, so it just extends it to all commands.
>
> Reported-By: Arch Stack <archstacker@gmail.com>
> Also-By: Arch Stack <archstacker@gmail.com>
>
> ---
>  grub-core/kern/file.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/file.c b/grub-core/kern/file.c
> index 24da12b..3367485 100644
> --- a/grub-core/kern/file.c
> +++ b/grub-core/kern/file.c
> @@ -89,7 +89,11 @@ grub_file_open (const char *name)
>
>    file->device =3D device;
>
> -  if (device->disk && file_name[0] !=3D '/')
> +  if (device->disk && file_name[0] !=3D '/'
> +#if defined(GRUB_UTIL) || defined(GRUB_MACHINE_EMU)
> +      && grub_strcmp (device->disk->name, "host")
> +#endif
I don't particularly like this code but have no better idea. So go ahead,
just add a comment why it's needed
> +     )
>      /* This is a block list.  */
>      file->fs =3D &grub_fs_blocklist;
>    else
> --
> tg: (c93d3e6..) u/hostfs-windows (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a1130d26a39e4be0523b565a0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A018 sept. 2015 8:09 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"=
mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:=
<br>
&gt;<br>
&gt; It cannot work anyway because host disk cannot be read. This fixes hos=
tfs access<br>
&gt; on native Windows build where filenames start with &#39;\&#39; or do n=
ot have initial<br>
&gt; separator at all (d:\foo).<br>
&gt;<br>
&gt; Issue was observed when running grub-fstest on Windows. On UNIX image =
name is<br>
&gt; canonicalized to always start with `/&#39; so this was not noticed.<br=
>
&gt;<br>
&gt; This has side effect of allowing relative path names on host, but this=
 already<br>
&gt; was the case with `ls&#39; command, so it just extends it to all comma=
nds.<br>
&gt;<br>
&gt; Reported-By: Arch Stack &lt;<a href=3D"mailto:archstacker@gmail.com">a=
rchstacker@gmail.com</a>&gt;<br>
&gt; Also-By: Arch Stack &lt;<a href=3D"mailto:archstacker@gmail.com">archs=
tacker@gmail.com</a>&gt;<br>
&gt;<br>
&gt; ---<br>
&gt; =C2=A0grub-core/kern/file.c | 6 +++++-<br>
&gt; =C2=A01 file changed, 5 insertions(+), 1 deletion(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/kern/file.c b/grub-core/kern/file.c<br>
&gt; index 24da12b..3367485 100644<br>
&gt; --- a/grub-core/kern/file.c<br>
&gt; +++ b/grub-core/kern/file.c<br>
&gt; @@ -89,7 +89,11 @@ grub_file_open (const char *name)<br>
&gt;<br>
&gt; =C2=A0 =C2=A0file-&gt;device =3D device;<br>
&gt;<br>
&gt; -=C2=A0 if (device-&gt;disk &amp;&amp; file_name[0] !=3D &#39;/&#39;)<=
br>
&gt; +=C2=A0 if (device-&gt;disk &amp;&amp; file_name[0] !=3D &#39;/&#39;<b=
r>
&gt; +#if defined(GRUB_UTIL) || defined(GRUB_MACHINE_EMU)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 &amp;&amp; grub_strcmp (device-&gt;disk-&gt;name=
, &quot;host&quot;)<br>
&gt; +#endif<br>
I don&#39;t particularly like this code but have no better idea. So go ahea=
d, just add a comment why it&#39;s needed<br>
&gt; +=C2=A0 =C2=A0 =C2=A0)<br>
&gt; =C2=A0 =C2=A0 =C2=A0/* This is a block list.=C2=A0 */<br>
&gt; =C2=A0 =C2=A0 =C2=A0file-&gt;fs =3D &amp;grub_fs_blocklist;<br>
&gt; =C2=A0 =C2=A0else<br>
&gt; --<br>
&gt; tg: (c93d3e6..) u/hostfs-windows (depends on: master)<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a1130d26a39e4be0523b565a0--

