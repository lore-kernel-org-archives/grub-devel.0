Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d7z7w-0000hi-Fz
	for mharc-grub-devel@gnu.org; Tue, 09 May 2017 03:00:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55214)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d7z7p-0000en-C9
	for grub-devel@gnu.org; Tue, 09 May 2017 03:00:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d7z7o-0005Sh-9X
	for grub-devel@gnu.org; Tue, 09 May 2017 03:00:01 -0400
Received: from mail-yb0-x243.google.com ([2607:f8b0:4002:c09::243]:34521)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d7z7o-0005SZ-3k
	for grub-devel@gnu.org; Tue, 09 May 2017 03:00:00 -0400
Received: by mail-yb0-x243.google.com with SMTP id l192so2916277ybl.1
	for <grub-devel@gnu.org>; Mon, 08 May 2017 23:59:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=U48bQ6y7/5oARg8X5UOOEvCaZRRrK8GozEitSzU24Vw=;
	b=NKC3pQG9fRo5KXoIHN95JC53cw3uiXZmwXkLGCFtxaSk+AeJWoY7/fIMWekuu7pPLK
	w2BAj2Kl5i1yKItQvcCskn9FB6ZNF52yFjX5rY4/Y9xCjj2MVZFMRVAGerLvK1K+EwSG
	c6nibbyqfvI6MsNolLmk71P5j6nGwIrOXfC+m7XSH2TLyiFOAKi003aibHiKfhfWDoOR
	vV7SFZjAi1rnZrU2msfUS+pSFcVxPN9ro5eLdE1LxTwv2hOq6JhXCgPtd0zaEICZ3sN4
	EkKlGBgtA+NjDI9HkOeH1ofGKWArGzEK++0rOL5M08famo1bZfWsNn32Q7Dbzi214qET
	P+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=U48bQ6y7/5oARg8X5UOOEvCaZRRrK8GozEitSzU24Vw=;
	b=M0B57F7f7xKVilmzUuimab2MoBBLLoLyu4uFo32SbR65joYK3HLMqdaWjjqyUA3z9E
	WqBd2+dUv4iibTYFTKg8wLLGtT/Y78djrvVyKn5guhR1AglREiNV8NJOrOpSA0eiwm+h
	KfqpXg9uJkBpQ4ofjWUsC8zm8qX5uoD9kQgd/aPVQJDuXc/eNxkEkwthMzq787O+o2Fd
	62x83VEvQvepPk8XdFdFgmxWC02yX0wZaoyuurRHpF0G1wZ/oFeT9okDPB+9wWgTrLPY
	tgnba4Nv+QyGBZ59cmMrJTgtYdc1hSdmfOVuCj1DksZAMrSMUvv1heel+lUMmD/+ZxT8
	KNBg==
X-Gm-Message-State: AODbwcC+BQ+Wjy7OG9kUoHtODCXoaYWEwqqB1Ir6ZD8GD5LmjwS9tVYd
	++I+38TppJDWcYcS40IWVyBUxloTcw==
X-Received: by 10.37.207.205 with SMTP id f196mr13917281ybg.93.1494313199414; 
	Mon, 08 May 2017 23:59:59 -0700 (PDT)
MIME-Version: 1.0
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
In-Reply-To: <20170502070627.11389-3-fu.wei@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 09 May 2017 06:59:48 +0000
Message-ID: <CAEaD8JN9xTYJ+XY-CmYut43OX2d=OgmmUOfOB5rqoj-rUW2V8A@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] * util/grub.d/20_linux_xen.in: Add xen_boot
	command support for aarch64
To: fu.wei@linaro.org, dkiper@net-space.pl, grub-devel@gnu.org, 
	arvidjaar@gmail.com
Cc: linaro-uefi@lists.linaro.org, Ian.Campbell@citrix.com, 
	julien.grall@arm.com, xen-devel@lists.xensource.com, jcm@redhat.com, 
	leif.lindholm@linaro.org, sstabellini@kernel.org
Content-Type: multipart/alternative; boundary=94eb2c05a3646f3586054f11e7cb
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::243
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
X-List-Received-Date: Tue, 09 May 2017 07:00:07 -0000

--94eb2c05a3646f3586054f11e7cb
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le Tue, May 2, 2017 =C3=A0 9:06 AM, <fu.wei@linaro.org> a =C3=A9crit :

> From: Fu Wei <fu.wei@linaro.org>
>
> This patch adds the support of xen_boot command for aarch64:
>     xen_hypervisor
>     xen_module
> These two commands are only for aarch64, since it has its own protocol an=
d
> commands to boot xen hypervisor and Dom0, but not multiboot.
>
> For other architectures, they are still using multiboot and module
> commands.
>
> Signed-off-by: Fu Wei <fu.wei@linaro.org>
> ---
>  util/grub.d/20_linux_xen.in | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
> index c48af94..9777719 100644
> --- a/util/grub.d/20_linux_xen.in
> +++ b/util/grub.d/20_linux_xen.in
> @@ -122,16 +122,16 @@ linux_entry ()
>          else
>              xen_rm_opts=3D"no-real-mode edd=3Doff"
>          fi
> -       multiboot       ${rel_xen_dirname}/${xen_basename} placeholder
> ${xen_args} \${xen_rm_opts}
> +       ${xen_loader}   ${rel_xen_dirname}/${xen_basename} placeholder
> ${xen_args} \${xen_rm_opts}
>         echo    '$(echo "$lmessage" | grub_quote)'
> -       module  ${rel_dirname}/${basename} placeholder
> root=3D${linux_root_device_thisversion} ro ${args}
> +       ${module_loader}        ${rel_dirname}/${basename} placeholder
> root=3D${linux_root_device_thisversion} ro ${args}
>  EOF
>    if test -n "${initrd}" ; then
>      # TRANSLATORS: ramdisk isn't identifier. Should be translated.
>      message=3D"$(gettext_printf "Loading initial ramdisk ...")"
>      sed "s/^/$submenu_indentation/" << EOF
>         echo    '$(echo "$message" | grub_quote)'
> -       module  --nounzip   ${rel_dirname}/${initrd}
> +       ${module_loader}        --nounzip   ${rel_dirname}/${initrd}
>  EOF
>    fi
>    sed "s/^/$submenu_indentation/" << EOF
> @@ -206,6 +206,13 @@ while [ "x${xen_list}" !=3D "x" ] ; do
>      if [ "x$is_top_level" !=3D xtrue ]; then
>         echo "  submenu '$(gettext_printf "Xen hypervisor, version %s"
> "${xen_version}" | grub_quote)' \$menuentry_id_option
> 'xen-hypervisor-$xen_version-$boot_device_id' {"
>      fi
> +    if [ "x$machine" !=3D xaarch64 ]; then
>
Machine of grub-mkconfig doesn't necessarily match the kernel. Think of
chroot or of having 32-bit userspace with 64-bit kernel. Better to do this
on runtime. I know, it's not very nice but the whole grub-mkconfig is
trouble that needs redesign that I'm working on.

> +       xen_loader=3D"multiboot"
> +       module_loader=3D"module"
> +    else
> +       xen_loader=3D"xen_hypervisor"
> +       module_loader=3D"xen_module"
> +    fi
>      while [ "x$list" !=3D "x" ] ; do
>         linux=3D`version_find_latest $list`
>         gettext_printf "Found linux image: %s\n" "$linux" >&2
> --
> 2.9.3
>
>

--94eb2c05a3646f3586054f11e7cb
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Tue, May 2, 2017 =C3=A0=C2=A09:06 AM, &lt;<a href=3D"mailto:fu.wei@linar=
o.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">From: Fu Wei &lt;<a href=3D"mailto:fu.wei@linaro.org" tar=
get=3D"_blank">fu.wei@linaro.org</a>&gt;<br>
<br>
This patch adds the support of xen_boot command for aarch64:<br>
=C2=A0 =C2=A0 xen_hypervisor<br>
=C2=A0 =C2=A0 xen_module<br>
These two commands are only for aarch64, since it has its own protocol and<=
br>
commands to boot xen hypervisor and Dom0, but not multiboot.<br>
<br>
For other architectures, they are still using multiboot and module<br>
commands.<br>
<br>
Signed-off-by: Fu Wei &lt;<a href=3D"mailto:fu.wei@linaro.org" target=3D"_b=
lank">fu.wei@linaro.org</a>&gt;<br>
---<br>
=C2=A0util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D"noreferrer" tar=
get=3D"_blank">20_linux_xen.in</a> | 13 ++++++++++---<br>
=C2=A01 file changed, 10 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D"noreferr=
er" target=3D"_blank">20_linux_xen.in</a> b/util/grub.d/<a href=3D"http://2=
0_linux_xen.in" rel=3D"noreferrer" target=3D"_blank">20_linux_xen.in</a><br=
>
index c48af94..9777719 100644<br>
--- a/util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D"noreferrer" tar=
get=3D"_blank">20_linux_xen.in</a><br>
+++ b/util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D"noreferrer" tar=
get=3D"_blank">20_linux_xen.in</a><br>
@@ -122,16 +122,16 @@ linux_entry ()<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xen_rm_opts=3D&quot;no-real=
-mode edd=3Doff&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fi<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0multiboot=C2=A0 =C2=A0 =C2=A0 =C2=A0${rel_xen_d=
irname}/${xen_basename} placeholder ${xen_args} \${xen_rm_opts}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0${xen_loader}=C2=A0 =C2=A0${rel_xen_dirname}/${=
xen_basename} placeholder ${xen_args} \${xen_rm_opts}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo=C2=A0 =C2=A0 &#39;$(echo &quot;$lmessage&q=
uot; | grub_quote)&#39;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0module=C2=A0 ${rel_dirname}/${basename} placeho=
lder root=3D${linux_root_device_thisversion} ro ${args}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0${module_loader}=C2=A0 =C2=A0 =C2=A0 =C2=A0 ${r=
el_dirname}/${basename} placeholder root=3D${linux_root_device_thisversion}=
 ro ${args}<br>
=C2=A0EOF<br>
=C2=A0 =C2=A0if test -n &quot;${initrd}&quot; ; then<br>
=C2=A0 =C2=A0 =C2=A0# TRANSLATORS: ramdisk isn&#39;t identifier. Should be =
translated.<br>
=C2=A0 =C2=A0 =C2=A0message=3D&quot;$(gettext_printf &quot;Loading initial =
ramdisk ...&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0sed &quot;s/^/$submenu_indentation/&quot; &lt;&lt; EOF<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo=C2=A0 =C2=A0 &#39;$(echo &quot;$message&qu=
ot; | grub_quote)&#39;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0module=C2=A0 --nounzip=C2=A0 =C2=A0${rel_dirnam=
e}/${initrd}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0${module_loader}=C2=A0 =C2=A0 =C2=A0 =C2=A0 --n=
ounzip=C2=A0 =C2=A0${rel_dirname}/${initrd}<br>
=C2=A0EOF<br>
=C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0sed &quot;s/^/$submenu_indentation/&quot; &lt;&lt; EOF<br>
@@ -206,6 +206,13 @@ while [ &quot;x${xen_list}&quot; !=3D &quot;x&quot; ] =
; do<br>
=C2=A0 =C2=A0 =C2=A0if [ &quot;x$is_top_level&quot; !=3D xtrue ]; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;=C2=A0 submenu &#39;$(gettext_printf=
 &quot;Xen hypervisor, version %s&quot; &quot;${xen_version}&quot; | grub_q=
uote)&#39; \$menuentry_id_option &#39;xen-hypervisor-$xen_version-$boot_dev=
ice_id&#39; {&quot;<br>
=C2=A0 =C2=A0 =C2=A0fi<br>
+=C2=A0 =C2=A0 if [ &quot;x$machine&quot; !=3D xaarch64 ]; then<br></blockq=
uote><div>Machine of grub-mkconfig doesn&#39;t necessarily match the kernel=
. Think of chroot or of having 32-bit userspace with 64-bit kernel. Better =
to do this on runtime. I know, it&#39;s not very nice but the whole grub-mk=
config is trouble that needs redesign that I&#39;m working on.</div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0xen_loader=3D&quot;multiboot&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0module_loader=3D&quot;module&quot;<br>
+=C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0xen_loader=3D&quot;xen_hypervisor&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0module_loader=3D&quot;xen_module&quot;<br>
+=C2=A0 =C2=A0 fi<br>
=C2=A0 =C2=A0 =C2=A0while [ &quot;x$list&quot; !=3D &quot;x&quot; ] ; do<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 linux=3D`version_find_latest $list`<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 gettext_printf &quot;Found linux image: %s\n&qu=
ot; &quot;$linux&quot; &gt;&amp;2<br>
--<br>
2.9.3<br>
<br>
</blockquote></div></div>

--94eb2c05a3646f3586054f11e7cb--

