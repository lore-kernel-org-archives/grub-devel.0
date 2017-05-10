Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8Zfm-0006tD-9a
	for mharc-grub-devel@gnu.org; Wed, 10 May 2017 18:01:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42093)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8Zfk-0006t6-16
	for grub-devel@gnu.org; Wed, 10 May 2017 18:01:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8Zff-000604-FX
	for grub-devel@gnu.org; Wed, 10 May 2017 18:01:24 -0400
Received: from mail-yb0-x243.google.com ([2607:f8b0:4002:c09::243]:34228)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d8Zff-0005yS-8a
	for grub-devel@gnu.org; Wed, 10 May 2017 18:01:23 -0400
Received: by mail-yb0-x243.google.com with SMTP id l192so330567ybl.1
	for <grub-devel@gnu.org>; Wed, 10 May 2017 15:01:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=Dbr6VLA0OZRUGJT/xUpt3tAD5VWuu5X6P8z03/pTIu8=;
	b=k6oH4aE6ySd3zNjsWPbo7snSDNn/QzT15PdjchyEA0sOugeBRCY0GR3I7KRpfj4Iss
	Y2QlMZDzbUsjr0RCATgMr6GX+qzjvfn1MKJA7pZLm42vjBRNy9EpRvbULmdCYbH4ynLh
	eneENqKwSzhS4LPeCsNrBzBpnllPoJHy9WOW1iYrGGD3VsvetNT13WfOfOzsJQUQ4Ikp
	r3APPd2gqoNnoxoN/+AR2kLIb7KEnQ9CJdy0SbHliUKgyu4jGXfDaRn8olVT7djy4I/S
	HdzR6u7FXH6wPSdWnzGtJJioBNi+jN2KGJti1h5qlUxQj2FF50UdId9BKOfnVL5okwQH
	o/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=Dbr6VLA0OZRUGJT/xUpt3tAD5VWuu5X6P8z03/pTIu8=;
	b=uUtPwwn3YCrChAPpsxpl2/WrGlHurw/3i0c6jVmQzCTqkTYs31wc1fNhVxpD5oAVHb
	eY+RzbACXbMxCrYAyOLtW/queJgfxCCfQqLzyNnme/t1u512QNRgDJUGEuWfYh2u0Ihu
	VjGe0Ki9DwNV7IdEfjacY5e2zcP5ULkYFJjA7JBdxL13d/9RvKAUkJV2ViZYUQDdZ6CL
	KCeg0xWg1fjP62GGlVUeE0jOO1Oq9zBv1liNqKrBi3URFKJLKIJ98Z6lXppQJJaQq5E/
	2wWAVyZuC6BzDIU/xlrNFG6SIjuDWnqDvvQQQB/VkFjC0ESeJegLT42ggkE564iq2zug
	hokQ==
X-Gm-Message-State: AODbwcDAMAD22eTJCK8Y9yMfLIztQR41j1xidLxmVZ6QgU4SDYxJc9vL
	xQqIsEZZ0sTqRitNcZgT8esuYrh+6w==
X-Received: by 10.37.196.69 with SMTP id u66mr7010703ybf.11.1494453680055;
	Wed, 10 May 2017 15:01:20 -0700 (PDT)
MIME-Version: 1.0
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
	<CAEaD8JN9xTYJ+XY-CmYut43OX2d=OgmmUOfOB5rqoj-rUW2V8A@mail.gmail.com>
	<CADyBb7sFqne8ZtJyNTnFde_R48DmS0-sGmBpcOg9wiFzr3v9Fw@mail.gmail.com>
In-Reply-To: <CADyBb7sFqne8ZtJyNTnFde_R48DmS0-sGmBpcOg9wiFzr3v9Fw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 10 May 2017 22:01:09 +0000
Message-ID: <CAEaD8JN=aqWOPfDGUo23wzBp0TmT3jzOiZsA1ewmTrZfYCKJLA@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] * util/grub.d/20_linux_xen.in: Add xen_boot
	command support for aarch64
To: Fu Wei <fu.wei@linaro.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Jon Masters <jcm@redhat.com>, 
	Julien Grall <julien.grall@arm.com>,
	Leif Lindholm <leif.lindholm@linaro.org>, 
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Stefano Stabellini <sstabellini@kernel.org>, 
	The development of GNU GRUB <grub-devel@gnu.org>, arvidjaar@gmail.com,
	ian.campbell@docker.com, xen-devel@lists.xensource.com
Content-Type: multipart/alternative; boundary=94eb2c054ae4bbabbe054f329c2d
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
X-List-Received-Date: Wed, 10 May 2017 22:01:29 -0000

--94eb2c054ae4bbabbe054f329c2d
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, May 9, 2017, 11:02 Fu Wei <fu.wei@linaro.org> wrote:

> Hi Vladimir
>
> On 9 May 2017 at 14:59, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
> wrote:
> >
> >
> > Le Tue, May 2, 2017 =C3=A0 9:06 AM, <fu.wei@linaro.org> a =C3=A9crit :
> >>
> >> From: Fu Wei <fu.wei@linaro.org>
> >>
> >> This patch adds the support of xen_boot command for aarch64:
> >>     xen_hypervisor
> >>     xen_module
> >> These two commands are only for aarch64, since it has its own protocol
> and
> >> commands to boot xen hypervisor and Dom0, but not multiboot.
> >>
> >> For other architectures, they are still using multiboot and module
> >> commands.
> >>
> >> Signed-off-by: Fu Wei <fu.wei@linaro.org>
> >> ---
> >>  util/grub.d/20_linux_xen.in | 13 ++++++++++---
> >>  1 file changed, 10 insertions(+), 3 deletions(-)
> >>
> >> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
> >> index c48af94..9777719 100644
> >> --- a/util/grub.d/20_linux_xen.in
> >> +++ b/util/grub.d/20_linux_xen.in
> >> @@ -122,16 +122,16 @@ linux_entry ()
> >>          else
> >>              xen_rm_opts=3D"no-real-mode edd=3Doff"
> >>          fi
> >> -       multiboot       ${rel_xen_dirname}/${xen_basename} placeholder
> >> ${xen_args} \${xen_rm_opts}
> >> +       ${xen_loader}   ${rel_xen_dirname}/${xen_basename} placeholder
> >> ${xen_args} \${xen_rm_opts}
> >>         echo    '$(echo "$lmessage" | grub_quote)'
> >> -       module  ${rel_dirname}/${basename} placeholder
> >> root=3D${linux_root_device_thisversion} ro ${args}
> >> +       ${module_loader}        ${rel_dirname}/${basename} placeholder
> >> root=3D${linux_root_device_thisversion} ro ${args}
> >>  EOF
> >>    if test -n "${initrd}" ; then
> >>      # TRANSLATORS: ramdisk isn't identifier. Should be translated.
> >>      message=3D"$(gettext_printf "Loading initial ramdisk ...")"
> >>      sed "s/^/$submenu_indentation/" << EOF
> >>         echo    '$(echo "$message" | grub_quote)'
> >> -       module  --nounzip   ${rel_dirname}/${initrd}
> >> +       ${module_loader}        --nounzip   ${rel_dirname}/${initrd}
> >>  EOF
> >>    fi
> >>    sed "s/^/$submenu_indentation/" << EOF
> >> @@ -206,6 +206,13 @@ while [ "x${xen_list}" !=3D "x" ] ; do
> >>      if [ "x$is_top_level" !=3D xtrue ]; then
> >>         echo "  submenu '$(gettext_printf "Xen hypervisor, version %s"
> >> "${xen_version}" | grub_quote)' \$menuentry_id_option
> >> 'xen-hypervisor-$xen_version-$boot_device_id' {"
> >>      fi
> >> +    if [ "x$machine" !=3D xaarch64 ]; then
> >
> > Machine of grub-mkconfig doesn't necessarily match the kernel. Think of
> > chroot or of having 32-bit userspace with 64-bit kernel. Better to do
> this
> > on runtime. I know, it's not very nice but the whole grub-mkconfig is
> > trouble that needs redesign that I'm working on.
>
> So if we need to do this at run time(in grub shell), can I use
> "grub_cpu" variable instead?
>
Yes, you can. Another possibility, probably better, is to check actual file
type, see grub-file

>
> Thanks!
>
> >>
> >> +       xen_loader=3D"multiboot"
> >> +       module_loader=3D"module"
> >> +    else
> >> +       xen_loader=3D"xen_hypervisor"
> >> +       module_loader=3D"xen_module"
> >> +    fi
> >>      while [ "x$list" !=3D "x" ] ; do
> >>         linux=3D`version_find_latest $list`
> >>         gettext_printf "Found linux image: %s\n" "$linux" >&2
> >> --
> >> 2.9.3
> >>
> >
>
>
>
> --
> Best regards,
>
> Fu Wei
> Software Engineer
> Red Hat
>

--94eb2c054ae4bbabbe054f329c2d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, May 9, 2017, 11=
:02 Fu Wei &lt;<a href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&g=
t; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">Hi Vladimir<br>
<br>
On 9 May 2017 at 14:59, Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=
=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt; w=
rote:<br>
&gt;<br>
&gt;<br>
&gt; Le Tue, May 2, 2017 =C3=A0 9:06 AM, &lt;<a href=3D"mailto:fu.wei@linar=
o.org" target=3D"_blank">fu.wei@linaro.org</a>&gt; a =C3=A9crit :<br>
&gt;&gt;<br>
&gt;&gt; From: Fu Wei &lt;<a href=3D"mailto:fu.wei@linaro.org" target=3D"_b=
lank">fu.wei@linaro.org</a>&gt;<br>
&gt;&gt;<br>
&gt;&gt; This patch adds the support of xen_boot command for aarch64:<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0xen_hypervisor<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0xen_module<br>
&gt;&gt; These two commands are only for aarch64, since it has its own prot=
ocol and<br>
&gt;&gt; commands to boot xen hypervisor and Dom0, but not multiboot.<br>
&gt;&gt;<br>
&gt;&gt; For other architectures, they are still using multiboot and module=
<br>
&gt;&gt; commands.<br>
&gt;&gt;<br>
&gt;&gt; Signed-off-by: Fu Wei &lt;<a href=3D"mailto:fu.wei@linaro.org" tar=
get=3D"_blank">fu.wei@linaro.org</a>&gt;<br>
&gt;&gt; ---<br>
&gt;&gt;=C2=A0 util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D"norefe=
rrer" target=3D"_blank">20_linux_xen.in</a> | 13 ++++++++++---<br>
&gt;&gt;=C2=A0 1 file changed, 10 insertions(+), 3 deletions(-)<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D=
"noreferrer" target=3D"_blank">20_linux_xen.in</a> b/util/grub.d/<a href=3D=
"http://20_linux_xen.in" rel=3D"noreferrer" target=3D"_blank">20_linux_xen.=
in</a><br>
&gt;&gt; index c48af94..9777719 100644<br>
&gt;&gt; --- a/util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D"norefe=
rrer" target=3D"_blank">20_linux_xen.in</a><br>
&gt;&gt; +++ b/util/grub.d/<a href=3D"http://20_linux_xen.in" rel=3D"norefe=
rrer" target=3D"_blank">20_linux_xen.in</a><br>
&gt;&gt; @@ -122,16 +122,16 @@ linux_entry ()<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 xen_rm_opts=3D&quo=
t;no-real-mode edd=3Doff&quot;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fi<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0multiboot=C2=A0 =C2=A0 =C2=A0 =C2=A0${=
rel_xen_dirname}/${xen_basename} placeholder<br>
&gt;&gt; ${xen_args} \${xen_rm_opts}<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0${xen_loader}=C2=A0 =C2=A0${rel_xen_di=
rname}/${xen_basename} placeholder<br>
&gt;&gt; ${xen_args} \${xen_rm_opts}<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo=C2=A0 =C2=A0 &#39;$(echo &qu=
ot;$lmessage&quot; | grub_quote)&#39;<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0module=C2=A0 ${rel_dirname}/${basename=
} placeholder<br>
&gt;&gt; root=3D${linux_root_device_thisversion} ro ${args}<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0${module_loader}=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 ${rel_dirname}/${basename} placeholder<br>
&gt;&gt; root=3D${linux_root_device_thisversion} ro ${args}<br>
&gt;&gt;=C2=A0 EOF<br>
&gt;&gt;=C2=A0 =C2=A0 if test -n &quot;${initrd}&quot; ; then<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 # TRANSLATORS: ramdisk isn&#39;t identifier. S=
hould be translated.<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 message=3D&quot;$(gettext_printf &quot;Loading=
 initial ramdisk ...&quot;)&quot;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 sed &quot;s/^/$submenu_indentation/&quot; &lt;=
&lt; EOF<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo=C2=A0 =C2=A0 &#39;$(echo &qu=
ot;$message&quot; | grub_quote)&#39;<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0module=C2=A0 --nounzip=C2=A0 =C2=A0${r=
el_dirname}/${initrd}<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0${module_loader}=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 --nounzip=C2=A0 =C2=A0${rel_dirname}/${initrd}<br>
&gt;&gt;=C2=A0 EOF<br>
&gt;&gt;=C2=A0 =C2=A0 fi<br>
&gt;&gt;=C2=A0 =C2=A0 sed &quot;s/^/$submenu_indentation/&quot; &lt;&lt; EO=
F<br>
&gt;&gt; @@ -206,6 +206,13 @@ while [ &quot;x${xen_list}&quot; !=3D &quot;x=
&quot; ] ; do<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 if [ &quot;x$is_top_level&quot; !=3D xtrue ]; =
then<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;=C2=A0 submenu &#39;$(=
gettext_printf &quot;Xen hypervisor, version %s&quot;<br>
&gt;&gt; &quot;${xen_version}&quot; | grub_quote)&#39; \$menuentry_id_optio=
n<br>
&gt;&gt; &#39;xen-hypervisor-$xen_version-$boot_device_id&#39; {&quot;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 fi<br>
&gt;&gt; +=C2=A0 =C2=A0 if [ &quot;x$machine&quot; !=3D xaarch64 ]; then<br=
>
&gt;<br>
&gt; Machine of grub-mkconfig doesn&#39;t necessarily match the kernel. Thi=
nk of<br>
&gt; chroot or of having 32-bit userspace with 64-bit kernel. Better to do =
this<br>
&gt; on runtime. I know, it&#39;s not very nice but the whole grub-mkconfig=
 is<br>
&gt; trouble that needs redesign that I&#39;m working on.<br>
<br>
So if we need to do this at run time(in grub shell), can I use<br>
&quot;grub_cpu&quot; variable instead?<br></blockquote></div><div>Yes, you =
can. Another possibility, probably better, is to check actual file type, se=
e grub-file</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Thanks!<br>
<br>
&gt;&gt;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0xen_loader=3D&quot;multiboot&quot;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0module_loader=3D&quot;module&quot;<br>
&gt;&gt; +=C2=A0 =C2=A0 else<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0xen_loader=3D&quot;xen_hypervisor&quot=
;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0module_loader=3D&quot;xen_module&quot;=
<br>
&gt;&gt; +=C2=A0 =C2=A0 fi<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 while [ &quot;x$list&quot; !=3D &quot;x&quot; =
] ; do<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0linux=3D`version_find_latest $lis=
t`<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gettext_printf &quot;Found linux =
image: %s\n&quot; &quot;$linux&quot; &gt;&amp;2<br>
&gt;&gt; --<br>
&gt;&gt; 2.9.3<br>
&gt;&gt;<br>
&gt;<br>
<br>
<br>
<br>
--<br>
Best regards,<br>
<br>
Fu Wei<br>
Software Engineer<br>
Red Hat<br>
</blockquote></div>

--94eb2c054ae4bbabbe054f329c2d--

