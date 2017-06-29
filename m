Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dQZYF-0001Wn-Fj
	for mharc-grub-devel@gnu.org; Thu, 29 Jun 2017 09:32:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50484)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dQZY8-0001Rj-Te
	for grub-devel@gnu.org; Thu, 29 Jun 2017 09:32:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dQZY6-0003YU-IE
	for grub-devel@gnu.org; Thu, 29 Jun 2017 09:32:00 -0400
Received: from mail-yb0-x231.google.com ([2607:f8b0:4002:c09::231]:36292)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dQZY6-0003Xp-CX
	for grub-devel@gnu.org; Thu, 29 Jun 2017 09:31:58 -0400
Received: by mail-yb0-x231.google.com with SMTP id v197so2893836ybv.3
	for <grub-devel@gnu.org>; Thu, 29 Jun 2017 06:31:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=TQm4LBUxV950aibExTKo2JOCBgWrY0o89RinsqqeAgU=;
	b=RD0vQt6tjTCKQ6a/Q1yb282RWgCA8dviJCZ7zGfXbFPZwiZS1XWodlzohrMWNjsKEQ
	XAW+wecA3x96TgKQKFeDmlY4+995WGv/91ECsRWD+A0Di5sJKeB6olvqBcn4T/2CanJd
	BP7jHjqAww5cpXIl1sKjqlY5M9AAcjy92BEn20LvIR+4ZSJ7qDHLhJ8BFHB4vnUhRXIO
	o1TsIYW9rMlxVDs6G66JmA5eG8DGSJ3Yqdtzt0UdFfH5mjVIBcFag0a2eqGV0ChswRwA
	Q9/ecRfD4vhI/HWGzJ5ZsXO7U5Goo/CO8CiuUBlDwGMRmniuGBAoEqO28h9dfF6DkPaw
	4pNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=TQm4LBUxV950aibExTKo2JOCBgWrY0o89RinsqqeAgU=;
	b=LlVuVozsSOj6ecLjXdmmM7A9CRXIOOg53ouQOl4qCDjoaWuNJOHV5LGQoeewyqXAtk
	D7Oe8tp+f9Qqco+BL98LCJftFvKe/YsKGjVdIepZR3meGp0oq3utFCQJ/zLfETZV21bT
	Rly8h4AMaOYLgPjH+WXcILLuqfeF4Dbwv3JWpPwqbr2arkv2mUOX745fYfOn8iN9/Kbf
	wXk5qn6XObBTK5uLgpGVBL7GvTAUes7c5qbBDHrm+4US7R7alfekHmTTcn3wYjuztT4n
	eST/asEjJEXC5sh9Kkz1FNS5utKQvCFrW4H09I+U6HTc+ao4z9SxN+ZAcGQhIjAivNpk
	rCmA==
X-Gm-Message-State: AKS2vOxHD91m1EIkd/EbnX8TCx/gcGFBt7QWlExgvmwpgBtObgh2pZ47
	qA5ZcWOQvrjxWCLw/6nb49yiuFX3tSGs
X-Received: by 10.37.15.85 with SMTP id 82mr11676854ybp.54.1498743117395; Thu,
	29 Jun 2017 06:31:57 -0700 (PDT)
MIME-Version: 1.0
References: <20170615193432.19823-1-ebiggers3@gmail.com>
In-Reply-To: <20170615193432.19823-1-ebiggers3@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 29 Jun 2017 13:31:46 +0000
Message-ID: <CAEaD8JPdV3_y9uee3SPv_n0o9DHEbQCESZ9FXwVSawnd=9XG4Q@mail.gmail.com>
Subject: Re: [PATCH v2] ext2: support EXT4_FEATURE_INCOMPAT_ENCRYPT
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Eric Biggers <ebiggers@google.com>
Content-Type: multipart/alternative; boundary="001a113f585c1f4b3605531953fe"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::231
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
X-List-Received-Date: Thu, 29 Jun 2017 13:32:06 -0000

--001a113f585c1f4b3605531953fe
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Committed. Thanks

=D1=87=D1=82, 15 =D0=B8=D1=8E=D0=BD. 2017 =D0=B3., 21:37 Eric Biggers <ebig=
gers3@gmail.com>:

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
> symlinks from the GRUB command line.  Also ran 'sudo ./grub-fs-tester
> ext4_encrypt'; note that this requires e2fsprogs v1.43+ and Linux v4.1+.
>
> Signed-off-by: Eric Biggers <ebiggers@google.com>
> ---
>
> v2: don't mark the error messages for translation, and test '-O encrypt' =
in
>     grub-fs-tester.
>
>  grub-core/fs/ext2.c          | 23 ++++++++++++++++++++++-
>  tests/ext234_test.in         |  1 +
>  tests/util/grub-fs-tester.in | 10 ++++++++++
>  3 files changed, 33 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/ext2.c b/grub-core/fs/ext2.c
> index cdce63bcc..ac6b7220a 100644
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
>   * flags here as the related features are implemented into the driver.  =
*/
> @@ -109,7 +110,8 @@ GRUB_MOD_LICENSE ("GPLv3+");
>                                         | EXT4_FEATURE_INCOMPAT_EXTENTS  =
\
>                                         | EXT4_FEATURE_INCOMPAT_FLEX_BG \
>                                         | EXT2_FEATURE_INCOMPAT_META_BG \
> -                                       | EXT4_FEATURE_INCOMPAT_64BIT)
> +                                       | EXT4_FEATURE_INCOMPAT_64BIT \
> +                                       | EXT4_FEATURE_INCOMPAT_ENCRYPT)
>  /* List of rationales for the ignored "incompatible" features:
>   * needs_recovery: Not really back-incompatible - was added as such to
> forbid
>   *                 ext2 drivers from mounting an ext3 volume with a dirt=
y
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
> +         grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "symlink is
> encrypted");
> +         return 0;
> +       }
>      }
>
>    symlink =3D grub_malloc (grub_le_to_cpu32 (diro->inode.size) + 1);
> @@ -749,6 +758,12 @@ grub_ext2_iterate_dir (grub_fshelp_node_t dir,
>         return 0;
>      }
>
> +  if (diro->inode.flags & grub_cpu_to_le32_compile_time
> (EXT4_ENCRYPT_FLAG))
> +    {
> +      grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "directory is encrypted"=
);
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
> +      err =3D grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "file is
> encrypted");
> +      goto fail;
> +    }
> +
>    grub_memcpy (data->inode, &fdiro->inode, sizeof (struct
> grub_ext2_inode));
>    grub_free (fdiro);
>
> diff --git a/tests/ext234_test.in b/tests/ext234_test.in
> index 892b99cbd..4f1eb527e 100644
> --- a/tests/ext234_test.in
> +++ b/tests/ext234_test.in
> @@ -30,3 +30,4 @@ fi
>  "@builddir@/grub-fs-tester" ext3
>  "@builddir@/grub-fs-tester" ext4
>  "@builddir@/grub-fs-tester" ext4_metabg
> +"@builddir@/grub-fs-tester" ext4_encrypt
> diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
> index 88cbe7365..6d21705c5 100644
> --- a/tests/util/grub-fs-tester.in
> +++ b/tests/util/grub-fs-tester.in
> @@ -156,6 +156,12 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE"
> "$MAXLOGSECSIZE" 1); do
>                 # Could go further but what's the point?
>             MAXBLKSIZE=3D$((65536*1024))
>             ;;
> +       xext4_encrypt)
> +           # OS LIMITATION: Linux currently only allows the 'encrypt'
> feature
> +           # in combination with block_size =3D PAGE_SIZE (4096 bytes on
> x86).
> +           MINBLKSIZE=3D$(getconf PAGE_SIZE)
> +           MAXBLKSIZE=3D$MINBLKSIZE
> +           ;;
>         xext*)
>             MINBLKSIZE=3D1024
>             if [ $MINBLKSIZE -lt $SECSIZE ]; then
> @@ -796,6 +802,10 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE"
> "$MAXLOGSECSIZE" 1); do
>                     MKE2FS_DEVICE_SECTSIZE=3D$SECSIZE "mkfs.ext4" -O
> meta_bg,^resize_inode -b $BLKSIZE -L "$FSLABEL" -q "${MOUNTDEVICE}"
>                     MOUNTFS=3Dext4
>                     ;;
> +               xext4_encrypt)
> +                   MKE2FS_DEVICE_SECTSIZE=3D$SECSIZE "mkfs.ext4" -O encr=
ypt
> -b $BLKSIZE -L "$FSLABEL" -q "${MOUNTDEVICE}"
> +                   MOUNTFS=3Dext4
> +                   ;;
>                 xext*)
>                     MKE2FS_DEVICE_SECTSIZE=3D$SECSIZE "mkfs.$fs" -b $BLKS=
IZE
> -L "$FSLABEL" -q "${MOUNTDEVICE}" ;;
>                 xxfs)
> --
> 2.13.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113f585c1f4b3605531953fe
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Committed. Thanks<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">=D1=87=
=D1=82, 15 =D0=B8=D1=8E=D0=BD. 2017 =D0=B3., 21:37 Eric Biggers &lt;<a href=
=3D"mailto:ebiggers3@gmail.com">ebiggers3@gmail.com</a>&gt;:<br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">From: Eric Biggers &lt;<a href=3D"mailto:ebiggers=
@google.com" target=3D"_blank">ebiggers@google.com</a>&gt;<br>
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
symlinks from the GRUB command line.=C2=A0 Also ran &#39;sudo ./grub-fs-tes=
ter<br>
ext4_encrypt&#39;; note that this requires e2fsprogs v1.43+ and Linux v4.1+=
.<br>
<br>
Signed-off-by: Eric Biggers &lt;<a href=3D"mailto:ebiggers@google.com" targ=
et=3D"_blank">ebiggers@google.com</a>&gt;<br>
---<br>
<br>
v2: don&#39;t mark the error messages for translation, and test &#39;-O enc=
rypt&#39; in<br>
=C2=A0 =C2=A0 grub-fs-tester.<br>
<br>
=C2=A0grub-core/fs/ext2.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 23 ++++++++++=
++++++++++++-<br>
=C2=A0tests/<a href=3D"http://ext234_test.in" rel=3D"noreferrer" target=3D"=
_blank">ext234_test.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0tests/util/<a href=3D"http://grub-fs-tester.in" rel=3D"noreferrer" ta=
rget=3D"_blank">grub-fs-tester.in</a> | 10 ++++++++++<br>
=C2=A03 files changed, 33 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/ext2.c b/grub-core/fs/ext2.c<br>
index cdce63bcc..ac6b7220a 100644<br>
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
, &quot;symlink is encrypted&quot;);<br>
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
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, &quot;direc=
tory is encrypted&quot;);<br>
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
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, &qu=
ot;file is encrypted&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0grub_memcpy (data-&gt;inode, &amp;fdiro-&gt;inode, sizeof (str=
uct grub_ext2_inode));<br>
=C2=A0 =C2=A0grub_free (fdiro);<br>
<br>
diff --git a/tests/<a href=3D"http://ext234_test.in" rel=3D"noreferrer" tar=
get=3D"_blank">ext234_test.in</a> b/tests/<a href=3D"http://ext234_test.in"=
 rel=3D"noreferrer" target=3D"_blank">ext234_test.in</a><br>
index 892b99cbd..4f1eb527e 100644<br>
--- a/tests/<a href=3D"http://ext234_test.in" rel=3D"noreferrer" target=3D"=
_blank">ext234_test.in</a><br>
+++ b/tests/<a href=3D"http://ext234_test.in" rel=3D"noreferrer" target=3D"=
_blank">ext234_test.in</a><br>
@@ -30,3 +30,4 @@ fi<br>
=C2=A0&quot;@builddir@/grub-fs-tester&quot; ext3<br>
=C2=A0&quot;@builddir@/grub-fs-tester&quot; ext4<br>
=C2=A0&quot;@builddir@/grub-fs-tester&quot; ext4_metabg<br>
+&quot;@builddir@/grub-fs-tester&quot; ext4_encrypt<br>
diff --git a/tests/util/<a href=3D"http://grub-fs-tester.in" rel=3D"norefer=
rer" target=3D"_blank">grub-fs-tester.in</a> b/tests/util/<a href=3D"http:/=
/grub-fs-tester.in" rel=3D"noreferrer" target=3D"_blank">grub-fs-tester.in<=
/a><br>
index 88cbe7365..6d21705c5 100644<br>
--- a/tests/util/<a href=3D"http://grub-fs-tester.in" rel=3D"noreferrer" ta=
rget=3D"_blank">grub-fs-tester.in</a><br>
+++ b/tests/util/<a href=3D"http://grub-fs-tester.in" rel=3D"noreferrer" ta=
rget=3D"_blank">grub-fs-tester.in</a><br>
@@ -156,6 +156,12 @@ for LOGSECSIZE in $(range &quot;$MINLOGSECSIZE&quot; &=
quot;$MAXLOGSECSIZE&quot; 1); do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # Could go further =
but what&#39;s the point?<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MAXBLKSIZE=3D$((65536*1024))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ;;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0xext4_encrypt)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# OS LIMITATION: Linux currently =
only allows the &#39;encrypt&#39; feature<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# in combination with block_size =
=3D PAGE_SIZE (4096 bytes on x86).<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MINBLKSIZE=3D$(getconf PAGE_SIZE)=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MAXBLKSIZE=3D$MINBLKSIZE<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 xext*)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MINBLKSIZE=3D1024<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ $MINBLKSIZE -lt $SECSIZE ]; =
then<br>
@@ -796,6 +802,10 @@ for LOGSECSIZE in $(range &quot;$MINLOGSECSIZE&quot; &=
quot;$MAXLOGSECSIZE&quot; 1); do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MKE2F=
S_DEVICE_SECTSIZE=3D$SECSIZE &quot;mkfs.ext4&quot; -O meta_bg,^resize_inode=
 -b $BLKSIZE -L &quot;$FSLABEL&quot; -q &quot;${MOUNTDEVICE}&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MOUNT=
FS=3Dext4<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ;;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xext4_encrypt)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MKE2F=
S_DEVICE_SECTSIZE=3D$SECSIZE &quot;mkfs.ext4&quot; -O encrypt -b $BLKSIZE -=
L &quot;$FSLABEL&quot; -q &quot;${MOUNTDEVICE}&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MOUNT=
FS=3Dext4<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 xext*)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MKE2F=
S_DEVICE_SECTSIZE=3D$SECSIZE &quot;mkfs.$fs&quot; -b $BLKSIZE -L &quot;$FSL=
ABEL&quot; -q &quot;${MOUNTDEVICE}&quot; ;;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 xxfs)<br>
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

--001a113f585c1f4b3605531953fe--

