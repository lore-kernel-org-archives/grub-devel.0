Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8p2S-0006i9-Rl
	for mharc-grub-devel@gnu.org; Thu, 11 May 2017 10:25:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60405)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d8p2Q-0006hr-Ic
	for grub-devel@gnu.org; Thu, 11 May 2017 10:25:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d8p2P-0000Ep-62
	for grub-devel@gnu.org; Thu, 11 May 2017 10:25:54 -0400
Received: from mail-it0-x232.google.com ([2607:f8b0:4001:c0b::232]:35285)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1d8p2O-0000Dn-Vz
	for grub-devel@gnu.org; Thu, 11 May 2017 10:25:53 -0400
Received: by mail-it0-x232.google.com with SMTP id c15so44692595ith.0
	for <grub-devel@gnu.org>; Thu, 11 May 2017 07:25:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=lqErLKf7XEmoN20Wgq9gSRdKKnTCjxN7j9f6BD7vj5U=;
	b=KbIVB+1gO5K8VdGzFtL+1PPVb+QVddWU4xka/JV8dihYd7mb39SRxk8mgl9cQWO1hv
	9k56+Rq4MknueK45sgyRQR3jOS/1yydxYvHo4I/Ew8fTP1HV2xFRY5JV5ILKLd3t0aza
	DRAy/OABqqlHY23ZfyJHeklcvSECLEt4wCXJk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=lqErLKf7XEmoN20Wgq9gSRdKKnTCjxN7j9f6BD7vj5U=;
	b=DYwmjh1ibWHMJ1Ivoxjz5mLSZguH9TD91wLFATNZeuNexWrT/Oo6UA01i8O2y/DmmH
	HhbzEKphAYlUV0uIQDw/3K1iSXZLC4RaMCt7dcBDUWP15frOFsG+ZcDeCKs8fN0gY3JW
	V330BcfozcVc3MP2yi64KgtPeSUbF1vAjlsY1a795ymkHTmPdTPn1GuhIDR2PCQTxhNT
	sItgMIW4d9inc+RVdWF+JwjfVIKeAXmB3e257LHQfblDlVm6oyfdOTNfBhxILKXu62Vk
	W54xx0aXjZKigrLGcPrDookguLXbZ3Wh1OIX7c+nasgv6WzoEfLV3LYrnL4cmUu5mpEq
	8bjQ==
X-Gm-Message-State: AODbwcBGT/MFmfoLUqKmWavbxAQmRDLQqbG06929p1N+ItjqnYraLLf/
	0FduQqI+q6PL5AT79yb94n3XLqY3kNVcjug=
X-Received: by 10.36.60.132 with SMTP id m126mr6746473ita.113.1494512751922;
	Thu, 11 May 2017 07:25:51 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.154.71 with HTTP; Thu, 11 May 2017 07:25:51 -0700 (PDT)
In-Reply-To: <CAEaD8JN=aqWOPfDGUo23wzBp0TmT3jzOiZsA1ewmTrZfYCKJLA@mail.gmail.com>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
	<CAEaD8JN9xTYJ+XY-CmYut43OX2d=OgmmUOfOB5rqoj-rUW2V8A@mail.gmail.com>
	<CADyBb7sFqne8ZtJyNTnFde_R48DmS0-sGmBpcOg9wiFzr3v9Fw@mail.gmail.com>
	<CAEaD8JN=aqWOPfDGUo23wzBp0TmT3jzOiZsA1ewmTrZfYCKJLA@mail.gmail.com>
From: Fu Wei <fu.wei@linaro.org>
Date: Thu, 11 May 2017 22:25:51 +0800
Message-ID: <CADyBb7uecdFLF7kjOuVqwtPKLW14pL5s+CdECxm9RuYUGUWbFA@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] * util/grub.d/20_linux_xen.in: Add xen_boot
	command support for aarch64
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, Jon Masters <jcm@redhat.com>, 
	Julien Grall <julien.grall@arm.com>,
	Leif Lindholm <leif.lindholm@linaro.org>, 
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Stefano Stabellini <sstabellini@kernel.org>, 
	The development of GNU GRUB <grub-devel@gnu.org>, arvidjaar@gmail.com,
	ian.campbell@docker.com, xen-devel@lists.xensource.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::232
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
X-List-Received-Date: Thu, 11 May 2017 14:25:55 -0000

Hi Vladimir,

On 11 May 2017 at 06:01, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
> On Tue, May 9, 2017, 11:02 Fu Wei <fu.wei@linaro.org> wrote:
>>
>> Hi Vladimir
>>
>> On 9 May 2017 at 14:59, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com=
>
>> wrote:
>> >
>> >
>> > Le Tue, May 2, 2017 =C3=A0 9:06 AM, <fu.wei@linaro.org> a =C3=A9crit :
>> >>
>> >> From: Fu Wei <fu.wei@linaro.org>
>> >>
>> >> This patch adds the support of xen_boot command for aarch64:
>> >>     xen_hypervisor
>> >>     xen_module
>> >> These two commands are only for aarch64, since it has its own protoco=
l
>> >> and
>> >> commands to boot xen hypervisor and Dom0, but not multiboot.
>> >>
>> >> For other architectures, they are still using multiboot and module
>> >> commands.
>> >>
>> >> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>> >> ---
>> >>  util/grub.d/20_linux_xen.in | 13 ++++++++++---
>> >>  1 file changed, 10 insertions(+), 3 deletions(-)
>> >>
>> >> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.i=
n
>> >> index c48af94..9777719 100644
>> >> --- a/util/grub.d/20_linux_xen.in
>> >> +++ b/util/grub.d/20_linux_xen.in
>> >> @@ -122,16 +122,16 @@ linux_entry ()
>> >>          else
>> >>              xen_rm_opts=3D"no-real-mode edd=3Doff"
>> >>          fi
>> >> -       multiboot       ${rel_xen_dirname}/${xen_basename} placeholde=
r
>> >> ${xen_args} \${xen_rm_opts}
>> >> +       ${xen_loader}   ${rel_xen_dirname}/${xen_basename} placeholde=
r
>> >> ${xen_args} \${xen_rm_opts}
>> >>         echo    '$(echo "$lmessage" | grub_quote)'
>> >> -       module  ${rel_dirname}/${basename} placeholder
>> >> root=3D${linux_root_device_thisversion} ro ${args}
>> >> +       ${module_loader}        ${rel_dirname}/${basename} placeholde=
r
>> >> root=3D${linux_root_device_thisversion} ro ${args}
>> >>  EOF
>> >>    if test -n "${initrd}" ; then
>> >>      # TRANSLATORS: ramdisk isn't identifier. Should be translated.
>> >>      message=3D"$(gettext_printf "Loading initial ramdisk ...")"
>> >>      sed "s/^/$submenu_indentation/" << EOF
>> >>         echo    '$(echo "$message" | grub_quote)'
>> >> -       module  --nounzip   ${rel_dirname}/${initrd}
>> >> +       ${module_loader}        --nounzip   ${rel_dirname}/${initrd}
>> >>  EOF
>> >>    fi
>> >>    sed "s/^/$submenu_indentation/" << EOF
>> >> @@ -206,6 +206,13 @@ while [ "x${xen_list}" !=3D "x" ] ; do
>> >>      if [ "x$is_top_level" !=3D xtrue ]; then
>> >>         echo "  submenu '$(gettext_printf "Xen hypervisor, version %s=
"
>> >> "${xen_version}" | grub_quote)' \$menuentry_id_option
>> >> 'xen-hypervisor-$xen_version-$boot_device_id' {"
>> >>      fi
>> >> +    if [ "x$machine" !=3D xaarch64 ]; then
>> >
>> > Machine of grub-mkconfig doesn't necessarily match the kernel. Think o=
f
>> > chroot or of having 32-bit userspace with 64-bit kernel. Better to do
>> > this
>> > on runtime. I know, it's not very nice but the whole grub-mkconfig is
>> > trouble that needs redesign that I'm working on.
>>
>> So if we need to do this at run time(in grub shell), can I use
>> "grub_cpu" variable instead?
>
> Yes, you can. Another possibility, probably better, is to check actual fi=
le
> type, see grub-file

Very good idea, will do in my v8 patchset, will send v8 in a day.

>>
>>
>> Thanks!
>>
>> >>
>> >> +       xen_loader=3D"multiboot"
>> >> +       module_loader=3D"module"
>> >> +    else
>> >> +       xen_loader=3D"xen_hypervisor"
>> >> +       module_loader=3D"xen_module"
>> >> +    fi
>> >>      while [ "x$list" !=3D "x" ] ; do
>> >>         linux=3D`version_find_latest $list`
>> >>         gettext_printf "Found linux image: %s\n" "$linux" >&2
>> >> --
>> >> 2.9.3
>> >>
>> >
>>
>>
>>
>> --
>> Best regards,
>>
>> Fu Wei
>> Software Engineer
>> Red Hat



--=20
Best regards,

Fu Wei
Software Engineer
Red Hat

