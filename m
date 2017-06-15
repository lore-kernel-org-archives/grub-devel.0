Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dLShk-0002AF-Iy
	for mharc-grub-devel@gnu.org; Thu, 15 Jun 2017 07:12:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46360)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dLShi-00027v-2i
	for grub-devel@gnu.org; Thu, 15 Jun 2017 07:12:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dLShg-0005gI-EV
	for grub-devel@gnu.org; Thu, 15 Jun 2017 07:12:46 -0400
Received: from mail-yb0-x22a.google.com ([2607:f8b0:4002:c09::22a]:36214)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dLShg-0005g4-8P
	for grub-devel@gnu.org; Thu, 15 Jun 2017 07:12:44 -0400
Received: by mail-yb0-x22a.google.com with SMTP id t7so3059738yba.3
	for <grub-devel@gnu.org>; Thu, 15 Jun 2017 04:12:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=DMr6fbFs87kylgT9rv+wNxR3ZrL3fJu9Fk0JcS1nhr0=;
	b=V151ZEDW+McyE9du3/EruXJEPEJhSeqvTwubIp5Y5YdCz6/G9QW+t96iIm2Tvdw+Fg
	YimQlgHPG9Gt+fhnkkDpwn+jBk2TncI0ZBzwHdIhiYemEFyNOrt1pKzHbImHYZkHNe3W
	mY7W3PQfmpLn2+8DvVTuCBClbpStzoNuFj/ECPE/OL05vjD5GwEf+JP6fqAXJlpWICQF
	hEOVSYfsbVcFDfrhkA6kmKGCrzslWYixAJL2dYmH6TJitTjmGrfqc8Rz9VedenM4rHI2
	xa3zF+wY6ZMsBOGmdYjrCE83T3FwLlYOFf7iPgw3ZG+MN0dj92ShnPvNOhzNVA/LXS6a
	PfWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=DMr6fbFs87kylgT9rv+wNxR3ZrL3fJu9Fk0JcS1nhr0=;
	b=ljTwKnms0gKdWZGiP9lunXbFXO+tP2yd5fV7PmQ4IJ/xVANxhod7jLROA9UxrGjR5Z
	IdDE9xRs7w7T/pIaIh4eqwp537Kd5Sn5ODVZXc0J/Lr6j5hzmXH0TQuvW215n4dEwzIQ
	1xxBPmDwL6KtQIyXOtBmKdF9t2b49+qY7XfaMQ/WM4YSrxeRc+i7ICT/HxC53Nh/M3dj
	zeOu0aI3AEjH9DXqwFwgY1tvbApO03OnhQi5540mbYnqPCqi+8Vz5DxtrsyiBPaJUfH5
	KTLOxnz094Nk75vEjQRUkWZg51pP30VGouUDbsRsIriatdOXRzHp2svj8sDzp7FErFZK
	E7Cw==
X-Gm-Message-State: AKS2vOzuSvMcOB2buNOc90AHhdrNmzCim68UcvLQcqZKtLcnDt5Ud8fg
	gyNejLMaP7MPl73sfTOtZ87JjRwAh7dY
X-Received: by 10.37.234.77 with SMTP id o13mr4167644ybe.61.1497525163399;
	Thu, 15 Jun 2017 04:12:43 -0700 (PDT)
MIME-Version: 1.0
References: <20170615053635.1756-1-ebiggers3@gmail.com>
In-Reply-To: <20170615053635.1756-1-ebiggers3@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 15 Jun 2017 11:12:32 +0000
Message-ID: <CAEaD8JM4Ou5MoLQrL9s0HQYD=zCF9ajJFx18JdP54YhX5r00cw@mail.gmail.com>
Subject: Re: [PATCH] ext2: support EXT4_FEATURE_INCOMPAT_ENCRYPT
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Eric Biggers <ebiggers@google.com>
Content-Type: multipart/alternative; boundary="f403045da35c6831c00551fdbfed"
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
X-List-Received-Date: Thu, 15 Jun 2017 11:12:48 -0000

--f403045da35c6831c00551fdbfed
Content-Type: text/plain; charset="UTF-8"

Good. Thank you for doing this. Please don't mark obscure error messages
for translation (N_). In this patch no string needs translation. Would it
also be possible to add some tests?

On Thu, Jun 15, 2017, 07:41 Eric Biggers <ebiggers3@gmail.com> wrote:

> From: Eric Biggers <ebiggers@google.com>
>
> Allow GRUB to mount ext2/3/4 filesystems that have the encryption
> feature.  On such a filesystem, inodes may have EXT4_ENCRYPT_FLAG set.
> For a regular file, this means its contents are encrypted; for a
> directory, this means the filenames in its directory entries are
> encrypted; and for a symlink, this means its target is encrypted.  Since
> GRUB cannot decrypt encrypted contents or filenames, just issue an error
> if it would need to do so.  This is sufficient to allow unencrypted boot
> files to co-exist with encrypted files elsewhere on the filesystem.
>
> (Note that encrypted regular files and symlinks will not normally be
> encountered outside an encrypted directory; however, it's possible via
> hard links, so they still need to be handled.)
>
> Tested by booting from an ext4 /boot partition on which I had run
> 'tune2fs -O encrypt'.  I also verified that the expected error messages
> are printed when trying to access encrypted directories, files, and
> symlinks from the GRUB command line.
>
> Signed-off-by: Eric Biggers <ebiggers@google.com>
> ---
>  grub-core/fs/ext2.c | 23 ++++++++++++++++++++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/ext2.c b/grub-core/fs/ext2.c
> index cdce63bcc..51ccf0066 100644
> --- a/grub-core/fs/ext2.c
> +++ b/grub-core/fs/ext2.c
> @@ -102,6 +102,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  #define EXT4_FEATURE_INCOMPAT_64BIT            0x0080
>  #define EXT4_FEATURE_INCOMPAT_MMP              0x0100
>  #define EXT4_FEATURE_INCOMPAT_FLEX_BG          0x0200
> +#define EXT4_FEATURE_INCOMPAT_ENCRYPT          0x10000
>
>  /* The set of back-incompatible features this driver DOES support. Add
> (OR)
>   * flags here as the related features are implemented into the driver.  */
> @@ -109,7 +110,8 @@ GRUB_MOD_LICENSE ("GPLv3+");
>                                         | EXT4_FEATURE_INCOMPAT_EXTENTS  \
>                                         | EXT4_FEATURE_INCOMPAT_FLEX_BG \
>                                         | EXT2_FEATURE_INCOMPAT_META_BG \
> -                                       | EXT4_FEATURE_INCOMPAT_64BIT)
> +                                       | EXT4_FEATURE_INCOMPAT_64BIT \
> +                                       | EXT4_FEATURE_INCOMPAT_ENCRYPT)
>  /* List of rationales for the ignored "incompatible" features:
>   * needs_recovery: Not really back-incompatible - was added as such to
> forbid
>   *                 ext2 drivers from mounting an ext3 volume with a dirty
> @@ -138,6 +140,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  #define EXT3_JOURNAL_FLAG_DELETED      4
>  #define EXT3_JOURNAL_FLAG_LAST_TAG     8
>
> +#define EXT4_ENCRYPT_FLAG              0x800
>  #define EXT4_EXTENTS_FLAG              0x80000
>
>  /* The ext2 superblock.  */
> @@ -706,6 +709,12 @@ grub_ext2_read_symlink (grub_fshelp_node_t node)
>        grub_ext2_read_inode (diro->data, diro->ino, &diro->inode);
>        if (grub_errno)
>         return 0;
> +
> +      if (diro->inode.flags & grub_cpu_to_le32_compile_time
> (EXT4_ENCRYPT_FLAG))
> +       {
> +         grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, N_("symlink is
> encrypted"));
> +         return 0;
> +       }
>      }
>
>    symlink = grub_malloc (grub_le_to_cpu32 (diro->inode.size) + 1);
> @@ -749,6 +758,12 @@ grub_ext2_iterate_dir (grub_fshelp_node_t dir,
>         return 0;
>      }
>
> +  if (diro->inode.flags & grub_cpu_to_le32_compile_time
> (EXT4_ENCRYPT_FLAG))
> +    {
> +      grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, N_("directory is
> encrypted"));
> +      return 0;
> +    }
> +
>    /* Search the file.  */
>    while (fpos < grub_le_to_cpu32 (diro->inode.size))
>      {
> @@ -859,6 +874,12 @@ grub_ext2_open (struct grub_file *file, const char
> *name)
>         goto fail;
>      }
>
> +  if (fdiro->inode.flags & grub_cpu_to_le32_compile_time
> (EXT4_ENCRYPT_FLAG))
> +    {
> +      err = grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, N_("file is
> encrypted"));
> +      goto fail;
> +    }
> +
>    grub_memcpy (data->inode, &fdiro->inode, sizeof (struct
> grub_ext2_inode));
>    grub_free (fdiro);
>
> --
> 2.13.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f403045da35c6831c00551fdbfed
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Good. Thank you for doing this. Please don&#39;t mark obscur=
e error messages for translation (N_). In this patch no string needs transl=
ation. Would it also be possible to add some tests?</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Jun 15, 2017, 07:41=
 Eric Biggers &lt;<a href=3D"mailto:ebiggers3@gmail.com">ebiggers3@gmail.co=
m</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Eric Biggers=
 &lt;<a href=3D"mailto:ebiggers@google.com" target=3D"_blank">ebiggers@goog=
le.com</a>&gt;<br>
<br>
Allow GRUB to mount ext2/3/4 filesystems that have the encryption<br>
feature.=C2=A0 On such a filesystem, inodes may have EXT4_ENCRYPT_FLAG set.=
<br>
For a regular file, this means its contents are encrypted; for a<br>
directory, this means the filenames in its directory entries are<br>
encrypted; and for a symlink, this means its target is encrypted.=C2=A0 Sin=
ce<br>
GRUB cannot decrypt encrypted contents or filenames, just issue an error<br=
>
if it would need to do so.=C2=A0 This is sufficient to allow unencrypted bo=
ot<br>
files to co-exist with encrypted files elsewhere on the filesystem.<br>
<br>
(Note that encrypted regular files and symlinks will not normally be<br>
encountered outside an encrypted directory; however, it&#39;s possible via<=
br>
hard links, so they still need to be handled.)<br>
<br>
Tested by booting from an ext4 /boot partition on which I had run<br>
&#39;tune2fs -O encrypt&#39;.=C2=A0 I also verified that the expected error=
 messages<br>
are printed when trying to access encrypted directories, files, and<br>
symlinks from the GRUB command line.<br>
<br>
Signed-off-by: Eric Biggers &lt;<a href=3D"mailto:ebiggers@google.com" targ=
et=3D"_blank">ebiggers@google.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/ext2.c | 23 ++++++++++++++++++++++-<br>
=C2=A01 file changed, 22 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/ext2.c b/grub-core/fs/ext2.c<br>
index cdce63bcc..51ccf0066 100644<br>
--- a/grub-core/fs/ext2.c<br>
+++ b/grub-core/fs/ext2.c<br>
@@ -102,6 +102,7 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
=C2=A0#define EXT4_FEATURE_INCOMPAT_64BIT=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 0x0080<br>
=C2=A0#define EXT4_FEATURE_INCOMPAT_MMP=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 0x0100<br>
=C2=A0#define EXT4_FEATURE_INCOMPAT_FLEX_BG=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 0x0200<br>
+#define EXT4_FEATURE_INCOMPAT_ENCRYPT=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x=
10000<br>
<br>
=C2=A0/* The set of back-incompatible features this driver DOES support. Ad=
d (OR)<br>
=C2=A0 * flags here as the related features are implemented into the driver=
.=C2=A0 */<br>
@@ -109,7 +110,8 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | EXT4_F=
EATURE_INCOMPAT_EXTENTS=C2=A0 \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | EXT4_F=
EATURE_INCOMPAT_FLEX_BG \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | EXT2_F=
EATURE_INCOMPAT_META_BG \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| EXT4_FE=
ATURE_INCOMPAT_64BIT)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| EXT4_FE=
ATURE_INCOMPAT_64BIT \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| EXT4_FE=
ATURE_INCOMPAT_ENCRYPT)<br>
=C2=A0/* List of rationales for the ignored &quot;incompatible&quot; featur=
es:<br>
=C2=A0 * needs_recovery: Not really back-incompatible - was added as such t=
o forbid<br>
=C2=A0 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ext2 =
drivers from mounting an ext3 volume with a dirty<br>
@@ -138,6 +140,7 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
=C2=A0#define EXT3_JOURNAL_FLAG_DELETED=C2=A0 =C2=A0 =C2=A0 4<br>
=C2=A0#define EXT3_JOURNAL_FLAG_LAST_TAG=C2=A0 =C2=A0 =C2=A08<br>
<br>
+#define EXT4_ENCRYPT_FLAG=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
0x800<br>
=C2=A0#define EXT4_EXTENTS_FLAG=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x80000<br>
<br>
=C2=A0/* The ext2 superblock.=C2=A0 */<br>
@@ -706,6 +709,12 @@ grub_ext2_read_symlink (grub_fshelp_node_t node)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_ext2_read_inode (diro-&gt;data, diro-&gt;in=
o, &amp;diro-&gt;inode);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_errno)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (diro-&gt;inode.flags &amp; grub_cpu_to_le32_compi=
le_time (EXT4_ENCRYPT_FLAG))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET=
, N_(&quot;symlink is encrypted&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0symlink =3D grub_malloc (grub_le_to_cpu32 (diro-&gt;inode.size=
) + 1);<br>
@@ -749,6 +758,12 @@ grub_ext2_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+=C2=A0 if (diro-&gt;inode.flags &amp; grub_cpu_to_le32_compile_time (EXT4_=
ENCRYPT_FLAG))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, N_(&quot;di=
rectory is encrypted&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0/* Search the file.=C2=A0 */<br>
=C2=A0 =C2=A0while (fpos &lt; grub_le_to_cpu32 (diro-&gt;inode.size))<br>
=C2=A0 =C2=A0 =C2=A0{<br>
@@ -859,6 +874,12 @@ grub_ext2_open (struct grub_file *file, const char *na=
me)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto fail;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+=C2=A0 if (fdiro-&gt;inode.flags &amp; grub_cpu_to_le32_compile_time (EXT4=
_ENCRYPT_FLAG))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, N_(=
&quot;file is encrypted&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0grub_memcpy (data-&gt;inode, &amp;fdiro-&gt;inode, sizeof (str=
uct grub_ext2_inode));<br>
=C2=A0 =C2=A0grub_free (fdiro);<br>
<br>
--<br>
2.13.1<br>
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

--f403045da35c6831c00551fdbfed--

