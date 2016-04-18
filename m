Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1as2Ox-00042e-9z
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 02:11:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40134)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as2Ou-0003z1-Bd
	for grub-devel@gnu.org; Mon, 18 Apr 2016 02:11:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as2Os-0000sP-S2
	for grub-devel@gnu.org; Mon, 18 Apr 2016 02:11:12 -0400
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:38748)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as2Os-0000sJ-Ht
	for grub-devel@gnu.org; Mon, 18 Apr 2016 02:11:10 -0400
Received: by mail-wm0-x234.google.com with SMTP id u206so107457064wme.1
	for <grub-devel@gnu.org>; Sun, 17 Apr 2016 23:11:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=zZs/emgtFGrvGmh5YF46z6/BjVdkXRJYDHXOuFvFxuM=;
	b=Q9gCinlg9Pzwx+Ky876nXH6pF4ZYmQgtOiU6fMV3kIdtWiotGMDy0Wb2pFWhP85MaC
	YU7P4thhAUJQOWzhV5PEBD7I8eadQGyAdlV+QvLOKiIhdeBDrzlQdCIjCWw/YawtWnrP
	8YlEsxZ3o/0lMvBI8rkYL63XLyFbD7hv5R3ZLxH3NbV9w8Jt6dJOPPvzQKR+vqfVvZ17
	MTTMye5FZk6Mmx2vTIcZhqgj5PtzlJ0gmQeH+Q9RjhIyNmzeeJAiWY9l2JqXjhc5hUHg
	GWif/XU6uc1ue3+YdgZPPpPWEMLVHIpjOkmL3RUOw72CfSXGBzXXJssvKDPB/0GaAdob
	4pEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=zZs/emgtFGrvGmh5YF46z6/BjVdkXRJYDHXOuFvFxuM=;
	b=Kc2BC3LBdaaKtLp+6a3qocIGpUd4CjWalcX4DK+ksKudlBSOS48dEs2eIBvYyOgW9x
	H/KKs/aibFH6pGyx2FfE34M872JDL37nDsGkBInFzbIOUKYKzVT4rlxaBCRPZhWwRzEf
	X7DXTJPf5e980mAuWS2xDXPFfpWUXv/6ya+eaaQ+7wNQ2CqUshRMHhdo+PBW/iKsCZXH
	Tk89W+AsN8uATJf1pUtIzvS1WugQRvvG/YYCOLuNK/RJOLCPWr+Ei7X7A1DDegpZ3Ykx
	OWTa5lXinIAWLBBGXtFyHMy4h5axVE5RY7Vfy/HzUxWJZnvc2wGWOhdzns3vxCP3Bpdd
	kAbg==
X-Gm-Message-State: AOPr4FWuo9OleqllZfIaUurBm2Gvr0tatvXzqoHqCP832YtiCkph8mMRsNTRHwjn0lkNrGGdZCbuLRbz3XVL2Q==
X-Received: by 10.194.21.65 with SMTP id t1mr34157255wje.12.1460959870003;
	Sun, 17 Apr 2016 23:11:10 -0700 (PDT)
MIME-Version: 1.0
References: <5713C900.8070007@gmail.com>
	<1460917662-31103-1-git-send-email-floppym@gentoo.org>
In-Reply-To: <1460917662-31103-1-git-send-email-floppym@gentoo.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 18 Apr 2016 06:11:00 +0000
Message-ID: <CAEaD8JNh2TQff_PShaD9uP50-ntTH5DsMw+mXnpcFcy-+sNFbw@mail.gmail.com>
Subject: Re: [PATCH v2] build: Use AC_HEADER_MAJOR to find device macros
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b4504e41530f80530bc3ac0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Mon, 18 Apr 2016 06:11:14 -0000

--047d7b4504e41530f80530bc3ac0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Looks good to me. If Andrei is fine with it, I'll let him commit

Le Mon, Apr 18, 2016 =C3=A0 4:28 AM, Mike Gilbert <floppym@gentoo.org> a =
=C3=A9crit :

> Depending on the OS/libc, device macros are defined in different
> headers.
>
> sys/mkdev.h - BSD, Sun
> sys/sysmacros.h - glibc (Linux)
>
> glibc currently pulls sys/sysmacros.h into sys/types.h, but this may
> change in a future release.
>
> https://sourceware.org/ml/libc-alpha/2015-11/msg00253.html
> ---
>  configure.ac                         | 3 ++-
>  grub-core/osdep/devmapper/getroot.c  | 6 ++++++
>  grub-core/osdep/devmapper/hostdisk.c | 5 +++++
>  grub-core/osdep/linux/getroot.c      | 6 ++++++
>  grub-core/osdep/unix/getroot.c       | 4 +++-
>  5 files changed, 22 insertions(+), 2 deletions(-)
>
> diff --git a/configure.ac b/configure.ac
> index 57e1713..9ddfc53 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -388,7 +388,8 @@ fi
>
>  # Check for functions and headers.
>  AC_CHECK_FUNCS(posix_memalign memalign getextmntent)
> -AC_CHECK_HEADERS(sys/param.h sys/mount.h sys/mnttab.h sys/mkdev.h
> limits.h)
> +AC_CHECK_HEADERS(sys/param.h sys/mount.h sys/mnttab.h limits.h)
> +AC_HEADER_MAJOR
>
>  AC_CHECK_MEMBERS([struct statfs.f_fstypename],,,[$ac_includes_default
>  #include <sys/param.h>
> diff --git a/grub-core/osdep/devmapper/getroot.c
> b/grub-core/osdep/devmapper/getroot.c
> index 05eda50..72e5582 100644
> --- a/grub-core/osdep/devmapper/getroot.c
> +++ b/grub-core/osdep/devmapper/getroot.c
> @@ -40,6 +40,12 @@
>  #include <limits.h>
>  #endif
>
> +#if defined(MAJOR_IN_MKDEV)
> +#include <sys/mkdev.h>
> +#elif defined(MAJOR_IN_SYSMACROS)
> +#include <sys/sysmacros.h>
> +#endif
> +
>  #include <libdevmapper.h>
>
>  #include <grub/types.h>
> diff --git a/grub-core/osdep/devmapper/hostdisk.c
> b/grub-core/osdep/devmapper/hostdisk.c
> index 19c1101..a697bcb 100644
> --- a/grub-core/osdep/devmapper/hostdisk.c
> +++ b/grub-core/osdep/devmapper/hostdisk.c
> @@ -24,6 +24,11 @@
>  #include <errno.h>
>  #include <limits.h>
>
> +#if defined(MAJOR_IN_MKDEV)
> +#include <sys/mkdev.h>
> +#elif defined(MAJOR_IN_SYSMACROS)
> +#include <sys/sysmacros.h>
> +#endif
>
>  #ifdef HAVE_DEVICE_MAPPER
>  # include <libdevmapper.h>
> diff --git a/grub-core/osdep/linux/getroot.c
> b/grub-core/osdep/linux/getroot.c
> index 10480b6..09e7e6e 100644
> --- a/grub-core/osdep/linux/getroot.c
> +++ b/grub-core/osdep/linux/getroot.c
> @@ -35,6 +35,12 @@
>  #include <limits.h>
>  #endif
>
> +#if defined(MAJOR_IN_MKDEV)
> +#include <sys/mkdev.h>
> +#elif defined(MAJOR_IN_SYSMACROS)
> +#include <sys/sysmacros.h>
> +#endif
> +
>  #include <grub/types.h>
>  #include <sys/ioctl.h>         /* ioctl */
>  #include <sys/mount.h>
> diff --git a/grub-core/osdep/unix/getroot.c
> b/grub-core/osdep/unix/getroot.c
> index 1079a91..4bf37b0 100644
> --- a/grub-core/osdep/unix/getroot.c
> +++ b/grub-core/osdep/unix/getroot.c
> @@ -51,8 +51,10 @@
>  #endif
>
>  #include <sys/types.h>
> -#if defined(HAVE_SYS_MKDEV_H)
> +#if defined(MAJOR_IN_MKDEV)
>  #include <sys/mkdev.h>
> +#elif defined(MAJOR_IN_SYSMACROS)
> +#include <sys/sysmacros.h>
>  #endif
>
>  #if defined(HAVE_LIBZFS) && defined(HAVE_LIBNVPAIR)
> --
> 2.8.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b4504e41530f80530bc3ac0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Looks good to me. If Andrei is fine with it, I&#39;ll let =
him commit</div><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0Mon=
, Apr 18, 2016 =C3=A0=C2=A04:28 AM, Mike Gilbert &lt;<a href=3D"mailto:flop=
pym@gentoo.org">floppym@gentoo.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">Depending on the OS/libc, device macros are def=
ined in different<br>
headers.<br>
<br>
sys/mkdev.h - BSD, Sun<br>
sys/sysmacros.h - glibc (Linux)<br>
<br>
glibc currently pulls sys/sysmacros.h into sys/types.h, but this may<br>
change in a future release.<br>
<br>
<a href=3D"https://sourceware.org/ml/libc-alpha/2015-11/msg00253.html" rel=
=3D"noreferrer" target=3D"_blank">https://sourceware.org/ml/libc-alpha/2015=
-11/msg00253.html</a><br>
---<br>
=C2=A0<a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_blank">=
configure.ac</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 3 ++-<br>
=C2=A0grub-core/osdep/devmapper/getroot.c=C2=A0 | 6 ++++++<br>
=C2=A0grub-core/osdep/devmapper/hostdisk.c | 5 +++++<br>
=C2=A0grub-core/osdep/linux/getroot.c=C2=A0 =C2=A0 =C2=A0 | 6 ++++++<br>
=C2=A0grub-core/osdep/unix/getroot.c=C2=A0 =C2=A0 =C2=A0 =C2=A0| 4 +++-<br>
=C2=A05 files changed, 22 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/<a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_=
blank">configure.ac</a> b/<a href=3D"http://configure.ac" rel=3D"noreferrer=
" target=3D"_blank">configure.ac</a><br>
index 57e1713..9ddfc53 100644<br>
--- a/<a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_blank">=
configure.ac</a><br>
+++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_blank">=
configure.ac</a><br>
@@ -388,7 +388,8 @@ fi<br>
<br>
=C2=A0# Check for functions and headers.<br>
=C2=A0AC_CHECK_FUNCS(posix_memalign memalign getextmntent)<br>
-AC_CHECK_HEADERS(sys/param.h sys/mount.h sys/mnttab.h sys/mkdev.h limits.h=
)<br>
+AC_CHECK_HEADERS(sys/param.h sys/mount.h sys/mnttab.h limits.h)<br>
+AC_HEADER_MAJOR<br>
<br>
=C2=A0AC_CHECK_MEMBERS([struct statfs.f_fstypename],,,[$ac_includes_default=
<br>
=C2=A0#include &lt;sys/param.h&gt;<br>
diff --git a/grub-core/osdep/devmapper/getroot.c b/grub-core/osdep/devmappe=
r/getroot.c<br>
index 05eda50..72e5582 100644<br>
--- a/grub-core/osdep/devmapper/getroot.c<br>
+++ b/grub-core/osdep/devmapper/getroot.c<br>
@@ -40,6 +40,12 @@<br>
=C2=A0#include &lt;limits.h&gt;<br>
=C2=A0#endif<br>
<br>
+#if defined(MAJOR_IN_MKDEV)<br>
+#include &lt;sys/mkdev.h&gt;<br>
+#elif defined(MAJOR_IN_SYSMACROS)<br>
+#include &lt;sys/sysmacros.h&gt;<br>
+#endif<br>
+<br>
=C2=A0#include &lt;libdevmapper.h&gt;<br>
<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
diff --git a/grub-core/osdep/devmapper/hostdisk.c b/grub-core/osdep/devmapp=
er/hostdisk.c<br>
index 19c1101..a697bcb 100644<br>
--- a/grub-core/osdep/devmapper/hostdisk.c<br>
+++ b/grub-core/osdep/devmapper/hostdisk.c<br>
@@ -24,6 +24,11 @@<br>
=C2=A0#include &lt;errno.h&gt;<br>
=C2=A0#include &lt;limits.h&gt;<br>
<br>
+#if defined(MAJOR_IN_MKDEV)<br>
+#include &lt;sys/mkdev.h&gt;<br>
+#elif defined(MAJOR_IN_SYSMACROS)<br>
+#include &lt;sys/sysmacros.h&gt;<br>
+#endif<br>
<br>
=C2=A0#ifdef HAVE_DEVICE_MAPPER<br>
=C2=A0# include &lt;libdevmapper.h&gt;<br>
diff --git a/grub-core/osdep/linux/getroot.c b/grub-core/osdep/linux/getroo=
t.c<br>
index 10480b6..09e7e6e 100644<br>
--- a/grub-core/osdep/linux/getroot.c<br>
+++ b/grub-core/osdep/linux/getroot.c<br>
@@ -35,6 +35,12 @@<br>
=C2=A0#include &lt;limits.h&gt;<br>
=C2=A0#endif<br>
<br>
+#if defined(MAJOR_IN_MKDEV)<br>
+#include &lt;sys/mkdev.h&gt;<br>
+#elif defined(MAJOR_IN_SYSMACROS)<br>
+#include &lt;sys/sysmacros.h&gt;<br>
+#endif<br>
+<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
=C2=A0#include &lt;sys/ioctl.h&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* ioct=
l */<br>
=C2=A0#include &lt;sys/mount.h&gt;<br>
diff --git a/grub-core/osdep/unix/getroot.c b/grub-core/osdep/unix/getroot.=
c<br>
index 1079a91..4bf37b0 100644<br>
--- a/grub-core/osdep/unix/getroot.c<br>
+++ b/grub-core/osdep/unix/getroot.c<br>
@@ -51,8 +51,10 @@<br>
=C2=A0#endif<br>
<br>
=C2=A0#include &lt;sys/types.h&gt;<br>
-#if defined(HAVE_SYS_MKDEV_H)<br>
+#if defined(MAJOR_IN_MKDEV)<br>
=C2=A0#include &lt;sys/mkdev.h&gt;<br>
+#elif defined(MAJOR_IN_SYSMACROS)<br>
+#include &lt;sys/sysmacros.h&gt;<br>
=C2=A0#endif<br>
<br>
=C2=A0#if defined(HAVE_LIBZFS) &amp;&amp; defined(HAVE_LIBNVPAIR)<br>
--<br>
2.8.1<br>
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

--047d7b4504e41530f80530bc3ac0--

