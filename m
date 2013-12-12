Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vr933-0002cc-Bk
	for mharc-grub-devel@gnu.org; Thu, 12 Dec 2013 11:23:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51447)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vr92q-0002bO-Vv
	for grub-devel@gnu.org; Thu, 12 Dec 2013 11:23:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vr92d-0004rt-Rs
	for grub-devel@gnu.org; Thu, 12 Dec 2013 11:23:24 -0500
Received: from mail-wi0-x234.google.com ([2a00:1450:400c:c05::234]:50736)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vr92d-0004rY-H1
	for grub-devel@gnu.org; Thu, 12 Dec 2013 11:23:11 -0500
Received: by mail-wi0-f180.google.com with SMTP id hn9so2746632wib.7
	for <grub-devel@gnu.org>; Thu, 12 Dec 2013 08:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=T7W6MSmeE4kNyWl0WuFoJWtNBDXY19zin8bWVkh5o1c=;
	b=0DW0U+IILdAbP/AckV1rJ0hXrNXdnwAuiKKNh4fQSKYRKtFiVIcWl91t7o4rm2c0Fe
	0i3NV07qD/CB3ez0NPsxKa/MHv6OjtCzsJqzihYzLzrfEoSJ305Y+UKBchZzP9G5Y+mz
	37ObFpMsHzik5H3umMKwJaXuydg2oiMQTi019+WSd6MNPSfyS7WVEUujUsV7Ln5gfijh
	UWC69IIvb6ykaVwsF7mgTSLkbuNaCe3LmI2Z5kAU3cz+H4XsjVwjdZmIi575XzpF9Ckr
	yC8NHbA+72CYDthNiWKSixw+1lkeXq008EiyuZdZ0+qw5lQC4qOnO4UlKASVmOfzF4nP
	kvPA==
MIME-Version: 1.0
X-Received: by 10.180.14.134 with SMTP id p6mr29917823wic.6.1386865390640;
	Thu, 12 Dec 2013 08:23:10 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Thu, 12 Dec 2013 08:23:10 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Thu, 12 Dec 2013 08:23:10 -0800 (PST)
In-Reply-To: <20131212153755.GE1431@riva.ucam.org>
References: <20131212153643.GA1431@riva.ucam.org>
	<20131212153755.GE1431@riva.ucam.org>
Date: Thu, 12 Dec 2013 17:23:10 +0100
Message-ID: <CAEaD8JM=+FaDwi7H5A5o1tBeNrZ3TKX_7oNXYU=GyeRjmEiwbw@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH 4/4] Improve installation on Xen.
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Colin Watson <cjwatson@ubuntu.com>
Content-Type: multipart/alternative; boundary=f46d04155418f5e66804ed58c2cc
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::234
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org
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
X-List-Received-Date: Thu, 12 Dec 2013 16:23:35 -0000

--f46d04155418f5e66804ed58c2cc
Content-Type: text/plain; charset=ISO-8859-1

This patch would make 32-bit and 64-bit GRUB conflict. This is a valid
usecase as it's possible to make biarch image by having both kernels and
32-bit userspace
On Dec 12, 2013 4:38 PM, "Colin Watson" <cjwatson@ubuntu.com> wrote:

> * util/grub-install.c: Copy core image to GRUBDIR/grub.xen on Xen
> platforms.
> ---
>  ChangeLog           |  7 +++++++
>  util/grub-install.c | 11 +++++++++--
>  2 files changed, 16 insertions(+), 2 deletions(-)
>
> diff --git a/ChangeLog b/ChangeLog
> index 58304f7..f280b59 100644
> --- a/ChangeLog
> +++ b/ChangeLog
> @@ -1,5 +1,12 @@
>  2013-12-12  Colin Watson  <cjwatson@ubuntu.com>
>
> +       Improve installation on Xen.
> +
> +       * util/grub-install.c: Copy core image to GRUBDIR/grub.xen on Xen
> +       platforms.
> +
> +2013-12-12  Colin Watson  <cjwatson@ubuntu.com>
> +
>         Build grub.xen.
>
>         * .gitignore: Add xen.cfg.
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 5d22f90..2da05c2 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -1576,6 +1576,15 @@ main (int argc, char *argv[])
>         }
>        break;
>
> +    case GRUB_INSTALL_PLATFORM_I386_XEN:
> +    case GRUB_INSTALL_PLATFORM_X86_64_XEN:
> +      {
> +       char *dst = grub_util_path_concat (2, grubdir, "grub.xen");
> +       grub_install_copy_file (imgfile, dst, 1);
> +       free (dst);
> +      }
> +      break;
> +
>      case GRUB_INSTALL_PLATFORM_MIPSEL_LOONGSON:
>      case GRUB_INSTALL_PLATFORM_MIPSEL_QEMU_MIPS:
>      case GRUB_INSTALL_PLATFORM_MIPS_QEMU_MIPS:
> @@ -1584,8 +1593,6 @@ main (int argc, char *argv[])
>      case GRUB_INSTALL_PLATFORM_MIPSEL_ARC:
>      case GRUB_INSTALL_PLATFORM_ARM_UBOOT:
>      case GRUB_INSTALL_PLATFORM_I386_QEMU:
> -    case GRUB_INSTALL_PLATFORM_I386_XEN:
> -    case GRUB_INSTALL_PLATFORM_X86_64_XEN:
>        grub_util_warn ("%s",
>                       _("WARNING: no platform-specific install was
> performed"));
>        break;
> --
> 1.8.4.4
>
> _______________________________________________
> Xen-devel mailing list
> Xen-devel@lists.xen.org
> http://lists.xen.org/xen-devel
>

--f46d04155418f5e66804ed58c2cc
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>This patch would make 32-bit and 64-bit GRUB conflict. This is a valid u=
secase as it&#39;s possible to make biarch image by having both kernels and=
 32-bit userspace</p>
<div class=3D"gmail_quote">On Dec 12, 2013 4:38 PM, &quot;Colin Watson&quot=
; &lt;<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com</a>&gt; wr=
ote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
* util/grub-install.c: Copy core image to GRUBDIR/grub.xen on Xen<br>
platforms.<br>
---<br>
=A0ChangeLog =A0 =A0 =A0 =A0 =A0 | =A07 +++++++<br>
=A0util/grub-install.c | 11 +++++++++--<br>
=A02 files changed, 16 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/ChangeLog b/ChangeLog<br>
index 58304f7..f280b59 100644<br>
--- a/ChangeLog<br>
+++ b/ChangeLog<br>
@@ -1,5 +1,12 @@<br>
=A02013-12-12 =A0Colin Watson =A0&lt;<a href=3D"mailto:cjwatson@ubuntu.com"=
>cjwatson@ubuntu.com</a>&gt;<br>
<br>
+ =A0 =A0 =A0 Improve installation on Xen.<br>
+<br>
+ =A0 =A0 =A0 * util/grub-install.c: Copy core image to GRUBDIR/grub.xen on=
 Xen<br>
+ =A0 =A0 =A0 platforms.<br>
+<br>
+2013-12-12 =A0Colin Watson =A0&lt;<a href=3D"mailto:cjwatson@ubuntu.com">c=
jwatson@ubuntu.com</a>&gt;<br>
+<br>
=A0 =A0 =A0 =A0 Build grub.xen.<br>
<br>
=A0 =A0 =A0 =A0 * .gitignore: Add xen.cfg.<br>
diff --git a/util/grub-install.c b/util/grub-install.c<br>
index 5d22f90..2da05c2 100644<br>
--- a/util/grub-install.c<br>
+++ b/util/grub-install.c<br>
@@ -1576,6 +1576,15 @@ main (int argc, char *argv[])<br>
=A0 =A0 =A0 =A0 }<br>
=A0 =A0 =A0 =A0break;<br>
<br>
+ =A0 =A0case GRUB_INSTALL_PLATFORM_I386_XEN:<br>
+ =A0 =A0case GRUB_INSTALL_PLATFORM_X86_64_XEN:<br>
+ =A0 =A0 =A0{<br>
+ =A0 =A0 =A0 char *dst =3D grub_util_path_concat (2, grubdir, &quot;grub.x=
en&quot;);<br>
+ =A0 =A0 =A0 grub_install_copy_file (imgfile, dst, 1);<br>
+ =A0 =A0 =A0 free (dst);<br>
+ =A0 =A0 =A0}<br>
+ =A0 =A0 =A0break;<br>
+<br>
=A0 =A0 =A0case GRUB_INSTALL_PLATFORM_MIPSEL_LOONGSON:<br>
=A0 =A0 =A0case GRUB_INSTALL_PLATFORM_MIPSEL_QEMU_MIPS:<br>
=A0 =A0 =A0case GRUB_INSTALL_PLATFORM_MIPS_QEMU_MIPS:<br>
@@ -1584,8 +1593,6 @@ main (int argc, char *argv[])<br>
=A0 =A0 =A0case GRUB_INSTALL_PLATFORM_MIPSEL_ARC:<br>
=A0 =A0 =A0case GRUB_INSTALL_PLATFORM_ARM_UBOOT:<br>
=A0 =A0 =A0case GRUB_INSTALL_PLATFORM_I386_QEMU:<br>
- =A0 =A0case GRUB_INSTALL_PLATFORM_I386_XEN:<br>
- =A0 =A0case GRUB_INSTALL_PLATFORM_X86_64_XEN:<br>
=A0 =A0 =A0 =A0grub_util_warn (&quot;%s&quot;,<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 _(&quot;WARNING: no platform-sp=
ecific install was performed&quot;));<br>
=A0 =A0 =A0 =A0break;<br>
--<br>
1.8.4.4<br>
<br>
_______________________________________________<br>
Xen-devel mailing list<br>
<a href=3D"mailto:Xen-devel@lists.xen.org">Xen-devel@lists.xen.org</a><br>
<a href=3D"http://lists.xen.org/xen-devel" target=3D"_blank">http://lists.x=
en.org/xen-devel</a><br>
</blockquote></div>

--f46d04155418f5e66804ed58c2cc--

