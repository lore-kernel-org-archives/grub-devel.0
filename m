Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d812T-0003Dh-W4
	for mharc-grub-devel@gnu.org; Tue, 09 May 2017 05:02:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55971)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d812N-0003DG-VC
	for grub-devel@gnu.org; Tue, 09 May 2017 05:02:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d812I-0003sK-27
	for grub-devel@gnu.org; Tue, 09 May 2017 05:02:31 -0400
Received: from mail-it0-x22a.google.com ([2607:f8b0:4001:c0b::22a]:35556)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1d812H-0003r6-Sm
	for grub-devel@gnu.org; Tue, 09 May 2017 05:02:25 -0400
Received: by mail-it0-x22a.google.com with SMTP id c15so1406680ith.0
	for <grub-devel@gnu.org>; Tue, 09 May 2017 02:02:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=svLEgg68lt8t6dZY3dxX5Apppc9l/xjVtztDPbfpIyA=;
	b=gdNQnj2qr+Vqexy1SpAHXuiqGRv1vXLvxYR/gXXtSue4o8tcp6TjAPgAT1Ao3PvGuP
	4dkdHefaCpWoM0UPAvofPWjV/yjQgLcFP11P1nvUMd0L29v095WzCh60SzvhZZPS7JDY
	9L6fT5MiOVIyGIYuibB+Jev3RR/rxBUmO0PJ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=svLEgg68lt8t6dZY3dxX5Apppc9l/xjVtztDPbfpIyA=;
	b=qdpspleBD1UCimjjMBoHIe0XO8u9JlZ2GLA2XOmCYd6IX5ysrzc7mPiQ9v7Zxxl0MM
	xCJZjV8MRUatecbEyCp4Y0uQ0ZOQnbma7XSZssepI+GwKz/m/bCsCHBBnUebC+mhh5ZV
	mIXEI8XJgVnTPQl4LTVN7pDGb/asQ2F8kp4PFaivIVPGqv1bwa02mW8mi/BJbKzlaI9k
	X8frB85qx4XCyeKkKgdS6pJO7EpuFjpZYbFE/lEHssb3hNXbEOMZI26gAFI0QxISit3O
	pFd6QezkixJB0pNHCUMXQ3iXts3T+H+TvP5r+kcXujzVgbNaNDBS1DrzcWzZArttX6tR
	ig6Q==
X-Gm-Message-State: AODbwcCxglEFSKvgKveOj6gT2H377PphQMyuvFThUOIzK0SWYjxTSBil
	JWNKHzi/z7liPwWZwOGR0dfRqs5xCHpK
X-Received: by 10.36.23.6 with SMTP id 6mr264466ith.40.1494320544858; Tue, 09
	May 2017 02:02:24 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.154.71 with HTTP; Tue, 9 May 2017 02:02:24 -0700 (PDT)
In-Reply-To: <CAEaD8JN9xTYJ+XY-CmYut43OX2d=OgmmUOfOB5rqoj-rUW2V8A@mail.gmail.com>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
	<CAEaD8JN9xTYJ+XY-CmYut43OX2d=OgmmUOfOB5rqoj-rUW2V8A@mail.gmail.com>
From: Fu Wei <fu.wei@linaro.org>
Date: Tue, 9 May 2017 17:02:24 +0800
Message-ID: <CADyBb7sFqne8ZtJyNTnFde_R48DmS0-sGmBpcOg9wiFzr3v9Fw@mail.gmail.com>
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
X-Received-From: 2607:f8b0:4001:c0b::22a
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
X-List-Received-Date: Tue, 09 May 2017 09:02:36 -0000

Hi Vladimir

On 9 May 2017 at 14:59, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> w=
rote:
>
>
> Le Tue, May 2, 2017 =C3=A0 9:06 AM, <fu.wei@linaro.org> a =C3=A9crit :
>>
>> From: Fu Wei <fu.wei@linaro.org>
>>
>> This patch adds the support of xen_boot command for aarch64:
>>     xen_hypervisor
>>     xen_module
>> These two commands are only for aarch64, since it has its own protocol a=
nd
>> commands to boot xen hypervisor and Dom0, but not multiboot.
>>
>> For other architectures, they are still using multiboot and module
>> commands.
>>
>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>> ---
>>  util/grub.d/20_linux_xen.in | 13 ++++++++++---
>>  1 file changed, 10 insertions(+), 3 deletions(-)
>>
>> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
>> index c48af94..9777719 100644
>> --- a/util/grub.d/20_linux_xen.in
>> +++ b/util/grub.d/20_linux_xen.in
>> @@ -122,16 +122,16 @@ linux_entry ()
>>          else
>>              xen_rm_opts=3D"no-real-mode edd=3Doff"
>>          fi
>> -       multiboot       ${rel_xen_dirname}/${xen_basename} placeholder
>> ${xen_args} \${xen_rm_opts}
>> +       ${xen_loader}   ${rel_xen_dirname}/${xen_basename} placeholder
>> ${xen_args} \${xen_rm_opts}
>>         echo    '$(echo "$lmessage" | grub_quote)'
>> -       module  ${rel_dirname}/${basename} placeholder
>> root=3D${linux_root_device_thisversion} ro ${args}
>> +       ${module_loader}        ${rel_dirname}/${basename} placeholder
>> root=3D${linux_root_device_thisversion} ro ${args}
>>  EOF
>>    if test -n "${initrd}" ; then
>>      # TRANSLATORS: ramdisk isn't identifier. Should be translated.
>>      message=3D"$(gettext_printf "Loading initial ramdisk ...")"
>>      sed "s/^/$submenu_indentation/" << EOF
>>         echo    '$(echo "$message" | grub_quote)'
>> -       module  --nounzip   ${rel_dirname}/${initrd}
>> +       ${module_loader}        --nounzip   ${rel_dirname}/${initrd}
>>  EOF
>>    fi
>>    sed "s/^/$submenu_indentation/" << EOF
>> @@ -206,6 +206,13 @@ while [ "x${xen_list}" !=3D "x" ] ; do
>>      if [ "x$is_top_level" !=3D xtrue ]; then
>>         echo "  submenu '$(gettext_printf "Xen hypervisor, version %s"
>> "${xen_version}" | grub_quote)' \$menuentry_id_option
>> 'xen-hypervisor-$xen_version-$boot_device_id' {"
>>      fi
>> +    if [ "x$machine" !=3D xaarch64 ]; then
>
> Machine of grub-mkconfig doesn't necessarily match the kernel. Think of
> chroot or of having 32-bit userspace with 64-bit kernel. Better to do thi=
s
> on runtime. I know, it's not very nice but the whole grub-mkconfig is
> trouble that needs redesign that I'm working on.

So if we need to do this at run time(in grub shell), can I use
"grub_cpu" variable instead?

Thanks!

>>
>> +       xen_loader=3D"multiboot"
>> +       module_loader=3D"module"
>> +    else
>> +       xen_loader=3D"xen_hypervisor"
>> +       module_loader=3D"xen_module"
>> +    fi
>>      while [ "x$list" !=3D "x" ] ; do
>>         linux=3D`version_find_latest $list`
>>         gettext_printf "Found linux image: %s\n" "$linux" >&2
>> --
>> 2.9.3
>>
>



--=20
Best regards,

Fu Wei
Software Engineer
Red Hat

