Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZdHjG-000744-Ol
	for mharc-grub-devel@gnu.org; Sat, 19 Sep 2015 08:58:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45432)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <archstacker@gmail.com>) id 1ZdHjD-00072B-9w
	for grub-devel@gnu.org; Sat, 19 Sep 2015 08:58:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <archstacker@gmail.com>) id 1ZdHjC-00008a-5C
	for grub-devel@gnu.org; Sat, 19 Sep 2015 08:58:55 -0400
Received: from mail-wi0-x234.google.com ([2a00:1450:400c:c05::234]:33859)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <archstacker@gmail.com>) id 1ZdHjB-00008T-U9
	for grub-devel@gnu.org; Sat, 19 Sep 2015 08:58:54 -0400
Received: by wicfx3 with SMTP id fx3so93704167wic.1
	for <grub-devel@gnu.org>; Sat, 19 Sep 2015 05:58:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=DaXkVqx+IL+XYU8Bjmsfh8CiHUxxDi6JkJh0jHzVrME=;
	b=eoGOBnJc9Ecb5cNSxVKnychoxqtke1kZlZS746wLPtIsrvo/FTUsl8sjIiUuTQ7Jng
	THNCHJl/28PoE+oM3b9XcCnKMcWnArIAWl0wxxuYPA6UTZDEiFqKBw2N3qtC+ePsSJm4
	aBEpiyT3FVFBp2Du7Tmr53XOdvUO1JF7KtB/V/VpfSv89QbEYcu+y5JJHz7XYcDb/MTx
	UjQtTlAwiiLnGqANz+lva5LJD2eG/tjjk5QRInSSOaCJ+A7x5QjZ0H21FCsVnTe7jsH7
	y4YTay2Nj4sXLw4ilyem44OkHvp1K5rAGl28/A7ReI59l1kfcGQlDc7Hfos8+ftKVmWs
	VAmA==
MIME-Version: 1.0
X-Received: by 10.194.58.40 with SMTP id n8mr14781218wjq.134.1442667532867;
	Sat, 19 Sep 2015 05:58:52 -0700 (PDT)
Received: by 10.27.45.72 with HTTP; Sat, 19 Sep 2015 05:58:52 -0700 (PDT)
In-Reply-To: <1442599722-29899-1-git-send-email-arvidjaar@gmail.com>
References: <NeKxEDn+XBwvdbqqBiQhSysUtD+GShojRNeZEa2p+r2DbDO2w@mail.gmail.com>
	<1442599722-29899-1-git-send-email-arvidjaar@gmail.com>
Date: Sat, 19 Sep 2015 20:58:52 +0800
Message-ID: <CANeKxEBz9p=R7K7+5jHtSSBhdv0nG7EOp03u+96qma7SdfKjUg@mail.gmail.com>
Subject: Re: [PATCH] file: ignore host disk in blocklist check
From: Arch Stack <archstacker@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=047d7ba96dfed35f98052019355f
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::234
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sat, 19 Sep 2015 12:58:56 -0000

--047d7ba96dfed35f98052019355f
Content-Type: text/plain; charset=UTF-8

It works!
Thank you!

On Sat, Sep 19, 2015 at 2:08 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> It cannot work anyway because host disk cannot be read. This fixes hostfs
> access
> on native Windows build where filenames start with '\' or do not have
> initial
> separator at all (d:\foo).
>
> Issue was observed when running grub-fstest on Windows. On UNIX image name
> is
> canonicalized to always start with `/' so this was not noticed.
>
> This has side effect of allowing relative path names on host, but this
> already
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
>    file->device = device;
>
> -  if (device->disk && file_name[0] != '/')
> +  if (device->disk && file_name[0] != '/'
> +#if defined(GRUB_UTIL) || defined(GRUB_MACHINE_EMU)
> +      && grub_strcmp (device->disk->name, "host")
> +#endif
> +     )
>      /* This is a block list.  */
>      file->fs = &grub_fs_blocklist;
>    else
> --
> tg: (c93d3e6..) u/hostfs-windows (depends on: master)
>

--047d7ba96dfed35f98052019355f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>It works!<br></div>Thank you!<br><div><div class=3D"g=
mail_extra"><br><div class=3D"gmail_quote">On Sat, Sep 19, 2015 at 2:08 AM,=
 Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.c=
om" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<br><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc s=
olid;padding-left:1ex">It cannot work anyway because host disk cannot be re=
ad. This fixes hostfs access<br>
on native Windows build where filenames start with &#39;\&#39; or do not ha=
ve initial<br>
separator at all (d:\foo).<br>
<br>
Issue was observed when running grub-fstest on Windows. On UNIX image name =
is<br>
canonicalized to always start with `/&#39; so this was not noticed.<br>
<br>
This has side effect of allowing relative path names on host, but this alre=
ady<br>
was the case with `ls&#39; command, so it just extends it to all commands.<=
br>
<br>
Reported-By: Arch Stack &lt;<a href=3D"mailto:archstacker@gmail.com">archst=
acker@gmail.com</a>&gt;<br>
Also-By: Arch Stack &lt;<a href=3D"mailto:archstacker@gmail.com">archstacke=
r@gmail.com</a>&gt;<br>
<br>
---<br>
=C2=A0grub-core/kern/file.c | 6 +++++-<br>
=C2=A01 file changed, 5 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/kern/file.c b/grub-core/kern/file.c<br>
index 24da12b..3367485 100644<br>
--- a/grub-core/kern/file.c<br>
+++ b/grub-core/kern/file.c<br>
@@ -89,7 +89,11 @@ grub_file_open (const char *name)<br>
<br>
=C2=A0 =C2=A0file-&gt;device =3D device;<br>
<br>
-=C2=A0 if (device-&gt;disk &amp;&amp; file_name[0] !=3D &#39;/&#39;)<br>
+=C2=A0 if (device-&gt;disk &amp;&amp; file_name[0] !=3D &#39;/&#39;<br>
+#if defined(GRUB_UTIL) || defined(GRUB_MACHINE_EMU)<br>
+=C2=A0 =C2=A0 =C2=A0 &amp;&amp; grub_strcmp (device-&gt;disk-&gt;name, &qu=
ot;host&quot;)<br>
+#endif<br>
+=C2=A0 =C2=A0 =C2=A0)<br>
=C2=A0 =C2=A0 =C2=A0/* This is a block list.=C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0file-&gt;fs =3D &amp;grub_fs_blocklist;<br>
=C2=A0 =C2=A0else<br>
<span class=3D"HOEnZb"><font color=3D"#888888">--<br>
tg: (c93d3e6..) u/hostfs-windows (depends on: master)<br>
</font></span></blockquote></div><br></div></div></div>

--047d7ba96dfed35f98052019355f--

