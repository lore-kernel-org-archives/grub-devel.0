Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aRl2V-00041a-Sw
	for mharc-grub-devel@gnu.org; Fri, 05 Feb 2016 13:23:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42636)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aRl2S-00040I-Bf
	for grub-devel@gnu.org; Fri, 05 Feb 2016 13:23:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aRl2Q-00046u-PW
	for grub-devel@gnu.org; Fri, 05 Feb 2016 13:23:24 -0500
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:34174)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aRl2Q-00046q-Ey
	for grub-devel@gnu.org; Fri, 05 Feb 2016 13:23:22 -0500
Received: by mail-wm0-x231.google.com with SMTP id 128so81909898wmz.1
	for <grub-devel@gnu.org>; Fri, 05 Feb 2016 10:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-type;
	bh=h6q6fhFfDDBcgxxmXQ0bxwnLEoHJ+TybDxIfNtKaRpE=;
	b=EEHludeGW9RFJBznj3ETbD19Y75C2gt0VQz++ZJU/238NzBIFdkN/vTY/sM0FD/l/J
	Sinc21s4NY0qx7sBXDamrtyQxZj6P96AQKhSJe0BUfJeLBcczxLltFv4V4mIssxcsVvH
	5iQcs+Xih57EO0D4Cfn+XZHNcjlOWd2qz3l7g+GO310c4pVQsJOIYZz0voA4hEVp9wb1
	d3/LWkoSj+SjStiPGj8Q948+B9t3VTBNi0e5OuoWju7VrHIPAE1SEFt4VKTh+HZueluf
	WXqfs+QJfQRjEebW6xzS3d6xy5JOWX4nU9ABRKlnW8560hzgmXEeRE5spSImq8G9QlZV
	OaiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-type;
	bh=h6q6fhFfDDBcgxxmXQ0bxwnLEoHJ+TybDxIfNtKaRpE=;
	b=f4V22gVtt6WYFploOgZFtFr+6we6IgxTdy5lzh783MDlVDJssxqcilH0Cvty/Wp/mz
	NzUnLhJ1I64gsZAfP0u26vIoCpob7zynx2pADNUcBlC6J2+ziegjWVX0z3AhCk67D/8/
	/Nib9AZBJtaE+JmUUvWgC6XhkkkMFqU0WYCJ5bvIQ5DCSUmLWSqQDC+HO+OeJZV5u3sP
	bYPe4DDSwSebmQKsBaHnz4ZJKxSuWLPRQKaAv2+soKT4HomWEiiTbrtJib1/60wXFKiB
	eQNh+2VUaW3GJtEkWUB1hDSmIwvI4kLOU6ddtmQE9gW98oy8LiOzYAl02ngyBjQoe76v
	9OHw==
X-Gm-Message-State: AG10YOS/qsj85zil7A7tnenNMyQdhcWFSGvhTqM5oCwn0x4AOKTqq0NIfGsesG5gHNthP+RoBK6gh6QDaUd44Q==
X-Received: by 10.28.46.82 with SMTP id u79mr40305009wmu.67.1454696601578;
	Fri, 05 Feb 2016 10:23:21 -0800 (PST)
MIME-Version: 1.0
References: <1454668980-25352-1-git-send-email-list@eworm.de>
In-Reply-To: <1454668980-25352-1-git-send-email-list@eworm.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 05 Feb 2016 18:23:11 +0000
Message-ID: <CAEaD8JMOJcfVgZZXTih4A2JmCS9S8KJQ8=jeR4tOUDmed0f+2w@mail.gmail.com>
Subject: Re: [PATCH 1/1] support loading of custom initrd images
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1142406031765b052b09f266
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
Cc: Christian Hesse <mail@eworm.de>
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
X-List-Received-Date: Fri, 05 Feb 2016 18:23:26 -0000

--001a1142406031765b052b09f266
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

What is the name of ucode? What takes care of putting it under /boot? Can
we just add ucode if it's under standard name under /boot and not have
extra config? Ucode is something highly technical and we don't want user to
bother about it

Le ven. 5 f=C3=A9vr. 2016 12:20, Christian Hesse <list@eworm.de> a =C3=A9cr=
it :

> From: Christian Hesse <mail@eworm.de>
>
> Signed-off-by: Christian Hesse <mail@eworm.de>
> ---
>  docs/grub.texi          |  6 ++++++
>  util/grub-mkconfig.in   |  1 +
>  util/grub.d/10_linux.in | 16 +++++++++-------
>  3 files changed, 16 insertions(+), 7 deletions(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 0afdd8c..f65647c 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -1398,6 +1398,12 @@ for all respectively normal entries.
>  The values of these options replace the values of
> @samp{GRUB_CMDLINE_LINUX}
>  and @samp{GRUB_CMDLINE_LINUX_DEFAULT} for Linux and Xen menu entries.
>
> +@item GRUB_CUSTOM_INITRD
> +Give custom initrd images to be loaded in addition to the initrd image
> +found for the kernel. One use case is to load Intel ucode image.
> +
> +This expects a space separated list of initrd images in @samp{/boot}.
> +
>  @item GRUB_DISABLE_LINUX_UUID
>  Normally, @command{grub-mkconfig} will generate menu entries that use
>  universally-unique identifiers (UUIDs) to identify the root filesystem t=
o
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index 3183744..bbe9e62 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -211,6 +211,7 @@ export GRUB_DEFAULT \
>    GRUB_CMDLINE_NETBSD \
>    GRUB_CMDLINE_NETBSD_DEFAULT \
>    GRUB_CMDLINE_GNUMACH \
> +  GRUB_CUSTOM_INITRD \
>    GRUB_TERMINAL_INPUT \
>    GRUB_TERMINAL_OUTPUT \
>    GRUB_SERIAL_COMMAND \
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index 5a78513..8e060c5 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -136,10 +136,12 @@ EOF
>    if test -n "${initrd}" ; then
>      # TRANSLATORS: ramdisk isn't identifier. Should be translated.
>      message=3D"$(gettext_printf "Loading initial ramdisk ...")"
> -    sed "s/^/$submenu_indentation/" << EOF
> -       echo    '$(echo "$message" | grub_quote)'
> -       initrd  ${rel_dirname}/${initrd}
> -EOF
> +    printf '   %s\n' "echo     '$(echo "$message" | grub_quote)'" | sed
> "s/^/$submenu_indentation/"
> +    printf '   %s ' 'initrd' | sed "s/^/$submenu_indentation/"
> +    for I in "${initrd[@]}"; do
> +       printf ' %s/%s' "${rel_dirname}" "${I}"
> +    done
> +    printf '\n'
>    fi
>    sed "s/^/$submenu_indentation/" << EOF
>  }
> @@ -188,7 +190,7 @@ while [ "x$list" !=3D "x" ] ; do
>    alt_version=3D`echo $version | sed -e "s,\.old$,,g"`
>    linux_root_device_thisversion=3D"${LINUX_ROOT_DEVICE}"
>
> -  initrd=3D
> +  initrd=3D(${GRUB_CUSTOM_INITRD})
>    for i in "initrd.img-${version}" "initrd-${version}.img"
> "initrd-${version}.gz" \
>            "initrd-${version}" "initramfs-${version}.img" \
>            "initrd.img-${alt_version}" "initrd-${alt_version}.img" \
> @@ -198,7 +200,7 @@ while [ "x$list" !=3D "x" ] ; do
>            "initramfs-genkernel-${GENKERNEL_ARCH}-${version}" \
>            "initramfs-genkernel-${GENKERNEL_ARCH}-${alt_version}"; do
>      if test -e "${dirname}/${i}" ; then
> -      initrd=3D"$i"
> +      initrd+=3D("$i")
>        break
>      fi
>    done
> @@ -217,7 +219,7 @@ while [ "x$list" !=3D "x" ] ; do
>    fi
>
>    if test -n "${initrd}" ; then
> -    gettext_printf "Found initrd image: %s\n" "${dirname}/${initrd}" >&2
> +    gettext_printf "Found initrd image(s) in %s: %s\n" "${dirname}"
> "${initrd[*]}" >&2
>    elif test -z "${initramfs}" ; then
>      # "UUID=3D" and "ZFS=3D" magic is parsed by initrd or initramfs.  Si=
nce
> there's
>      # no initrd or builtin initramfs, it can't work here.
> --
> 2.7.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1142406031765b052b09f266
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

What is the name of ucode? What takes care of putting it under /boot? Can w=
e just add ucode if it&#39;s under standard name under /boot and not have e=
xtra config? Ucode is something highly technical and we don&#39;t want user=
 to bother about it<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=
=C2=A0ven. 5 f=C3=A9vr. 2016 12:20,=C2=A0Christian Hesse &lt;<a href=3D"mai=
lto:list@eworm.de">list@eworm.de</a>&gt; a =C3=A9crit=C2=A0:<br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">From: Christian Hesse &lt;<a href=3D"mailto:mail@=
eworm.de" target=3D"_blank">mail@eworm.de</a>&gt;<br>
<br>
Signed-off-by: Christian Hesse &lt;<a href=3D"mailto:mail@eworm.de" target=
=3D"_blank">mail@eworm.de</a>&gt;<br>
---<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 6 ++++++<br>
=C2=A0util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer" target=3D=
"_blank">grub-mkconfig.in</a>=C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer" target=
=3D"_blank">10_linux.in</a> | 16 +++++++++-------<br>
=C2=A03 files changed, 16 insertions(+), 7 deletions(-)<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index 0afdd8c..f65647c 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -1398,6 +1398,12 @@ for all respectively normal entries.<br>
=C2=A0The values of these options replace the values of @samp{GRUB_CMDLINE_=
LINUX}<br>
=C2=A0and @samp{GRUB_CMDLINE_LINUX_DEFAULT} for Linux and Xen menu entries.=
<br>
<br>
+@item GRUB_CUSTOM_INITRD<br>
+Give custom initrd images to be loaded in addition to the initrd image<br>
+found for the kernel. One use case is to load Intel ucode image.<br>
+<br>
+This expects a space separated list of initrd images in @samp{/boot}.<br>
+<br>
=C2=A0@item GRUB_DISABLE_LINUX_UUID<br>
=C2=A0Normally, @command{grub-mkconfig} will generate menu entries that use=
<br>
=C2=A0universally-unique identifiers (UUIDs) to identify the root filesyste=
m to<br>
diff --git a/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer" ta=
rget=3D"_blank">grub-mkconfig.in</a> b/util/<a href=3D"http://grub-mkconfig=
.in" rel=3D"noreferrer" target=3D"_blank">grub-mkconfig.in</a><br>
index 3183744..bbe9e62 100644<br>
--- a/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer" target=3D=
"_blank">grub-mkconfig.in</a><br>
+++ b/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer" target=3D=
"_blank">grub-mkconfig.in</a><br>
@@ -211,6 +211,7 @@ export GRUB_DEFAULT \<br>
=C2=A0 =C2=A0GRUB_CMDLINE_NETBSD \<br>
=C2=A0 =C2=A0GRUB_CMDLINE_NETBSD_DEFAULT \<br>
=C2=A0 =C2=A0GRUB_CMDLINE_GNUMACH \<br>
+=C2=A0 GRUB_CUSTOM_INITRD \<br>
=C2=A0 =C2=A0GRUB_TERMINAL_INPUT \<br>
=C2=A0 =C2=A0GRUB_TERMINAL_OUTPUT \<br>
=C2=A0 =C2=A0GRUB_SERIAL_COMMAND \<br>
diff --git a/util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer" =
target=3D"_blank">10_linux.in</a> b/util/grub.d/<a href=3D"http://10_linux.=
in" rel=3D"noreferrer" target=3D"_blank">10_linux.in</a><br>
index 5a78513..8e060c5 100644<br>
--- a/util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer" target=
=3D"_blank">10_linux.in</a><br>
+++ b/util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer" target=
=3D"_blank">10_linux.in</a><br>
@@ -136,10 +136,12 @@ EOF<br>
=C2=A0 =C2=A0if test -n &quot;${initrd}&quot; ; then<br>
=C2=A0 =C2=A0 =C2=A0# TRANSLATORS: ramdisk isn&#39;t identifier. Should be =
translated.<br>
=C2=A0 =C2=A0 =C2=A0message=3D&quot;$(gettext_printf &quot;Loading initial =
ramdisk ...&quot;)&quot;<br>
-=C2=A0 =C2=A0 sed &quot;s/^/$submenu_indentation/&quot; &lt;&lt; EOF<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0echo=C2=A0 =C2=A0 &#39;$(echo &quot;$message&qu=
ot; | grub_quote)&#39;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0initrd=C2=A0 ${rel_dirname}/${initrd}<br>
-EOF<br>
+=C2=A0 =C2=A0 printf &#39;=C2=A0 =C2=A0%s\n&#39; &quot;echo=C2=A0 =C2=A0 =
=C2=A0&#39;$(echo &quot;$message&quot; | grub_quote)&#39;&quot; | sed &quot=
;s/^/$submenu_indentation/&quot;<br>
+=C2=A0 =C2=A0 printf &#39;=C2=A0 =C2=A0%s &#39; &#39;initrd&#39; | sed &qu=
ot;s/^/$submenu_indentation/&quot;<br>
+=C2=A0 =C2=A0 for I in &quot;${initrd[@]}&quot;; do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0printf &#39; %s/%s&#39; &quot;${rel_dirname}&qu=
ot; &quot;${I}&quot;<br>
+=C2=A0 =C2=A0 done<br>
+=C2=A0 =C2=A0 printf &#39;\n&#39;<br>
=C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0sed &quot;s/^/$submenu_indentation/&quot; &lt;&lt; EOF<br>
=C2=A0}<br>
@@ -188,7 +190,7 @@ while [ &quot;x$list&quot; !=3D &quot;x&quot; ] ; do<br=
>
=C2=A0 =C2=A0alt_version=3D`echo $version | sed -e &quot;s,\.old$,,g&quot;`=
<br>
=C2=A0 =C2=A0linux_root_device_thisversion=3D&quot;${LINUX_ROOT_DEVICE}&quo=
t;<br>
<br>
-=C2=A0 initrd=3D<br>
+=C2=A0 initrd=3D(${GRUB_CUSTOM_INITRD})<br>
=C2=A0 =C2=A0for i in &quot;initrd.img-${version}&quot; &quot;initrd-${vers=
ion}.img&quot; &quot;initrd-${version}.gz&quot; \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;initrd-${version}&quot; &quo=
t;initramfs-${version}.img&quot; \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;initrd.img-${alt_version}&qu=
ot; &quot;initrd-${alt_version}.img&quot; \<br>
@@ -198,7 +200,7 @@ while [ &quot;x$list&quot; !=3D &quot;x&quot; ] ; do<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;initramfs-genkernel-${GENKER=
NEL_ARCH}-${version}&quot; \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;initramfs-genkernel-${GENKER=
NEL_ARCH}-${alt_version}&quot;; do<br>
=C2=A0 =C2=A0 =C2=A0if test -e &quot;${dirname}/${i}&quot; ; then<br>
-=C2=A0 =C2=A0 =C2=A0 initrd=3D&quot;$i&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 initrd+=3D(&quot;$i&quot;)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0break<br>
=C2=A0 =C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0done<br>
@@ -217,7 +219,7 @@ while [ &quot;x$list&quot; !=3D &quot;x&quot; ] ; do<br=
>
=C2=A0 =C2=A0fi<br>
<br>
=C2=A0 =C2=A0if test -n &quot;${initrd}&quot; ; then<br>
-=C2=A0 =C2=A0 gettext_printf &quot;Found initrd image: %s\n&quot; &quot;${=
dirname}/${initrd}&quot; &gt;&amp;2<br>
+=C2=A0 =C2=A0 gettext_printf &quot;Found initrd image(s) in %s: %s\n&quot;=
 &quot;${dirname}&quot; &quot;${initrd[*]}&quot; &gt;&amp;2<br>
=C2=A0 =C2=A0elif test -z &quot;${initramfs}&quot; ; then<br>
=C2=A0 =C2=A0 =C2=A0# &quot;UUID=3D&quot; and &quot;ZFS=3D&quot; magic is p=
arsed by initrd or initramfs.=C2=A0 Since there&#39;s<br>
=C2=A0 =C2=A0 =C2=A0# no initrd or builtin initramfs, it can&#39;t work her=
e.<br>
--<br>
2.7.0<br>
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

--001a1142406031765b052b09f266--

