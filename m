Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bRxUh-0006Bx-6s
	for mharc-grub-devel@gnu.org; Tue, 26 Jul 2016 04:13:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41954)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1bRxUe-00068I-JQ
	for grub-devel@gnu.org; Tue, 26 Jul 2016 04:13:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1bRxUc-0002LP-7x
	for grub-devel@gnu.org; Tue, 26 Jul 2016 04:13:35 -0400
Received: from mail-io0-x231.google.com ([2607:f8b0:4001:c06::231]:36160)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1bRxUb-0002LL-PL
	for grub-devel@gnu.org; Tue, 26 Jul 2016 04:13:34 -0400
Received: by mail-io0-x231.google.com with SMTP id b62so5208294iod.3
	for <grub-devel@gnu.org>; Tue, 26 Jul 2016 01:13:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=0Ba/wPa5eyJ0pdFLswxPKFkrNtycurWk2xPVE5hPIMk=;
	b=hkZYPCWFQB6q52FCA8w5Z9uhqeg25d6u4XQi55bomxlEFCwH/sWEBaToO1QPDVLprr
	uR3DC5kzvb9oaUDyDLHqwOqxXqROnUiYzJ1Fen7JCm1JH1ouVtrgk3iaVAL8C7aa0wzp
	8AlR4nl6h/gFjJHYH6pqYuzZvQ42tP8a4wAWE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=0Ba/wPa5eyJ0pdFLswxPKFkrNtycurWk2xPVE5hPIMk=;
	b=ZDiSGLPPcJqw2eq3PQB9We8mvUhQJ8/INYzn5sdtqDUOUHhrqdN8SfO6lp6TEXGYUt
	jm62DVWrudg4gYr0HErkKUc16OeT8E1V1EvAQgKg+Q7td9kd+332phQ+3UV0nZ3PgCcp
	gBTF0Yosz/bofCr+5QuC3XpGZ38bCmkjG7MDgCP6cgFmWGzcxv4zPgvm0/FMJnGR6FNz
	65EmFGVyHWvaOzLzEODiT2WLxj/bW+IJGDi71M8OtjFmv/PgxjU8avlUU1tzUjUaowK2
	0kFDKgF1ga37chycMcR8O0KNYxGc128BG9WRgMk0VdhC46YMjENgBrMTKnwis2cCcfTx
	CxQg==
X-Gm-Message-State: AEkoouvxXEvRBmkKhMVlw95piJJVnal0usUxXxFHbtKZ9OUGG54VjZwntQrKnvDATJEM99g9T11aS2o7REEDytuo
X-Received: by 10.157.48.49 with SMTP id d46mr12651045otc.91.1469520813089;
	Tue, 26 Jul 2016 01:13:33 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.202.212.22 with HTTP; Tue, 26 Jul 2016 01:13:32 -0700 (PDT)
In-Reply-To: <5784C4B6.6070601@arm.com>
References: <1467827637-14508-1-git-send-email-fu.wei@linaro.org>
	<1467827637-14508-4-git-send-email-fu.wei@linaro.org>
	<5784C4B6.6070601@arm.com>
From: Fu Wei <fu.wei@linaro.org>
Date: Tue, 26 Jul 2016 16:13:32 +0800
Message-ID: <CADyBb7sZ0Ziw25U0=aGDJeEtOoLm08q+6HXAC=nvZLJSBVBrhQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/4] * util/grub.d/20_linux_xen.in: Add xen_boot
	command support
To: Julien Grall <julien.grall@arm.com>
Cc: grub-devel@gnu.org, arvidjaar@gmail.com, 
	Vladimir Serbinenko <phcoder@gmail.com>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>, 
	xen-devel@lists.xensource.com, Jon Masters <jcm@redhat.com>, 
	Leif Lindholm <leif.lindholm@linaro.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::231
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
X-List-Received-Date: Tue, 26 Jul 2016 08:13:38 -0000

Hi Julien,

On 12 July 2016 at 18:21, Julien Grall <julien.grall@arm.com> wrote:
> Hi Fu Wei,
>
>
> On 06/07/16 18:53, fu.wei@linaro.org wrote:
>>
>> From: Fu Wei <fu.wei@linaro.org>
>>
>> This patch adds the support of xen_boot command:
>>      xen_hypervisor
>>      xen_module
>>
>> Also add a new "feature_xen_boot" to indicate this grub support
>> xen_boot command.
>>
>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>> ---
>>   grub-core/normal/main.c     |  2 +-
>>   util/grub.d/20_linux_xen.in | 13 ++++++++++---
>>   2 files changed, 11 insertions(+), 4 deletions(-)
>>
>> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
>> index 78a70a8..3402a05 100644
>> --- a/grub-core/normal/main.c
>> +++ b/grub-core/normal/main.c
>> @@ -488,7 +488,7 @@ static const char *features[] = {
>>     "feature_chainloader_bpb", "feature_ntldr",
>> "feature_platform_search_hint",
>>     "feature_default_font_path", "feature_all_video_module",
>>     "feature_menuentry_id", "feature_menuentry_options",
>> "feature_200_final",
>> -  "feature_nativedisk_cmd", "feature_timeout_style"
>> +  "feature_nativedisk_cmd", "feature_timeout_style", "feature_xen_boot"
>>   };
>>
>>   GRUB_MOD_INIT(normal)
>> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
>> index c48af94..6a88a39 100644
>> --- a/util/grub.d/20_linux_xen.in
>> +++ b/util/grub.d/20_linux_xen.in
>> @@ -122,16 +122,23 @@ linux_entry ()
>>           else
>>               xen_rm_opts="no-real-mode edd=off"
>>           fi
>> -       multiboot       ${rel_xen_dirname}/${xen_basename} placeholder
>> ${xen_args} \${xen_rm_opts}
>> +        if [ "x\$feature_xen_boot" != xy ]; then
>> +            xen_loader="multiboot"
>> +            module_loader="module"
>> +        else
>> +            xen_loader="xen_hypervisor"
>> +            module_loader="xen_module"
>> +        fi
>> +       \${xen_loader}  ${rel_xen_dirname}/${xen_basename} placeholder
>> ${xen_args} \${xen_rm_opts}
>
>
> What is the coding style for grub? This line is using hard tabs, but the
> previous one are using soft tab.

Thanks for pointing it out, I thinks it should be soft tab,
reason:
(1) GRUB follows the GNU Coding Standards
(2) according to "GNU Hello"( an example of how to follow the GNU
coding standards ),
the shell scripts are using soft tab.

So I will use  soft tab in v6, please check

Thanks

>
>>         echo    '$(echo "$lmessage" | grub_quote)'
>> -       module  ${rel_dirname}/${basename} placeholder
>> root=${linux_root_device_thisversion} ro ${args}
>> +       \${module_loader}       ${rel_dirname}/${basename} placeholder
>> root=${linux_root_device_thisversion} ro ${args}
>>   EOF
>>     if test -n "${initrd}" ; then
>>       # TRANSLATORS: ramdisk isn't identifier. Should be translated.
>>       message="$(gettext_printf "Loading initial ramdisk ...")"
>>       sed "s/^/$submenu_indentation/" << EOF
>>         echo    '$(echo "$message" | grub_quote)'
>> -       module  --nounzip   ${rel_dirname}/${initrd}
>> +       \${module_loader} --nounzip     ${rel_dirname}/${initrd}
>>   EOF
>>     fi
>>     sed "s/^/$submenu_indentation/" << EOF
>>
>
> Regards,
>
> --
> Julien Grall



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat

