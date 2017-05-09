Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d81c2-00080z-OR
	for mharc-grub-devel@gnu.org; Tue, 09 May 2017 05:39:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35659)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d81bz-0007yE-As
	for grub-devel@gnu.org; Tue, 09 May 2017 05:39:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d81by-0000kE-Ah
	for grub-devel@gnu.org; Tue, 09 May 2017 05:39:19 -0400
Received: from mail-it0-x22c.google.com ([2607:f8b0:4001:c0b::22c]:36759)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1d81by-0000jl-4z
	for grub-devel@gnu.org; Tue, 09 May 2017 05:39:18 -0400
Received: by mail-it0-x22c.google.com with SMTP id o5so1851304ith.1
	for <grub-devel@gnu.org>; Tue, 09 May 2017 02:39:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=UoyuFtyqwKw+CNUzfVNODxDZsXRjK7zitc2KSnNR04I=;
	b=HrZuBbizoLlWFqJdMD/yFLf1bU7r2+eglF8F6glXuhqB7Y3tmeXtAuxn2qValR1u+7
	vA/5DjeyD3mwJ6qt/l8Jr1l2DEhy8IF9PG1zN+KGzTUsfkrF5auHyKWBP6zyavia3eEN
	ZkV5LQw1z73nr7JBU1lTlLAOWHYZYV+9mjfoo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=UoyuFtyqwKw+CNUzfVNODxDZsXRjK7zitc2KSnNR04I=;
	b=G8xy4tl71zeigCSc0YyTR0uG+dxCM1flIVnNAZJrd+VITfxH7NKyBdQRAIxk4Pfk7e
	rITnU43SvNHbZm0/0va9KxmsUmw0WXqMmvbV54+Xh09jAutZpabXB/H9DaK+X9KO8Opb
	A19K6gYV9uzyR/+8EG+Md3UKF1LBhDW8as4H+5AkBQry1BTeVz+/WA+Kzcs4qJ92Bz4X
	WGB0LaO3dSIm5UABucsBuqFmVqAUkcJ+uQ74/OJgu8PT7KqiY28dtu8ovPmniD0MKKp3
	yPAN+JR2pJBD38Ldi8dzPU2UNX+YJMObVpasU7t7VmmXJZKHDnBuKXBIjfZWx1ewnTRe
	hGAA==
X-Gm-Message-State: AODbwcAfmNVN/cXcV9jgwpHHRhqJLH/XkFw/8VWSICWoxbLmOQAx3B3K
	6+qx5a0wpXO9CnuV+MshB5GgzdR/cF/b
X-Received: by 10.36.23.6 with SMTP id 6mr349616ith.40.1494322757243; Tue, 09
	May 2017 02:39:17 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.154.71 with HTTP; Tue, 9 May 2017 02:39:16 -0700 (PDT)
In-Reply-To: <CADyBb7sFqne8ZtJyNTnFde_R48DmS0-sGmBpcOg9wiFzr3v9Fw@mail.gmail.com>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
	<CAEaD8JN9xTYJ+XY-CmYut43OX2d=OgmmUOfOB5rqoj-rUW2V8A@mail.gmail.com>
	<CADyBb7sFqne8ZtJyNTnFde_R48DmS0-sGmBpcOg9wiFzr3v9Fw@mail.gmail.com>
From: Fu Wei <fu.wei@linaro.org>
Date: Tue, 9 May 2017 17:39:16 +0800
Message-ID: <CADyBb7vL7kFc-vWJ7t=GGWYXO0D5bzKDCaxDy0vpC2o+2Mr3Bw@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] * util/grub.d/20_linux_xen.in: Add xen_boot
	command support for aarch64
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>, arvidjaar@gmail.com, 
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Julien Grall <julien.grall@arm.com>, 
	xen-devel@lists.xensource.com, Jon Masters <jcm@redhat.com>, 
	Leif Lindholm <leif.lindholm@linaro.org>,
	Stefano Stabellini <sstabellini@kernel.org>, ian.campbell@docker.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::22c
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
X-List-Received-Date: Tue, 09 May 2017 09:39:20 -0000

Hi Vladimir

On 9 May 2017 at 17:02, Fu Wei <fu.wei@linaro.org> wrote:
> Hi Vladimir
>
> On 9 May 2017 at 14:59, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>=
 wrote:
>>
>>
>> Le Tue, May 2, 2017 =C3=A0 9:06 AM, <fu.wei@linaro.org> a =C3=A9crit :
>>>
>>> From: Fu Wei <fu.wei@linaro.org>
>>>
>>> This patch adds the support of xen_boot command for aarch64:
>>>     xen_hypervisor
>>>     xen_module
>>> These two commands are only for aarch64, since it has its own protocol =
and
>>> commands to boot xen hypervisor and Dom0, but not multiboot.
>>>
>>> For other architectures, they are still using multiboot and module
>>> commands.
>>>
>>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>>> ---
>>>  util/grub.d/20_linux_xen.in | 13 ++++++++++---
>>>  1 file changed, 10 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
>>> index c48af94..9777719 100644
>>> --- a/util/grub.d/20_linux_xen.in
>>> +++ b/util/grub.d/20_linux_xen.in
>>> @@ -122,16 +122,16 @@ linux_entry ()
>>>          else
>>>              xen_rm_opts=3D"no-real-mode edd=3Doff"
>>>          fi
>>> -       multiboot       ${rel_xen_dirname}/${xen_basename} placeholder
>>> ${xen_args} \${xen_rm_opts}
>>> +       ${xen_loader}   ${rel_xen_dirname}/${xen_basename} placeholder
>>> ${xen_args} \${xen_rm_opts}
>>>         echo    '$(echo "$lmessage" | grub_quote)'
>>> -       module  ${rel_dirname}/${basename} placeholder
>>> root=3D${linux_root_device_thisversion} ro ${args}
>>> +       ${module_loader}        ${rel_dirname}/${basename} placeholder
>>> root=3D${linux_root_device_thisversion} ro ${args}
>>>  EOF
>>>    if test -n "${initrd}" ; then
>>>      # TRANSLATORS: ramdisk isn't identifier. Should be translated.
>>>      message=3D"$(gettext_printf "Loading initial ramdisk ...")"
>>>      sed "s/^/$submenu_indentation/" << EOF
>>>         echo    '$(echo "$message" | grub_quote)'
>>> -       module  --nounzip   ${rel_dirname}/${initrd}
>>> +       ${module_loader}        --nounzip   ${rel_dirname}/${initrd}
>>>  EOF
>>>    fi
>>>    sed "s/^/$submenu_indentation/" << EOF
>>> @@ -206,6 +206,13 @@ while [ "x${xen_list}" !=3D "x" ] ; do
>>>      if [ "x$is_top_level" !=3D xtrue ]; then
>>>         echo "  submenu '$(gettext_printf "Xen hypervisor, version %s"
>>> "${xen_version}" | grub_quote)' \$menuentry_id_option
>>> 'xen-hypervisor-$xen_version-$boot_device_id' {"
>>>      fi
>>> +    if [ "x$machine" !=3D xaarch64 ]; then
>>
>> Machine of grub-mkconfig doesn't necessarily match the kernel. Think of
>> chroot or of having 32-bit userspace with 64-bit kernel. Better to do th=
is
>> on runtime. I know, it's not very nice but the whole grub-mkconfig is
>> trouble that needs redesign that I'm working on.
>
> So if we need to do this at run time(in grub shell), can I use
> "grub_cpu" variable instead?

Dose this patch make sense to you?

diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
index c48af94..0c26cbb 100644
--- a/util/grub.d/20_linux_xen.in
+++ b/util/grub.d/20_linux_xen.in
@@ -122,16 +122,23 @@ linux_entry ()
         else
             xen_rm_opts=3D"no-real-mode edd=3Doff"
         fi
-       multiboot       ${rel_xen_dirname}/${xen_basename} placeholder
${xen_args} \${xen_rm_opts}
+        if [ "x\$grub_cpu" !=3D xarm64 ]; then
+            xen_loader=3D"multiboot"
+            module_loader=3D"module"
+        else
+            xen_loader=3D"xen_hypervisor"
+            module_loader=3D"xen_module"
+        fi
+        \${xen_loader} ${rel_xen_dirname}/${xen_basename} placeholder
${xen_args} \${xen_rm_opts}
        echo    '$(echo "$lmessage" | grub_quote)'
-       module  ${rel_dirname}/${basename} placeholder
root=3D${linux_root_device_thisversion} ro ${args}
+        \${module_loader}      ${rel_dirname}/${basename} placeholder
root=3D${linux_root_device_thisversion} ro ${args}
 EOF
   if test -n "${initrd}" ; then
     # TRANSLATORS: ramdisk isn't identifier. Should be translated.
     message=3D"$(gettext_printf "Loading initial ramdisk ...")"
     sed "s/^/$submenu_indentation/" << EOF
        echo    '$(echo "$message" | grub_quote)'
-       module  --nounzip   ${rel_dirname}/${initrd}
+        \${module_loader} --nounzip    ${rel_dirname}/${initrd}
 EOF
   fi
   sed "s/^/$submenu_indentation/" << EOF


>
> Thanks!
>
>>>
>>> +       xen_loader=3D"multiboot"
>>> +       module_loader=3D"module"
>>> +    else
>>> +       xen_loader=3D"xen_hypervisor"
>>> +       module_loader=3D"xen_module"
>>> +    fi
>>>      while [ "x$list" !=3D "x" ] ; do
>>>         linux=3D`version_find_latest $list`
>>>         gettext_printf "Found linux image: %s\n" "$linux" >&2
>>> --
>>> 2.9.3
>>>
>>
>
>
>
> --
> Best regards,
>
> Fu Wei
> Software Engineer
> Red Hat



--=20
Best regards,

Fu Wei
Software Engineer
Red Hat

