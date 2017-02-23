Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cgtpQ-0003CX-NM
	for mharc-grub-devel@gnu.org; Thu, 23 Feb 2017 08:53:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56070)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cgtpN-0003CP-KT
	for grub-devel@gnu.org; Thu, 23 Feb 2017 08:53:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cgtpL-0006p2-Oz
	for grub-devel@gnu.org; Thu, 23 Feb 2017 08:53:01 -0500
Received: from mail-vk0-x241.google.com ([2607:f8b0:400c:c05::241]:33394)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>)
	id 1cgtpL-0006or-Hn; Thu, 23 Feb 2017 08:52:59 -0500
Received: by mail-vk0-x241.google.com with SMTP id t8so2571547vke.0;
	Thu, 23 Feb 2017 05:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=dDD/U/WX3Ftw0U1u/zoInfwM5VJdjw9oxK15yrHHnRs=;
	b=jSqO4IJj2lOpubUDsSsCzLc3tDbsWc47cVcmdKtHAsnNXxOVOFjjK5JobwP8u6cdW6
	B+zpAxi8m0KU9NHweojeSPWC5hSy1bks0VBPFg7uBUA/OJXg+EsdpUzofypnkUyyj5A3
	l0H/Azdr0PB6AXcfaiTude1/7ZYQw7Wzxbe8JIa4cwtocLDfenFShpvkEu7BqaBVtwbG
	mASIW+sfHExj6MPwYlIqHhY8mQHw3tin5o/kjfeM0MqUA+lz2NOK7AKe0W8UhokzIzLx
	ijkoPE8Z+lwHgk/zBJ2AE7UZADIZLGKegp/UXGJHL/jVVhjXyB88f+dMHzA0T3OHwo9m
	Ug5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=dDD/U/WX3Ftw0U1u/zoInfwM5VJdjw9oxK15yrHHnRs=;
	b=JTa08hxJmQxeyFOgoTpz+7NkBBD1SbY8cwD5Vrch8oUOk4O7LJsuHmABiyIDvckOZ0
	3FG8N+3ZxNQkpLsL4l8oZgLw2pgi5iQqoE96dppqtiVOcAyRjbj3mPdZMJ8TSDQgpjcO
	cGrFdVtCRUvoYz7OttQyfHkcR4ndU6F4Lsj2rGrUWZcy8jMgBXbNxbwaOd7xP7a+0PzI
	5LZLqvDbeI3vSZhPyonXbvxiY9tgQSpTZDjk1/a2Rbd6jF8hepsELpbmhP1Hl3e7Ta0+
	bvDoEqYYumhIYYUvG4cBPX0WfIw5wo1WjBK4ww8jnI1ExxKvnC8jRHkAK0AoR3GszVUj
	RPeQ==
X-Gm-Message-State: AMke39mIMAWIyvRk+WtNUaBk2jy+zAmTWvE6KZDAyeBYieLOKcdPHLR013rs8CfGJBtmhk7mdAkYPJtX4/frQg==
X-Received: by 10.31.83.66 with SMTP id h63mr18947451vkb.72.1487857977181;
	Thu, 23 Feb 2017 05:52:57 -0800 (PST)
MIME-Version: 1.0
References: <9b1cfa75-4908-a49f-6186-981ea98ed115@gmail.com>
	<1487405803-2360-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1487405803-2360-1-git-send-email-arvidjaar@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 23 Feb 2017 13:52:46 +0000
Message-ID: <CAEaD8JOqQ9JWXG80jKoE28+fPuf8y4JAGsbCes-gxwU39rMfgQ@mail.gmail.com>
Subject: Re: [PATCH] squash4: fix handling of fragments and sparse files
To: Andrei Borzenkov <arvidjaar@gmail.com>, grub-devel@gnu.org
Cc: bug-grub@gnu.org, carlo@endlessm.com
Content-Type: multipart/alternative; boundary=001a114e5a5434ca39054932ee93
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::241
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
X-List-Received-Date: Thu, 23 Feb 2017 13:53:03 -0000

--001a114e5a5434ca39054932ee93
Content-Type: text/plain; charset=UTF-8

On Sat, Feb 18, 2017, 10:17 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 1. Do not assume block list and fragment are mutually exclusive. Squash
> can pack file tail as fragment (unless -no-fragments is specified); so
> check read offset and read either from block list or from fragments as
> appropriate.
>
> 2. Support sparse files with zero blocks.
>
> 3. Fix fragment read - frag.offset is absolute fragment position,
> not offset relative to ino.chunk.
>
Go ahead.

>
> Reported and tested by Carlo Caione <carlo@endlessm.com>
>
> ---
>
> @Vladimir: we need regression tests for both of these cases. We could real
> small
> files only by accident - block list was zero, so it appeared to work.
>
How do you create those files reliably? Feel free to add any files to
grub-fs-tester. Feel free to commit without tests, we can add tests later.

>
> @Carlo, please test. I'm surprised it worked for you even without
> fragments as
> your file is sparse and grub immediately choked on the first zero block.
>
>  grub-core/fs/squash4.c | 55
> +++++++++++++++++++++++++++++++++-----------------
>  1 file changed, 36 insertions(+), 19 deletions(-)
>
> diff --git a/grub-core/fs/squash4.c b/grub-core/fs/squash4.c
> index b97b344..deee71a 100644
> --- a/grub-core/fs/squash4.c
> +++ b/grub-core/fs/squash4.c
> @@ -823,7 +823,12 @@ direct_read (struct grub_squash_data *data,
>        curread = data->blksz - boff;
>        if (curread > len)
>         curread = len;
> -      if (!(ino->block_sizes[i]
> +      if (!ino->block_sizes[i])
> +       {
> +         /* Sparse block */
> +         grub_memset (buf, '\0', curread);
> +       }
> +      else if (!(ino->block_sizes[i]
>             & grub_cpu_to_le32_compile_time (SQUASH_BLOCK_UNCOMPRESSED)))
>         {
>           char *block;
> @@ -873,36 +878,57 @@ direct_read (struct grub_squash_data *data,
>
>
>  static grub_ssize_t
> -grub_squash_read_data (struct grub_squash_data *data,
> -                      struct grub_squash_cache_inode *ino,
> -                      grub_off_t off, char *buf, grub_size_t len)
> +grub_squash_read (grub_file_t file, char *buf, grub_size_t len)
>  {
> +  struct grub_squash_data *data = file->data;
> +  struct grub_squash_cache_inode *ino = &data->ino;
> +  grub_off_t off = file->offset;
>    grub_err_t err;
>    grub_uint64_t a = 0, b;
>    grub_uint32_t fragment = 0;
>    int compressed = 0;
>    struct grub_squash_frag_desc frag;
> +  grub_off_t blk_len;
> +  grub_uint64_t mask = grub_le_to_cpu32 (data->sb.block_size) - 1;
> +  grub_size_t orig_len = len;
>
>    switch (ino->ino.type)
>      {
>      case grub_cpu_to_le16_compile_time (SQUASH_TYPE_LONG_REGULAR):
> -      a = grub_le_to_cpu64 (ino->ino.long_file.chunk);
>        fragment = grub_le_to_cpu32 (ino->ino.long_file.fragment);
>        break;
>      case grub_cpu_to_le16_compile_time (SQUASH_TYPE_REGULAR):
> -      a = grub_le_to_cpu32 (ino->ino.file.chunk);
>        fragment = grub_le_to_cpu32 (ino->ino.file.fragment);
>        break;
>      }
>
> -  if (fragment == 0xffffffff)
> -    return direct_read (data, ino, off, buf, len);
> +  /* Squash may pack file tail as fragment. So read initial part directly
> and
> +     get tail from fragments */
> +  blk_len  = fragment == 0xffffffff ? file->size : file->size & ~mask;
> +  if (off < blk_len)
> +    {
> +      grub_size_t read_len = blk_len - off;
> +      grub_ssize_t res;
> +
> +      if (read_len > len)
> +       read_len = len;
> +      res = direct_read (data, ino, off, buf, read_len);
> +      if ((grub_size_t) res != read_len)
> +       return -1; /* FIXME: is short read possible here? */
> +      len -= read_len;
> +      if (!len)
> +       return read_len;
> +      buf += read_len;
> +      off = 0;
> +    }
> +  else
> +    off -= blk_len;
>
>    err = read_chunk (data, &frag, sizeof (frag),
>                     data->fragments, sizeof (frag) * fragment);
>    if (err)
>      return -1;
> -  a += grub_le_to_cpu64 (frag.offset);
> +  a = grub_le_to_cpu64 (frag.offset);
>    compressed = !(frag.size & grub_cpu_to_le32_compile_time
> (SQUASH_BLOCK_UNCOMPRESSED));
>    if (ino->ino.type == grub_cpu_to_le16_compile_time
> (SQUASH_TYPE_LONG_REGULAR))
>      b = grub_le_to_cpu32 (ino->ino.long_file.offset) + off;
> @@ -943,16 +969,7 @@ grub_squash_read_data (struct grub_squash_data *data,
>        if (err)
>         return -1;
>      }
> -  return len;
> -}
> -
> -static grub_ssize_t
> -grub_squash_read (grub_file_t file, char *buf, grub_size_t len)
> -{
> -  struct grub_squash_data *data = file->data;
> -
> -  return grub_squash_read_data (data, &data->ino,
> -                               file->offset, buf, len);
> +  return orig_len;
>  }
>
>  static grub_err_t
> --
> tg: (2fb8cd2..) u/squash-tail-fragment (depends on: master)
>
> _______________________________________________
> Bug-grub mailing list
> Bug-grub@gnu.org
> https://lists.gnu.org/mailman/listinfo/bug-grub
>

--001a114e5a5434ca39054932ee93
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, Feb 18, 2017, 1=
0:17 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">1. Do no=
t assume block list and fragment are mutually exclusive. Squash<br class=3D=
"gmail_msg">
can pack file tail as fragment (unless -no-fragments is specified); so<br c=
lass=3D"gmail_msg">
check read offset and read either from block list or from fragments as<br c=
lass=3D"gmail_msg">
appropriate.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
2. Support sparse files with zero blocks.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
3. Fix fragment read - frag.offset is absolute fragment position,<br class=
=3D"gmail_msg">
not offset relative to ino.chunk.<br class=3D"gmail_msg"></blockquote></div=
><div>Go ahead.</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex">
<br class=3D"gmail_msg">
Reported and tested by Carlo Caione &lt;<a href=3D"mailto:carlo@endlessm.co=
m" class=3D"gmail_msg" target=3D"_blank">carlo@endlessm.com</a>&gt;<br clas=
s=3D"gmail_msg">
<br class=3D"gmail_msg">
---<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
@Vladimir: we need regression tests for both of these cases. We could real =
small<br class=3D"gmail_msg">
files only by accident - block list was zero, so it appeared to work.<br cl=
ass=3D"gmail_msg"></blockquote></div><div>How do you create those files rel=
iably? Feel free to add any files to grub-fs-tester. Feel free to commit wi=
thout tests, we can add tests later.</div><div class=3D"gmail_quote"><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex">
<br class=3D"gmail_msg">
@Carlo, please test. I&#39;m surprised it worked for you even without fragm=
ents as<br class=3D"gmail_msg">
your file is sparse and grub immediately choked on the first zero block.<br=
 class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0grub-core/fs/squash4.c | 55 +++++++++++++++++++++++++++++++++--------=
---------<br class=3D"gmail_msg">
=C2=A01 file changed, 36 insertions(+), 19 deletions(-)<br class=3D"gmail_m=
sg">
<br class=3D"gmail_msg">
diff --git a/grub-core/fs/squash4.c b/grub-core/fs/squash4.c<br class=3D"gm=
ail_msg">
index b97b344..deee71a 100644<br class=3D"gmail_msg">
--- a/grub-core/fs/squash4.c<br class=3D"gmail_msg">
+++ b/grub-core/fs/squash4.c<br class=3D"gmail_msg">
@@ -823,7 +823,12 @@ direct_read (struct grub_squash_data *data,<br class=
=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0curread =3D data-&gt;blksz - boff;<br class=3D"g=
mail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (curread &gt; len)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 curread =3D len;<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 if (!(ino-&gt;block_sizes[i]<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 if (!ino-&gt;block_sizes[i])<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Sparse block */<br class=3D"gmail_msg=
">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memset (buf, &#39;\0&#39;, curread)=
;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 else if (!(ino-&gt;block_sizes[i]<br class=3D"gmail_m=
sg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp; grub_cpu_to_le32_compile_ti=
me (SQUASH_BLOCK_UNCOMPRESSED)))<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char *block;<br class=3D"gmail_msg">
@@ -873,36 +878,57 @@ direct_read (struct grub_squash_data *data,<br class=
=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0static grub_ssize_t<br class=3D"gmail_msg">
-grub_squash_read_data (struct grub_squash_data *data,<br class=3D"gmail_ms=
g">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 struct grub_squash_cache_inode *ino,<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_off_t off, char *buf, grub_size_t len)<br class=3D"gmail_msg">
+grub_squash_read (grub_file_t file, char *buf, grub_size_t len)<br class=
=3D"gmail_msg">
=C2=A0{<br class=3D"gmail_msg">
+=C2=A0 struct grub_squash_data *data =3D file-&gt;data;<br class=3D"gmail_=
msg">
+=C2=A0 struct grub_squash_cache_inode *ino =3D &amp;data-&gt;ino;<br class=
=3D"gmail_msg">
+=C2=A0 grub_off_t off =3D file-&gt;offset;<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_err_t err;<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_uint64_t a =3D 0, b;<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_uint32_t fragment =3D 0;<br class=3D"gmail_msg">
=C2=A0 =C2=A0int compressed =3D 0;<br class=3D"gmail_msg">
=C2=A0 =C2=A0struct grub_squash_frag_desc frag;<br class=3D"gmail_msg">
+=C2=A0 grub_off_t blk_len;<br class=3D"gmail_msg">
+=C2=A0 grub_uint64_t mask =3D grub_le_to_cpu32 (data-&gt;sb.block_size) - =
1;<br class=3D"gmail_msg">
+=C2=A0 grub_size_t orig_len =3D len;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0switch (ino-&gt;ino.type)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case grub_cpu_to_le16_compile_time (SQUASH_TYPE_LONG_RE=
GULAR):<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 a =3D grub_le_to_cpu64 (ino-&gt;ino.long_file.chunk);=
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0fragment =3D grub_le_to_cpu32 (ino-&gt;ino.long_=
file.fragment);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case grub_cpu_to_le16_compile_time (SQUASH_TYPE_REGULAR=
):<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 a =3D grub_le_to_cpu32 (ino-&gt;ino.file.chunk);<br c=
lass=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0fragment =3D grub_le_to_cpu32 (ino-&gt;ino.file.=
fragment);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
-=C2=A0 if (fragment =3D=3D 0xffffffff)<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 return direct_read (data, ino, off, buf, len);<br class=3D"g=
mail_msg">
+=C2=A0 /* Squash may pack file tail as fragment. So read initial part dire=
ctly and<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0get tail from fragments */<br class=3D"gmail_msg">
+=C2=A0 blk_len=C2=A0 =3D fragment =3D=3D 0xffffffff ? file-&gt;size : file=
-&gt;size &amp; ~mask;<br class=3D"gmail_msg">
+=C2=A0 if (off &lt; blk_len)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 {<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 grub_size_t read_len =3D blk_len - off;<br class=3D"g=
mail_msg">
+=C2=A0 =C2=A0 =C2=A0 grub_ssize_t res;<br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 if (read_len &gt; len)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0read_len =3D len;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 res =3D direct_read (data, ino, off, buf, read_len);<=
br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 if ((grub_size_t) res !=3D read_len)<br class=3D"gmai=
l_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return -1; /* FIXME: is short read possible her=
e? */<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 len -=3D read_len;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 if (!len)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return read_len;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 buf +=3D read_len;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 off =3D 0;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 }<br class=3D"gmail_msg">
+=C2=A0 else<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 off -=3D blk_len;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0err =3D read_chunk (data, &amp;frag, sizeof (frag),<br class=
=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 data-=
&gt;fragments, sizeof (frag) * fragment);<br class=3D"gmail_msg">
=C2=A0 =C2=A0if (err)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0return -1;<br class=3D"gmail_msg">
-=C2=A0 a +=3D grub_le_to_cpu64 (frag.offset);<br class=3D"gmail_msg">
+=C2=A0 a =3D grub_le_to_cpu64 (frag.offset);<br class=3D"gmail_msg">
=C2=A0 =C2=A0compressed =3D !(frag.size &amp; grub_cpu_to_le32_compile_time=
 (SQUASH_BLOCK_UNCOMPRESSED));<br class=3D"gmail_msg">
=C2=A0 =C2=A0if (ino-&gt;ino.type =3D=3D grub_cpu_to_le16_compile_time (SQU=
ASH_TYPE_LONG_REGULAR))<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0b =3D grub_le_to_cpu32 (ino-&gt;ino.long_file.offset) +=
 off;<br class=3D"gmail_msg">
@@ -943,16 +969,7 @@ grub_squash_read_data (struct grub_squash_data *data,<=
br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return -1;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
-=C2=A0 return len;<br class=3D"gmail_msg">
-}<br class=3D"gmail_msg">
-<br class=3D"gmail_msg">
-static grub_ssize_t<br class=3D"gmail_msg">
-grub_squash_read (grub_file_t file, char *buf, grub_size_t len)<br class=
=3D"gmail_msg">
-{<br class=3D"gmail_msg">
-=C2=A0 struct grub_squash_data *data =3D file-&gt;data;<br class=3D"gmail_=
msg">
-<br class=3D"gmail_msg">
-=C2=A0 return grub_squash_read_data (data, &amp;data-&gt;ino,<br class=3D"=
gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file-&gt;offset, buf, len);<br class=
=3D"gmail_msg">
+=C2=A0 return orig_len;<br class=3D"gmail_msg">
=C2=A0}<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0static grub_err_t<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
tg: (2fb8cd2..) u/squash-tail-fragment (depends on: master)<br class=3D"gma=
il_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Bug-grub mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Bug-grub@gnu.org" class=3D"gmail_msg" target=3D"_blank">B=
ug-grub@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/bug-grub" rel=3D"noreferr=
er" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/lis=
tinfo/bug-grub</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114e5a5434ca39054932ee93--

