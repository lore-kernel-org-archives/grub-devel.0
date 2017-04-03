Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cuxqW-0003NW-V4
	for mharc-grub-devel@gnu.org; Mon, 03 Apr 2017 05:00:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55880)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cuxqP-0003N7-Sx
	for grub-devel@gnu.org; Mon, 03 Apr 2017 05:00:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cuxqO-0006Gu-DR
	for grub-devel@gnu.org; Mon, 03 Apr 2017 05:00:14 -0400
Received: from mail-yb0-x22a.google.com ([2607:f8b0:4002:c09::22a]:35007)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cuxqO-0006FZ-6m
	for grub-devel@gnu.org; Mon, 03 Apr 2017 05:00:12 -0400
Received: by mail-yb0-x22a.google.com with SMTP id f204so28467224ybc.2
	for <grub-devel@gnu.org>; Mon, 03 Apr 2017 02:00:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=TmCZlUZI4lmTxTs8OoqsuzYpRqJXg75xctDmPW5kDkA=;
	b=qyFN1OH6hXTtt4Ed3bjZzeNpGEV+lNWA0GJ3IITxQKr0EMmFijsyU/6nTChm4XrRmy
	I9tIcW4LWkneGWr+LiOZOwKHGz9/jXvLbt1ur9u3MJu5kYvCIAaBSNSdJFP5lWAlAI8O
	veyP9Z4Knp+1R9TqipxawOya02Qfff8Sqvysm4/QvdJCHOC+hJk5HVYYZpj77BmhvUjI
	TmbhVeVNjrHxDE9BitwdleV97nSky77vOgpshNDlG36+V28W4arcFrZc9gKSxhqG2tBq
	e31En14hfOfGY3y5N92YzVfVpb3s7EgO7P1Lq/FBfDqwYLfl27OlGnWpH3qeyv7akjMs
	8bzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=TmCZlUZI4lmTxTs8OoqsuzYpRqJXg75xctDmPW5kDkA=;
	b=ZSpc2jx4PgWfxMw5thHzs+x+t8yUIdfMBgJiLBt5aiecnH0i51+ay4w+MdVjZ/we+U
	d0pvxNZALCRnlM+Qdy6gaXSOQBFVDGrPXuYIPh24bxo3AVt5DxSudVAgTzeeYoz4O3y/
	VoHvG1ILf4h2SkkOnVMC+QRoSKpgCp9or70MNBxkbOQjK4dpxD+EwtrhzcyKo4S5v/S8
	RSxsXrwfuuhHrT6ANUxWQS5rayG2KKnIz1X/20OuYFohwTW6KKH/Kecunj9xKugeOdUd
	NB3VG8XomBnR7itssc0BXR8Ml706jUyLOpAL/g2Bpyfw5hAOkAjBCENi7jpWKQRBeqf5
	mvnQ==
X-Gm-Message-State: AFeK/H1sMr6yk/eWVW19nC3o7YcApZkZcBQ591GciCHwg2T+u/wf3gWgWFVkz8za6dw3lfCx5LtiAznjKsy//Q==
X-Received: by 10.129.74.11 with SMTP id x11mr12378892ywa.297.1491210009526;
	Mon, 03 Apr 2017 02:00:09 -0700 (PDT)
MIME-Version: 1.0
References: <1490978526-13303-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1490978526-13303-1-git-send-email-arvidjaar@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 03 Apr 2017 08:59:58 +0000
Message-ID: <CAEaD8JNmPeJKX4RekgjsSnLCpLUSYanQ7S2JB6huCCZhDA9rZw@mail.gmail.com>
Subject: Re: [PATCH] btrfs: avoid "used uninitialized" error with GCC7
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114d905ae7490c054c3f6253
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::22a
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
X-List-Received-Date: Mon, 03 Apr 2017 09:00:20 -0000

--001a114d905ae7490c054c3f6253
Content-Type: text/plain; charset=UTF-8

On Fri, Mar 31, 2017, 06:43 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> sblock was local and so considered new variable on every loop
> iteration.
>
> While on it, dynamically allocate buffer to reduce stack usage.
>
Looks good. Did you check all instances sizeof, so we don't have sizeof of
pointer?
Did you check return paths for free'ing on all of them?

>
>
> Closes: 50597
>
> ---
>  grub-core/fs/btrfs.c | 18 ++++++++++++------
>  1 file changed, 12 insertions(+), 6 deletions(-)
>
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index 9cffa91..99e81f9 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -229,24 +229,29 @@ read_sblock (grub_disk_t disk, struct
> grub_btrfs_superblock *sb)
>  {
>    unsigned i;
>    grub_err_t err = GRUB_ERR_NONE;
> +  struct grub_btrfs_superblock *sblock;
> +
> +  sblock = grub_malloc (sizeof (*sblock));
> +  if (sblock == NULL)
> +    return grub_errno;
> +
>    for (i = 0; i < ARRAY_SIZE (superblock_sectors); i++)
>      {
> -      struct grub_btrfs_superblock sblock;
>        /* Don't try additional superblocks beyond device size.  */
> -      if (i && (grub_le_to_cpu64 (sblock.this_device.size)
> +      if (i && (grub_le_to_cpu64 (sblock->this_device.size)
>                 >> GRUB_DISK_SECTOR_BITS) <= superblock_sectors[i])
>         break;
>        err = grub_disk_read (disk, superblock_sectors[i], 0,
> -                           sizeof (sblock), &sblock);
> +                           sizeof (*sblock), sblock);
>        if (err == GRUB_ERR_OUT_OF_RANGE)
>         break;
>
> -      if (grub_memcmp ((char *) sblock.signature, GRUB_BTRFS_SIGNATURE,
> +      if (grub_memcmp ((char *) sblock->signature, GRUB_BTRFS_SIGNATURE,
>                        sizeof (GRUB_BTRFS_SIGNATURE) - 1) != 0)
>         break;
> -      if (i == 0 || grub_le_to_cpu64 (sblock.generation)
> +      if (i == 0 || grub_le_to_cpu64 (sblock->generation)
>           > grub_le_to_cpu64 (sb->generation))
> -       grub_memcpy (sb, &sblock, sizeof (sblock));
> +       grub_memcpy (sb, sblock, sizeof (*sblock));
>      }
>
>    if ((err == GRUB_ERR_OUT_OF_RANGE || !err) && i == 0)
> @@ -255,6 +260,7 @@ read_sblock (grub_disk_t disk, struct
> grub_btrfs_superblock *sb)
>    if (err == GRUB_ERR_OUT_OF_RANGE)
>      grub_errno = err = GRUB_ERR_NONE;
>
> +  grub_free (sblock);
>    return err;
>  }
>
> --
> tg: (8014b7b..) bug/50597 (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114d905ae7490c054c3f6253
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Fri, Mar 31, 2017, 0=
6:43 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">sblock w=
as local and so considered new variable on every loop<br class=3D"gmail_msg=
">
iteration.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
While on it, dynamically allocate buffer to reduce stack usage.<br class=3D=
"gmail_msg"></blockquote></div><div>Looks good. Did you check all instances=
 sizeof, so we don&#39;t have sizeof of pointer?</div><div>Did you check re=
turn paths for free&#39;ing on all of them?</div><div class=3D"gmail_quote"=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">
<br><br class=3D"gmail_msg">
Closes: 50597<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
---<br class=3D"gmail_msg">
=C2=A0grub-core/fs/btrfs.c | 18 ++++++++++++------<br class=3D"gmail_msg">
=C2=A01 file changed, 12 insertions(+), 6 deletions(-)<br class=3D"gmail_ms=
g">
<br class=3D"gmail_msg">
diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c<br class=3D"gmail_=
msg">
index 9cffa91..99e81f9 100644<br class=3D"gmail_msg">
--- a/grub-core/fs/btrfs.c<br class=3D"gmail_msg">
+++ b/grub-core/fs/btrfs.c<br class=3D"gmail_msg">
@@ -229,24 +229,29 @@ read_sblock (grub_disk_t disk, struct grub_btrfs_supe=
rblock *sb)<br class=3D"gmail_msg">
=C2=A0{<br class=3D"gmail_msg">
=C2=A0 =C2=A0unsigned i;<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_err_t err =3D GRUB_ERR_NONE;<br class=3D"gmail_msg">
+=C2=A0 struct grub_btrfs_superblock *sblock;<br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
+=C2=A0 sblock =3D grub_malloc (sizeof (*sblock));<br class=3D"gmail_msg">
+=C2=A0 if (sblock =3D=3D NULL)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 return grub_errno;<br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
=C2=A0 =C2=A0for (i =3D 0; i &lt; ARRAY_SIZE (superblock_sectors); i++)<br =
class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 struct grub_btrfs_superblock sblock;<br class=3D"gmai=
l_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Don&#39;t try additional superblocks beyond d=
evice size.=C2=A0 */<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 if (i &amp;&amp; (grub_le_to_cpu64 (sblock.this_devic=
e.size)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 if (i &amp;&amp; (grub_le_to_cpu64 (sblock-&gt;this_d=
evice.size)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt;&gt; GRUB_DISK_=
SECTOR_BITS) &lt;=3D superblock_sectors[i])<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_disk_read (disk, superblock_sectors=
[i], 0,<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0sizeof (sblock), &amp;sblock);<br class=3D"gmail_ms=
g">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0sizeof (*sblock), sblock);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (err =3D=3D GRUB_ERR_OUT_OF_RANGE)<br class=
=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 if (grub_memcmp ((char *) sblock.signature, GRUB_BTRF=
S_SIGNATURE,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 if (grub_memcmp ((char *) sblock-&gt;signature, GRUB_=
BTRFS_SIGNATURE,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0sizeof (GRUB_BTRFS_SIGNATURE) - 1) !=3D 0)<br class=3D"gmail_msg"=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 if (i =3D=3D 0 || grub_le_to_cpu64 (sblock.generation=
)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 if (i =3D=3D 0 || grub_le_to_cpu64 (sblock-&gt;genera=
tion)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; grub_le_to_cpu64 (sb-&gt;generation=
))<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memcpy (sb, &amp;sblock, sizeof (sblock));=
<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memcpy (sb, sblock, sizeof (*sblock));<br =
class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0if ((err =3D=3D GRUB_ERR_OUT_OF_RANGE || !err) &amp;&amp; i =
=3D=3D 0)<br class=3D"gmail_msg">
@@ -255,6 +260,7 @@ read_sblock (grub_disk_t disk, struct grub_btrfs_superb=
lock *sb)<br class=3D"gmail_msg">
=C2=A0 =C2=A0if (err =3D=3D GRUB_ERR_OUT_OF_RANGE)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0grub_errno =3D err =3D GRUB_ERR_NONE;<br class=3D"gmail=
_msg">
<br class=3D"gmail_msg">
+=C2=A0 grub_free (sblock);<br class=3D"gmail_msg">
=C2=A0 =C2=A0return err;<br class=3D"gmail_msg">
=C2=A0}<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
tg: (8014b7b..) bug/50597 (depends on: master)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114d905ae7490c054c3f6253--

