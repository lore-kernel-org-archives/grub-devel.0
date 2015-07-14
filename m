Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZEzy2-0006vq-QC
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2015 09:09:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41027)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZEzxz-0006vT-8D
	for grub-devel@gnu.org; Tue, 14 Jul 2015 09:09:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZEzxt-0000K9-C5
	for grub-devel@gnu.org; Tue, 14 Jul 2015 09:09:47 -0400
Received: from mail-oi0-f43.google.com ([209.85.218.43]:34838)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZEzxt-0000Jb-6i
	for grub-devel@gnu.org; Tue, 14 Jul 2015 09:09:41 -0400
Received: by oihq81 with SMTP id q81so5921082oih.2
	for <grub-devel@gnu.org>; Tue, 14 Jul 2015 06:09:40 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=FMD3EHA86ryiaBcCQUMObF+uRLU4/cw8SCzH1Fhp0S0=;
	b=jx/rLWtCNqM/nPUzaIJgs91HwiwLSRGWSF+3TPiKD+XjhMGZ+Knfoz24Dn2BloNTHC
	iU4tMlWPaTONQRtwFkIsmG5+nEcS96wKbwJquSNcTru+O3bnMoIgqjoQKifpOaCYQWBg
	agh75MwsTn8e3spbvOIJZnIs+6fAFjvrfrw56zCsUBsCG0NBK4ElxpdN7PmvWSoggcwB
	c43LN1UnKZAzuRXsnR+wsxy/l4nz5hHeclv9WLX0kz2+k2IDEGMv+mXvt/czF88XDsOR
	qVMJTPtYvouYtKKO7kIbPQlbnSKVm0b2dh/rT1vqKI8QIOHHAsaOEVEJ3wyZkTyGpg6g
	FLQw==
X-Gm-Message-State: ALoCoQmHFg+LuU5NhJQDlOifrctgjg3XJe4W3emPtRxuLR7JDOwddxyfQGtuMN5U8D2mM0MgeUq5
MIME-Version: 1.0
X-Received: by 10.182.129.19 with SMTP id ns19mr34432938obb.3.1436879380568;
	Tue, 14 Jul 2015 06:09:40 -0700 (PDT)
Received: by 10.202.3.198 with HTTP; Tue, 14 Jul 2015 06:09:40 -0700 (PDT)
In-Reply-To: <20150714065317.36dc83aa@opensuse.site>
References: <=fu.wei@linaro.org>
	<1436777640-31871-1-git-send-email-fu.wei@linaro.org>
	<1436777640-31871-3-git-send-email-fu.wei@linaro.org>
	<20150714065317.36dc83aa@opensuse.site>
Date: Tue, 14 Jul 2015 21:09:40 +0800
Message-ID: <CADyBb7uM0xRdkxMLkgPDF=Yjo3VL_9H=7H6b6EkwLRxEP+mm7w@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] util/grub.d/20_linux_xen.in: Add arm64 support
From: Fu Wei <fu.wei@linaro.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.218.43
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Stefano Stabellini <stefano.stabellini@eu.citrix.com>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Ryan Harkin <ryan.harkin@linaro.org>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Jon Masters <jcm@redhat.com>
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
X-List-Received-Date: Tue, 14 Jul 2015 13:09:48 -0000

Hi Andrei,

Great thanks for your review.

So Are you suggesting this:
(1) in util/grub.d/20_linux_xen.in, we only use xen_hypervisor/xen_module.
(2) in xen_boot.c, we only register command xen_hypervisor/xen_module.
(3) in grub-core/loader/i386/xen.c, we *add*
---------------
  cmd_xen_hypervisort =3D grub_register_command ("xen_hypervisor", grub_cmd=
_xen,
0, N_("Load Linux."));
  cmd_xen_module =3D grub_register_command ("xen_module", grub_cmd_module,
     0, N_("Load module."));
---------------
(4)in grub-core/loader/multiboot.c, we *add*
---------------
#if defined (__i386__) || defined (__aarch64__)
  cmd_xen_hypervisort =3D
    grub_register_command ("xen_hypervisor", grub_cmd_multiboot,
  0, N_("Load a multiboot kernel."));
  cmd_xen_module =3D
    grub_register_command ("xen_module", grub_cmd_module,
  0, N_("Load a multiboot module."));
#endif
---------------

BTW, from the source code, MIPS isn't supported by multiboot,  IS
supported by multiboot2.

Please correct me. If I misunderstand your suggestion. :-)

Thanks again!


On 14 July 2015 at 11:53, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> =D0=92 Mon, 13 Jul 2015 16:53:59 +0800
> fu.wei@linaro.org =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> From: Fu Wei <fu.wei@linaro.org>
>>
>> This patch adds the support of boot command on arm64 for XEN:
>>     xen_hypervisor
>>     xen_module
>>
>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>> ---
>>  util/grub.d/20_linux_xen.in | 14 +++++++++++---
>>  1 file changed, 11 insertions(+), 3 deletions(-)
>>
>> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
>> index f532fb9..b52c50d 100644
>> --- a/util/grub.d/20_linux_xen.in
>> +++ b/util/grub.d/20_linux_xen.in
>> @@ -120,16 +120,16 @@ linux_entry ()
>>          else
>>              xen_rm_opts=3D"no-real-mode edd=3Doff"
>>          fi
>> -     multiboot       ${rel_xen_dirname}/${xen_basename} placeholder ${x=
en_args} \${xen_rm_opts}
>> +     ${multiboot_cmd}        ${rel_xen_dirname}/${xen_basename} placeho=
lder ${xen_args} \${xen_rm_opts}
>>       echo    '$(echo "$lmessage" | grub_quote)'
>> -     module  ${rel_dirname}/${basename} placeholder root=3D${linux_root=
_device_thisversion} ro ${args}
>> +     ${module_cmd}   ${rel_dirname}/${basename} placeholder root=3D${li=
nux_root_device_thisversion} ro ${args}
>>  EOF
>>    if test -n "${initrd}" ; then
>>      # TRANSLATORS: ramdisk isn't identifier. Should be translated.
>>      message=3D"$(gettext_printf "Loading initial ramdisk ...")"
>>      sed "s/^/$submenu_indentation/" << EOF
>>       echo    '$(echo "$message" | grub_quote)'
>> -     module  --nounzip   ${rel_dirname}/${initrd}
>> +     ${module_cmd}   --nounzip   ${rel_dirname}/${initrd}
>>  EOF
>>    fi
>>    sed "s/^/$submenu_indentation/" << EOF
>> @@ -185,6 +185,14 @@ case "$machine" in
>>      *) GENKERNEL_ARCH=3D"$machine" ;;
>>  esac
>>
>> +if [ "x$machine" !=3D xaarch64 ]; then
>> +     multiboot_cmd=3D"multiboot"
>> +     module_cmd=3D"module"
>> +else
>> +     multiboot_cmd=3D"xen_hypervisor"
>> +     module_cmd=3D"xen_module"
>> +fi
>> +
>
> Strictly speaking, this is boot-time decision. As mentioned by
> Vladimir, better would be to provide alias xen_hypervisor and
> xen_module in multiboot for platforms supporting Xen (is MIPS really
> supported?) and use it consistently.
>
>>  # Extra indentation to add to menu entries in a submenu. We're not in a=
 submenu
>>  # yet, so it's empty. In a submenu it will be equal to '\t' (one tab).
>>  submenu_indentation=3D""
>



--=20
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

