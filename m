Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIdyI-0005RS-Qx
	for mharc-grub-devel@gnu.org; Mon, 01 Aug 2022 18:33:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42128)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIdyH-0005QI-O1
 for grub-devel@gnu.org; Mon, 01 Aug 2022 18:33:09 -0400
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c]:45719)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIdyF-0007AX-IM
 for grub-devel@gnu.org; Mon, 01 Aug 2022 18:33:09 -0400
Received: by mail-qv1-xf2c.google.com with SMTP id v2so9512123qvs.12
 for <grub-devel@gnu.org>; Mon, 01 Aug 2022 15:33:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=nuWbf7jobFto8uJzP24WuDgQx9aDIpS8vXsYLkm1qxQ=;
 b=fZGwXQMtMWsPNc7ZsJjkkDmwQX4Rz39gjjw9SEupkfmbGZjK29m2cFSaY5WpiEpoLj
 fVRkVfq4Xjov8Lx34Hb57Iyt+r5ohckizmcVM527SPRlAmOBRnGhCjPl8Q/e3/hNzZyK
 xOW7tARGnt8++FOEcp5ws2CIOjNeLTvxFKsLtWzK7P60kKdWN1xXQ06r4SvZmt+2+Slt
 6m+vmXV3ShGIFzUQrQLLIC79d/WKo5f9vrwzvISr47NKK6e8Pz4KfQrehhLyEr6k0/qE
 v7MMWFqa/R3QJ8RplKXSVOxDTAlwmfqrgyD0BIkOqW0dK6pK5Hs7YpUltlIohOkCj0m+
 0tkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=nuWbf7jobFto8uJzP24WuDgQx9aDIpS8vXsYLkm1qxQ=;
 b=afSxHOqIfYq8z8VGUvb00sVxStsNg/O3zwkpJ+obfzXx6nqBnd9oaczV8qC90Q1grI
 a0IBRj71h1KxfTfVBTpzdOVsf78BXdGYlMaWVOyKY4Hsnrm5TswESOpPmWwbubJSf8uY
 GEJjIzYA6+RP6hMNbNCKc8kv7LjH29cGVR5zr3D8NkQk2YANxZrfR11T/dWS3h4dEpn7
 vIWd5VlOUbk/07R9k3nHHwibqdxzkrfX7rgJNyu9fxWEOaefu1wL00WRTmLrUNsIQ2PB
 2tPhm46UJAIAKUAAVcxS38UrsyaM9jHsEB2h7+8dWwZiRePyNYxXmNsY6xrYpgvsTilE
 vv1Q==
X-Gm-Message-State: ACgBeo2ZvBUp0p34Kqly047Hf5PjGtR8Grjh+e4i/+oQFtq7aNcEZbPh
 XnL8BMmcniE5FOf3ZRVfkk4VTQ==
X-Google-Smtp-Source: AA6agR4Tv8rvS9vVMMhUWAu0cV9z5omQ6hTCOTQkUO1ok1bLfODA0JWv6+fW+owDjKH490znht0cuQ==
X-Received: by 2002:a0c:9c03:0:b0:473:2e3b:509d with SMTP id
 v3-20020a0c9c03000000b004732e3b509dmr16064975qve.131.1659393185911; 
 Mon, 01 Aug 2022 15:33:05 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 bs8-20020a05620a470800b006a34a22bc60sm9429900qkb.9.2022.08.01.15.33.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Aug 2022 15:33:05 -0700 (PDT)
Date: Mon, 1 Aug 2022 17:33:01 -0500
From: Glenn Washburn <development@efficientek.com>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, git@xen0n.name,
 daniel.kiper@oracle.com
Subject: Re: [PATCH v5 9/9] tests: add support for LoongArch
Message-ID: <20220801173301.569e35c3@crass-HP-ZBook-15-G2>
In-Reply-To: <20220729071201.26223-10-wuxiaotian@loongson.cn>
References: <20220729071201.26223-1-wuxiaotian@loongson.cn>
 <20220729071201.26223-10-wuxiaotian@loongson.cn>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2c;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 01 Aug 2022 22:33:10 -0000

On Fri, 29 Jul 2022 15:12:01 +0800
Xiaotian Wu <wuxiaotian@loongson.cn> wrote:

> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> ---
>  tests/ahci_test.in       |  2 +-
>  tests/ehci_test.in       |  2 +-
>  tests/ohci_test.in       |  2 +-
>  tests/partmap_test.in    |  2 +-
>  tests/pata_test.in       |  2 +-
>  tests/uhci_test.in       |  2 +-
>  tests/util/grub-shell.in | 16 ++++++++++++++++
>  7 files changed, 22 insertions(+), 6 deletions(-)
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
> diff --git a/tests/partmap_test.in b/tests/partmap_test.in
> index 4138e88fe..6db59ce38 100644
> --- a/tests/partmap_test.in
> +++ b/tests/partmap_test.in
> @@ -90,7 +90,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>      mipsel-arc)
>  	disk=arc/scsi0/disk0/rdisk0
>  	;;
> -    arm*-efi)
> +    arm*-efi|loongarch64-efi)
>  	disk=hd2

The "loongarch64-efi" pattern should be separate and have "disk=hd1"
because the drive is set to show up as hd1 in the grub-shell.in changes
below.

>  	;;
>      *)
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
> index 4828afb7c..b82c8243f 100644
> --- a/tests/util/grub-shell.in
> +++ b/tests/util/grub-shell.in
> @@ -194,6 +194,15 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>  	disk="device virtio-blk-device,drive=hd1 -drive if=none,id=hd1,file="
>  	serial_port=efi0
>  	;;
> +    loongarch64-efi)
> +	qemu=qemu-system-loongarch64
> +	boot=hd
> +	console=console
> +	trim=1
> +	qemuopts="-machine virt -cpu la464 -smp 2 -nographic -bios /usr/share/qemu/edk2-loongarch64-code.fd $qemuopts"

This would be better as:

  qemuopts="-machine virt -cpu la464 -smp 2 -nographic -L "${srcdir}"
-bios edk2-loongarch64-code.fd $qemuopts"

This allows a non-system bios to be used when placed in the grub source
directory and otherwise the file will be searched for in
/usr/share/qemu and other system paths.

> +	disk="device virtio-blk-pci,drive=hd1 -drive if=none,id=hd1,file="
> +	serial_port=
> +	;;
>      *)
>  	boot=hd
>  	qemu=qemu-system-i386
> @@ -395,6 +404,8 @@ fi
>  if [ x$boot = xhd ]; then
>      if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm64-efi ] || [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm-efi ]; then
>  	device="device virtio-blk-device,drive=hd0 -drive if=none,id=hd0,file="
> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = loongarch64-efi ]; then
> +	device="device virtio-blk-pci,drive=hd0 -drive if=none,id=hd0,file="
>      elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = mips-arc ]; then
>  	device="hdb "
>      else
> @@ -405,6 +416,8 @@ fi
>  if [ x$boot = xcd ]; then
>      if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm64-efi ] || [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm-efi ]; then
>  	device="device virtio-blk-device,drive=cd0 -drive if=none,id=cd0,media=cdrom,file="
> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = loongarch64-efi ]; then
> +	device="device virtio-blk-pci,drive=cd0 -drive if=none,id=cd0,media=cdrom,file="
>      elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = powerpc-ieee1275 ] && [ x$pseries != xy ] ; then
>  	device="-drive if=ide,media=cdrom,file="
>      else
> @@ -509,6 +522,9 @@ elif [ x$boot = xemu ]; then
>      test -n "$debug" || rm -rf "$rootdir"
>      test -n "$debug" || rm -f "$roottar"
>  else
> +    if [ -n "$debug" ]; then
> +      echo "${qemu}" ${qemuopts} ${serial_null} -serial file:/dev/stdout -${device}"${isofile}" ${bootdev} >> /tmp/grub-shell.run
> +    fi

This change should not be in this patch series. I have similar
functionality that should get included in the grub-shell patch series I
have pending review.

Glenn

>      timeout -s KILL $timeout "${qemu}" ${qemuopts} ${serial_null} -serial file:/dev/stdout -${device}"${isofile}" ${bootdev} | cat | tr -d "\r" | do_trim
>  fi
>  if [ x$boot = xcoreboot ]; then

