Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jGQmr-0003xl-5v
	for mharc-grub-devel@gnu.org; Mon, 23 Mar 2020 13:22:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48873)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jGQmp-0003tz-BJ
 for grub-devel@gnu.org; Mon, 23 Mar 2020 13:22:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jGQmo-0002dj-9G
 for grub-devel@gnu.org; Mon, 23 Mar 2020 13:22:51 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:33111 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1jGQmo-0002Zg-1n
 for grub-devel@gnu.org; Mon, 23 Mar 2020 13:22:50 -0400
Received: from [192.168.178.35] (unknown [94.134.88.235])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 58DE820644697;
 Mon, 23 Mar 2020 18:22:39 +0100 (CET)
Subject: Re: [PATCH] grub.d: Use linuxefi and initrdefi commands if platform
 is efi
To: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
References: <20200323115315.5941-1-tianjia.zhang@linux.alibaba.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <406b2d72-305e-1ba1-9d7a-00c799378f58@molgen.mpg.de>
Date: Mon, 23 Mar 2020 18:22:39 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200323115315.5941-1-tianjia.zhang@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Mar 2020 17:22:52 -0000

Dear Tianjia,


Am 23.03.20 um 12:53 schrieb Tianjia Zhang:
> When the platform is EFI platform, use 'linuxefi' and 'initrdefi'
> commands instead of 'linux' and 'initrd'.
> 
> Signed-off-by: Jia Zhang <zhang.jia@linux.alibaba.com>
> Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
> ---
>   util/grub.d/10_linux.in | 11 +++++++++--
>   1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index e8b01c0d0..8c5c3dab7 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -138,10 +138,17 @@ linux_entry ()
>       fi
>       printf '%s\n' "${prepare_boot_cache}" | sed "s/^/$submenu_indentation/"
>     fi
> +  if [ "@GRUB_PLATFORM@" != "efi" ] ; then
> +    linux_cmd="linux"
> +    initrd_cmd="initrd"
> +  else
> +    linux_cmd="linuxefi"
> +    initrd_cmd="initrdefi"
> +  fi
>     message="$(gettext_printf "Loading Linux %s ..." ${version})"
>     sed "s/^/$submenu_indentation/" << EOF
>   	echo	'$(echo "$message" | grub_quote)'
> -	linux	${rel_dirname}/${basename} root=${linux_root_device_thisversion} ro ${args}
> +	${linux_cmd}	${rel_dirname}/${basename} root=${linux_root_device_thisversion} ro ${args}
>   EOF
>     if test -n "${initrd}" ; then
>       # TRANSLATORS: ramdisk isn't identifier. Should be translated.
> @@ -152,7 +159,7 @@ EOF
>       done
>       sed "s/^/$submenu_indentation/" << EOF
>   	echo	'$(echo "$message" | grub_quote)'
> -	initrd	$(echo $initrd_path)
> +	${initrd_cmd}	$(echo $initrd_path)
>   EOF
>     fi
>     sed "s/^/$submenu_indentation/" << EOF

What problem does your change address?


Kind regards,

Paul

