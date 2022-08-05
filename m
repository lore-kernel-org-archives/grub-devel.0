Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oJpQ1-0004cc-JT
	for mharc-grub-devel@gnu.org; Fri, 05 Aug 2022 00:58:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35402)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oJpQ0-0004cR-4Y
 for grub-devel@gnu.org; Fri, 05 Aug 2022 00:58:40 -0400
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35]:40622)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oJpPx-0006hg-TD
 for grub-devel@gnu.org; Fri, 05 Aug 2022 00:58:39 -0400
Received: by mail-qv1-xf35.google.com with SMTP id i4so1090039qvv.7
 for <grub-devel@gnu.org>; Thu, 04 Aug 2022 21:58:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=3S6KUBpZ9L1/UKkgQkjW9lYPJQjHqs1iFou2izc9kKk=;
 b=Gf8DtVyzEKtGNhI8q56Kltr5OD3LIJYy7JdsQKiflakBYiy8tj465uWKTmCS3w5IIo
 tU2gvL6I0nj9G2b76Ygsn7a24xrVUfEJc0SgR3XjNsK5iCgnI0DCH+YeR+9UkmMG8VKE
 Ykf9O2K9R9FwzGatfmY804o8QLgNSxGUKklcdAVRjOsEoxUbwqee0NJsplMWpOeb4ikf
 BAXRidhQ15SXujP/6Gr1d/Tqqlt4NrM6n0DYF+Bx3mdT80eAwsdM+AyQweUbc1KHkphU
 E7WMs4UocGvINYDwZko2PQewfTLuwerwxPa3fORz1eJRAP2Jt/WIge/RdWTzEpRMCZ/V
 40WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=3S6KUBpZ9L1/UKkgQkjW9lYPJQjHqs1iFou2izc9kKk=;
 b=z47HAbg9C62q4vQfX/Fshg3qvxpbJSPuk4A4ww8Ar/aiDRWSn/v9yxDtveH7+IaGgX
 NdMBo7KvABDzvHOVF0mbWuwRPcPOp/fCu7741D63Q137ZuepIrioGFQ/GMTw5qG5plLP
 Q4M06tQQMFa42Fy7noedaA9iOJ5iYF9Vff/l4X09BVrFs2c3OxKX/4SrMcI3f17X8cWB
 hscfsMsZC9/rSsXRlH/O5q+pF9FGh6R9Jf6o8PMNf1UmHIXEEVTPKFLb4A3sy+i1ZdIP
 Z9b4VapMMuuIHG6gQkEqO6dRbsOEyT1E8WBWtyoDvgBizpPbSc2r6gk8qGYdgYFtmUDO
 c/7Q==
X-Gm-Message-State: ACgBeo0rXTW1zvq6IukX9MwskPrzkbKO07yJYsIvpXHCv8wRZqs6bmpB
 Z/orHCHgRy8rVwPY0cxJLQWwKw==
X-Google-Smtp-Source: AA6agR7/2r9BBqUdLlENLFkWokw65suj4Gx3VuXAlrQ0EEMwXXkwayzWRtsXFQ0R4Qgw9EIRTbfS0g==
X-Received: by 2002:a05:6214:762:b0:473:7fa0:61eb with SMTP id
 f2-20020a056214076200b004737fa061ebmr4335567qvz.100.1659675516201; 
 Thu, 04 Aug 2022 21:58:36 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 j10-20020a05620a410a00b006a65c58db99sm2194831qko.64.2022.08.04.21.58.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 04 Aug 2022 21:58:35 -0700 (PDT)
Date: Thu, 4 Aug 2022 23:58:29 -0500
From: Glenn Washburn <development@efficientek.com>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, daniel.kiper@oracle.com
Subject: Re: [PATCH v7 10/10] tests: add support for LoongArch
Message-ID: <20220804235829.7de86e1c@crass-HP-ZBook-15-G2>
In-Reply-To: <20220804130143.9406-11-wuxiaotian@loongson.cn>
References: <20220804130143.9406-1-wuxiaotian@loongson.cn>
 <20220804130143.9406-11-wuxiaotian@loongson.cn>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf35.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 05 Aug 2022 04:58:40 -0000

On Thu,  4 Aug 2022 21:01:44 +0800
Xiaotian Wu <wuxiaotian@loongson.cn> wrote:

> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> ---
>  tests/ahci_test.in       |  2 +-
>  tests/ehci_test.in       |  2 +-
>  tests/ohci_test.in       |  2 +-
>  tests/pata_test.in       |  2 +-
>  tests/uhci_test.in       |  2 +-
>  tests/util/grub-shell.in | 14 ++++++++++++++
>  6 files changed, 19 insertions(+), 5 deletions(-)
> 
> diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> index 6d2e61d4e..70646a24e 100644
> --- a/tests/ahci_test.in
> +++ b/tests/ahci_test.in
> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>      mips*-arc | mips*-qemu_mips)
>  	exit 77;;
>      # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>  	exit 77;;
>  esac
>  
> diff --git a/tests/ehci_test.in b/tests/ehci_test.in
> index df671b4b6..bf823a5de 100644
> --- a/tests/ehci_test.in
> +++ b/tests/ehci_test.in
> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>      mips*-arc | mips*-qemu_mips)
>  	exit 77;;
>      # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>  	exit 77;;
>  esac
>  
> diff --git a/tests/ohci_test.in b/tests/ohci_test.in
> index 741ad881f..a40d3bc0a 100644
> --- a/tests/ohci_test.in
> +++ b/tests/ohci_test.in
> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>      mips*-arc | mips*-qemu_mips)
>  	exit 77;;
>      # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>  	exit 77;;
>  esac
>  
> diff --git a/tests/pata_test.in b/tests/pata_test.in
> index 31144a8fd..4d0e7d573 100644
> --- a/tests/pata_test.in
> +++ b/tests/pata_test.in
> @@ -33,7 +33,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>      i386-efi)
>  	exit 77;;
>      # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>  	exit 77;;
>      i386-ieee1275)
>  	disk=hdb
> diff --git a/tests/uhci_test.in b/tests/uhci_test.in
> index 5aa5eb726..de199a281 100644
> --- a/tests/uhci_test.in
> +++ b/tests/uhci_test.in
> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>      mips*-arc | mips*-qemu_mips)
>  	exit 77;;
>      # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>  	exit 77;;
>  esac
>  
> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> index 4828afb7c..edf738c2a 100644
> --- a/tests/util/grub-shell.in
> +++ b/tests/util/grub-shell.in
> @@ -194,6 +194,16 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>  	disk="device virtio-blk-device,drive=hd1 -drive if=none,id=hd1,file="
>  	serial_port=efi0
>  	;;
> +    loongarch64-efi)
> +	qemu=qemu-system-loongarch64
> +	boot=hd
> +	console=console
> +	trim=1
> +	qemuopts="-machine virt -cpu la464 -smp 2 -nographic -L ${srcdir} \
> +		  -bios edk2-loongarch64-code.fd $qemuopts"
> +	disk="device virtio-blk-pci,drive=hd1 -drive if=none,id=hd1,file="
> +	serial_port=
> +	;;
>      *)
>  	boot=hd
>  	qemu=qemu-system-i386
> @@ -395,6 +405,8 @@ fi
>  if [ x$boot = xhd ]; then
>      if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm64-efi ] || [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm-efi ]; then
>  	device="device virtio-blk-device,drive=hd0 -drive if=none,id=hd0,file="
> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = loongarch64-efi ]; then
> +	device="device virtio-blk-pci,drive=hd0 -drive if=none,id=hd0,file="

I thought you were going to change hd0 to "grubdisk" (I actually
suggested grubdev, but I think grubdisk is better).

>      elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = mips-arc ]; then
>  	device="hdb "
>      else
> @@ -405,6 +417,8 @@ fi
>  if [ x$boot = xcd ]; then
>      if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm64-efi ] || [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm-efi ]; then
>  	device="device virtio-blk-device,drive=cd0 -drive if=none,id=cd0,media=cdrom,file="
> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = loongarch64-efi ]; then
> +	device="device virtio-blk-pci,drive=cd0 -drive if=none,id=cd0,media=cdrom,file="

Would be nice to change cd0 to "grubcd" also.

Glenn

>      elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = powerpc-ieee1275 ] && [ x$pseries != xy ] ; then
>  	device="-drive if=ide,media=cdrom,file="
>      else

