Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bMup5-0001Q4-Rx
	for mharc-grub-devel@gnu.org; Tue, 12 Jul 2016 06:21:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37869)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bMup3-0001NW-RR
	for grub-devel@gnu.org; Tue, 12 Jul 2016 06:21:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bMup0-00010I-Lo
	for grub-devel@gnu.org; Tue, 12 Jul 2016 06:21:49 -0400
Received: from foss.arm.com ([217.140.101.70]:56952)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bMup0-00010E-FO
	for grub-devel@gnu.org; Tue, 12 Jul 2016 06:21:46 -0400
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 585F928;
	Tue, 12 Jul 2016 03:22:49 -0700 (PDT)
Received: from [10.1.215.28] (e108454-lin.cambridge.arm.com [10.1.215.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 173B73F387;
	Tue, 12 Jul 2016 03:21:43 -0700 (PDT)
Subject: Re: [PATCH v5 3/4] * util/grub.d/20_linux_xen.in: Add xen_boot
	command support
To: fu.wei@linaro.org, grub-devel@gnu.org, arvidjaar@gmail.com,
	phcoder@gmail.com
References: <1467827637-14508-1-git-send-email-fu.wei@linaro.org>
	<1467827637-14508-4-git-send-email-fu.wei@linaro.org>
Cc: linaro-uefi@lists.linaro.org, xen-devel@lists.xensource.com,
	jcm@redhat.com, leif.lindholm@linaro.org, sstabellini@kernel.org
From: Julien Grall <julien.grall@arm.com>
Message-ID: <5784C4B6.6070601@arm.com>
Date: Tue, 12 Jul 2016 11:21:42 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.8.0
MIME-Version: 1.0
In-Reply-To: <1467827637-14508-4-git-send-email-fu.wei@linaro.org>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 217.140.101.70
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
X-List-Received-Date: Tue, 12 Jul 2016 10:21:51 -0000

Hi Fu Wei,

On 06/07/16 18:53, fu.wei@linaro.org wrote:
> From: Fu Wei <fu.wei@linaro.org>
>
> This patch adds the support of xen_boot command:
>      xen_hypervisor
>      xen_module
>
> Also add a new "feature_xen_boot" to indicate this grub support
> xen_boot command.
>
> Signed-off-by: Fu Wei <fu.wei@linaro.org>
> ---
>   grub-core/normal/main.c     |  2 +-
>   util/grub.d/20_linux_xen.in | 13 ++++++++++---
>   2 files changed, 11 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> index 78a70a8..3402a05 100644
> --- a/grub-core/normal/main.c
> +++ b/grub-core/normal/main.c
> @@ -488,7 +488,7 @@ static const char *features[] = {
>     "feature_chainloader_bpb", "feature_ntldr", "feature_platform_search_hint",
>     "feature_default_font_path", "feature_all_video_module",
>     "feature_menuentry_id", "feature_menuentry_options", "feature_200_final",
> -  "feature_nativedisk_cmd", "feature_timeout_style"
> +  "feature_nativedisk_cmd", "feature_timeout_style", "feature_xen_boot"
>   };
>
>   GRUB_MOD_INIT(normal)
> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
> index c48af94..6a88a39 100644
> --- a/util/grub.d/20_linux_xen.in
> +++ b/util/grub.d/20_linux_xen.in
> @@ -122,16 +122,23 @@ linux_entry ()
>           else
>               xen_rm_opts="no-real-mode edd=off"
>           fi
> -	multiboot	${rel_xen_dirname}/${xen_basename} placeholder ${xen_args} \${xen_rm_opts}
> +        if [ "x\$feature_xen_boot" != xy ]; then
> +            xen_loader="multiboot"
> +            module_loader="module"
> +        else
> +            xen_loader="xen_hypervisor"
> +            module_loader="xen_module"
> +        fi
> +	\${xen_loader}	${rel_xen_dirname}/${xen_basename} placeholder ${xen_args} \${xen_rm_opts}

What is the coding style for grub? This line is using hard tabs, but the 
previous one are using soft tab.

>   	echo	'$(echo "$lmessage" | grub_quote)'
> -	module	${rel_dirname}/${basename} placeholder root=${linux_root_device_thisversion} ro ${args}
> +	\${module_loader}	${rel_dirname}/${basename} placeholder root=${linux_root_device_thisversion} ro ${args}
>   EOF
>     if test -n "${initrd}" ; then
>       # TRANSLATORS: ramdisk isn't identifier. Should be translated.
>       message="$(gettext_printf "Loading initial ramdisk ...")"
>       sed "s/^/$submenu_indentation/" << EOF
>   	echo	'$(echo "$message" | grub_quote)'
> -	module	--nounzip   ${rel_dirname}/${initrd}
> +	\${module_loader} --nounzip	${rel_dirname}/${initrd}
>   EOF
>     fi
>     sed "s/^/$submenu_indentation/" << EOF
>

Regards,

-- 
Julien Grall

