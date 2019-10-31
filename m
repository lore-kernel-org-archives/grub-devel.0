Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iQ9E7-0003V6-C5
	for mharc-grub-devel@gnu.org; Thu, 31 Oct 2019 08:06:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54344)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iQ9E3-0003QX-68
 for grub-devel@gnu.org; Thu, 31 Oct 2019 08:06:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iQ9E1-0003wm-AE
 for grub-devel@gnu.org; Thu, 31 Oct 2019 08:06:50 -0400
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:44397)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iQ9E1-0003wU-1h
 for grub-devel@gnu.org; Thu, 31 Oct 2019 08:06:49 -0400
Received: by mail-ed1-x544.google.com with SMTP id b18so4544986edr.11
 for <grub-devel@gnu.org>; Thu, 31 Oct 2019 05:06:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=26WQ/6dTZRSaVEt5OUzV0xaSIhx+ZN6uRIfnk5Ai5Rw=;
 b=A5IU++3lflWYBqNHg5i624CSXXsDkE/SnGYPVvsLsiPF+FksHq0tpu/OOTCjGNnacI
 EQzSvWg056QSzeqnglHePjnErcK8CfsRG8aDiTxREMMxknJFk8rbn4jQlhFPQae9PDbi
 jB2xioBU5IqRI0Rv98qHV0aUKthdLwGl0XPAhb2WwJrudl5BJjr8BBL6S0GPQYnTAWBQ
 RWqEOCnwfXxtIYlu0jMD5q0RV+VK49TQmZE5PImCvPLY/ovwAb8elAbRN4vMwd/wekMk
 wVItI30dGowCpKBxFDIKqFLfCpRiJpy1ZD/LeRSnxChaC48KtOS+GcVluf7DmCvOHP3M
 wvuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=26WQ/6dTZRSaVEt5OUzV0xaSIhx+ZN6uRIfnk5Ai5Rw=;
 b=hy1djW12KYtMChzh98+dPSCsC0xjpqPCOECg/eHJ9GL5BFx/iUD/1G+lnwboJdMqIy
 b/D/FxDYCtDKKUKfBGrxa361b/GtmRgvS+MddW5I+Z+2s+/9ASrwQM+TOSQ4hROvq7fd
 Pq81UG0B1elymU+QeqVc64MHYDKnSAMfHDaV4KDta2aiovKgIuclNUSlmcQGd2JfugG9
 b9swz0p0z4tUNrYQDXU8KSwJJU4aCU3bhbJlh8B4hUvVt1ZPjLGHzY//sk7qP2lakdQ0
 YQekiNpRBAw5ybZ3t7niW9jQtvHGNaJaTP/UrHJ1Y5L/0krap5/4CYknw4PHGNaHTYHK
 u/fg==
X-Gm-Message-State: APjAAAVB/ttAkDgQia3aDb1R1mvHLaTSg8ii6sZf3dweMLL6YSW5jLAy
 Ri0sdHDp+HgMJIB3l4YxsdDYBbV8587BU77Lnm7RmaCms9E=
X-Google-Smtp-Source: APXvYqzc0bEU3W7P/d9PVzHdsRlSy8yK/XUpZyEyFIF91Cgbcd8tVtEoZC2VVzvtEfvqvbFIDIEr9eoqCFovGs8V6pg=
X-Received: by 2002:a17:906:8288:: with SMTP id
 h8mr3561089ejx.251.1572523607469; 
 Thu, 31 Oct 2019 05:06:47 -0700 (PDT)
MIME-Version: 1.0
References: <20191030104815.25837-1-javierm@redhat.com>
In-Reply-To: <20191030104815.25837-1-javierm@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 31 Oct 2019 13:06:35 +0100
Message-ID: <CAEaD8JPKvm4Ln=3z2wHpP8wtf1vqCzxkkhzet6KqnUNkq7S7jw@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] Add grub_util_readlink()
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000000632b0059633aff8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::544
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
X-List-Received-Date: Thu, 31 Oct 2019 12:06:53 -0000

--0000000000000632b0059633aff8
Content-Type: text/plain; charset="UTF-8"

This patch LGTM

On Wed, 30 Oct 2019, 11:49 Javier Martinez Canillas, <javierm@redhat.com>
wrote:

> From: Peter Jones <pjones@redhat.com>
>
> Currently grub-editenv and related tools are not able to follow symbolic
> links when finding their config file. For example the grub-editenv create
> command will wrongly overwrite a symlink in /boot/grub2/grubenv with a new
> regular file, instead of creating a file in the path the symlink points to.
>
> A following patch will change that and add support in grub-editenv to
> follow symbolic links when finding the grub environment variables file.
>
> Add a grub_util_readlink() helper function that is just a wrapper around
> the platform specific function to read the value of a symbolic link. This
> helper function will be used by the following patch for grub-editenv.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Reviewed-by: Adam Jackson <ajax@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> ---
>
> Changes in v3: None
> Changes in v2:
> - Add a better commit message explaining why the change is needed.
> - Add Reviewed-by tag from Daniel Kiper.
>
>  grub-core/osdep/windows/hostdisk.c    | 6 ++++++
>  include/grub/osdep/hostfile_aros.h    | 6 ++++++
>  include/grub/osdep/hostfile_unix.h    | 6 ++++++
>  include/grub/osdep/hostfile_windows.h | 2 ++
>  4 files changed, 20 insertions(+)
>
> diff --git grub-core/osdep/windows/hostdisk.c
> grub-core/osdep/windows/hostdisk.c
> index 355100789a7..87a106c9b82 100644
> --- grub-core/osdep/windows/hostdisk.c
> +++ grub-core/osdep/windows/hostdisk.c
> @@ -365,6 +365,12 @@ grub_util_mkdir (const char *dir)
>    free (windows_name);
>  }
>
> +ssize_t
> +grub_util_readlink (const char *name, char *buf, size_t bufsize)
> +{
> +  return readlink(name, buf, bufsize);
> +}
> +
>  int
>  grub_util_rename (const char *from, const char *to)
>  {
> diff --git include/grub/osdep/hostfile_aros.h
> include/grub/osdep/hostfile_aros.h
> index a059c0fa40a..161fbb7bdfd 100644
> --- include/grub/osdep/hostfile_aros.h
> +++ include/grub/osdep/hostfile_aros.h
> @@ -68,6 +68,12 @@ grub_util_rename (const char *from, const char *to)
>    return rename (from, to);
>  }
>
> +static inline ssize_t
> +grub_util_readlink (const char *name, char *buf, size_t bufsize)
> +{
> +  return readlink(name, buf, bufsize);
> +}
> +
>  #define grub_util_mkdir(a) mkdir ((a), 0755)
>
>  struct grub_util_fd
> diff --git include/grub/osdep/hostfile_unix.h
> include/grub/osdep/hostfile_unix.h
> index 9ffe46fa3ca..17cd3aa8b30 100644
> --- include/grub/osdep/hostfile_unix.h
> +++ include/grub/osdep/hostfile_unix.h
> @@ -71,6 +71,12 @@ grub_util_rename (const char *from, const char *to)
>    return rename (from, to);
>  }
>
> +static inline ssize_t
> +grub_util_readlink (const char *name, char *buf, size_t bufsize)
> +{
> +  return readlink(name, buf, bufsize);
> +}
> +
>  #define grub_util_mkdir(a) mkdir ((a), 0755)
>
>  #if defined (__NetBSD__)
> diff --git include/grub/osdep/hostfile_windows.h
> include/grub/osdep/hostfile_windows.h
> index bf6451b6db4..8c92d0591bb 100644
> --- include/grub/osdep/hostfile_windows.h
> +++ include/grub/osdep/hostfile_windows.h
> @@ -41,6 +41,8 @@ typedef struct grub_util_fd_dir *grub_util_fd_dir_t;
>
>  int
>  grub_util_rename (const char *from, const char *to);
> +ssize_t
> +grub_util_readlink (const char *name, char *buf, size_t bufsize);
>  int
>  grub_util_unlink (const char *name);
>  void
> --
> 2.21.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000632b0059633aff8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">This patch LGTM</div><br><div class=3D"gmail_quote"><div =
dir=3D"ltr" class=3D"gmail_attr">On Wed, 30 Oct 2019, 11:49 Javier Martinez=
 Canillas, &lt;<a href=3D"mailto:javierm@redhat.com">javierm@redhat.com</a>=
&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Peter Jones &lt;<=
a href=3D"mailto:pjones@redhat.com" target=3D"_blank" rel=3D"noreferrer">pj=
ones@redhat.com</a>&gt;<br>
<br>
Currently grub-editenv and related tools are not able to follow symbolic<br=
>
links when finding their config file. For example the grub-editenv create<b=
r>
command will wrongly overwrite a symlink in /boot/grub2/grubenv with a new<=
br>
regular file, instead of creating a file in the path the symlink points to.=
<br>
<br>
A following patch will change that and add support in grub-editenv to<br>
follow symbolic links when finding the grub environment variables file.<br>
<br>
Add a grub_util_readlink() helper function that is just a wrapper around<br=
>
the platform specific function to read the value of a symbolic link. This<b=
r>
helper function will be used by the following patch for grub-editenv.<br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=
=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
Reviewed-by: Adam Jackson &lt;<a href=3D"mailto:ajax@redhat.com" target=3D"=
_blank" rel=3D"noreferrer">ajax@redhat.com</a>&gt;<br>
Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"mailto:javierm@redha=
t.com" target=3D"_blank" rel=3D"noreferrer">javierm@redhat.com</a>&gt;<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
<br>
---<br>
<br>
Changes in v3: None<br>
Changes in v2:<br>
- Add a better commit message explaining why the change is needed.<br>
- Add Reviewed-by tag from Daniel Kiper.<br>
<br>
=C2=A0grub-core/osdep/windows/hostdisk.c=C2=A0 =C2=A0 | 6 ++++++<br>
=C2=A0include/grub/osdep/hostfile_aros.h=C2=A0 =C2=A0 | 6 ++++++<br>
=C2=A0include/grub/osdep/hostfile_unix.h=C2=A0 =C2=A0 | 6 ++++++<br>
=C2=A0include/grub/osdep/hostfile_windows.h | 2 ++<br>
=C2=A04 files changed, 20 insertions(+)<br>
<br>
diff --git grub-core/osdep/windows/hostdisk.c grub-core/osdep/windows/hostd=
isk.c<br>
index 355100789a7..87a106c9b82 100644<br>
--- grub-core/osdep/windows/hostdisk.c<br>
+++ grub-core/osdep/windows/hostdisk.c<br>
@@ -365,6 +365,12 @@ grub_util_mkdir (const char *dir)<br>
=C2=A0 =C2=A0free (windows_name);<br>
=C2=A0}<br>
<br>
+ssize_t<br>
+grub_util_readlink (const char *name, char *buf, size_t bufsize)<br>
+{<br>
+=C2=A0 return readlink(name, buf, bufsize);<br>
+}<br>
+<br>
=C2=A0int<br>
=C2=A0grub_util_rename (const char *from, const char *to)<br>
=C2=A0{<br>
diff --git include/grub/osdep/hostfile_aros.h include/grub/osdep/hostfile_a=
ros.h<br>
index a059c0fa40a..161fbb7bdfd 100644<br>
--- include/grub/osdep/hostfile_aros.h<br>
+++ include/grub/osdep/hostfile_aros.h<br>
@@ -68,6 +68,12 @@ grub_util_rename (const char *from, const char *to)<br>
=C2=A0 =C2=A0return rename (from, to);<br>
=C2=A0}<br>
<br>
+static inline ssize_t<br>
+grub_util_readlink (const char *name, char *buf, size_t bufsize)<br>
+{<br>
+=C2=A0 return readlink(name, buf, bufsize);<br>
+}<br>
+<br>
=C2=A0#define grub_util_mkdir(a) mkdir ((a), 0755)<br>
<br>
=C2=A0struct grub_util_fd<br>
diff --git include/grub/osdep/hostfile_unix.h include/grub/osdep/hostfile_u=
nix.h<br>
index 9ffe46fa3ca..17cd3aa8b30 100644<br>
--- include/grub/osdep/hostfile_unix.h<br>
+++ include/grub/osdep/hostfile_unix.h<br>
@@ -71,6 +71,12 @@ grub_util_rename (const char *from, const char *to)<br>
=C2=A0 =C2=A0return rename (from, to);<br>
=C2=A0}<br>
<br>
+static inline ssize_t<br>
+grub_util_readlink (const char *name, char *buf, size_t bufsize)<br>
+{<br>
+=C2=A0 return readlink(name, buf, bufsize);<br>
+}<br>
+<br>
=C2=A0#define grub_util_mkdir(a) mkdir ((a), 0755)<br>
<br>
=C2=A0#if defined (__NetBSD__)<br>
diff --git include/grub/osdep/hostfile_windows.h include/grub/osdep/hostfil=
e_windows.h<br>
index bf6451b6db4..8c92d0591bb 100644<br>
--- include/grub/osdep/hostfile_windows.h<br>
+++ include/grub/osdep/hostfile_windows.h<br>
@@ -41,6 +41,8 @@ typedef struct grub_util_fd_dir *grub_util_fd_dir_t;<br>
<br>
=C2=A0int<br>
=C2=A0grub_util_rename (const char *from, const char *to);<br>
+ssize_t<br>
+grub_util_readlink (const char *name, char *buf, size_t bufsize);<br>
=C2=A0int<br>
=C2=A0grub_util_unlink (const char *name);<br>
=C2=A0void<br>
-- <br>
2.21.0<br>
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

--0000000000000632b0059633aff8--

