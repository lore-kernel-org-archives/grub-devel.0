Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1plktB-0007ga-Qu
	for mharc-grub-devel@gnu.org; Mon, 10 Apr 2023 02:20:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1plkt9-0007g3-M5
 for grub-devel@gnu.org; Mon, 10 Apr 2023 02:20:27 -0400
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1plkt7-0005cm-4k
 for grub-devel@gnu.org; Mon, 10 Apr 2023 02:20:27 -0400
Received: by mail-qv1-xf2d.google.com with SMTP id bt17so1489845qvb.7
 for <grub-devel@gnu.org>; Sun, 09 Apr 2023 23:20:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112; t=1681107622;
 x=1683699622; 
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=legVjFlDJQWYXQnPJVbt/zz40ol48vSpxIgyUeP+eeA=;
 b=hLFi8JYvmmxZTMvocUphOQnQRA+NRJxzVSm3DT/gsTJ7vhuoTve6H0v0JCsBGYG+5+
 SjfM4J252RLxzamv8ED7M9r8gkMPB212IloHiHFwRr09DgbZcATE7HKT7xbmimJ7+Qtg
 /m3si1uanpuSgR/aY5FCNiErrPSnb/7iRSNBUgTzBYnoULQr7qQbyEbYpv/JEV+3hlTC
 aii7P1AopCx6s5R4YLbM1V7DP62RK9ch2d9LAr4yDkQiqUABe4/suMSITV1yNWbH0v4R
 AHVf5fZ9OSJ1okan2YsNKaUtKE1ed+NBmb6YtaEvavMbjluCbJBpk/oeT9nnP/V52rg8
 ngCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1681107622; x=1683699622;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=legVjFlDJQWYXQnPJVbt/zz40ol48vSpxIgyUeP+eeA=;
 b=47thYYLyguWsalB3Kw9j8ulVRYKjrbtUqR5Zm60z/iQ2BK5xUYAKGUl4reR30SjPyi
 EYwsCysCl62G0Hk7sxeP41LghBQbmOx58gzC9ippCjy7uuGxrTLXOuoWg9Mc90VYMCvZ
 K4J1cZGB5R2XUDpWGZE8SMx2bdPq7SnUj/ROjfOKz0u+l4Q82AOTHGDGYmrvAYGnlsNh
 O6ClG/njg5PHaS58zJzj8LZ4JlJE28HCls8j0MQOo9BI2dqC+W4F2P4Zhr+4Mt1EGJNa
 nAT9o4KEfdigoaVnIzYGWNd9nEud6+O8N5FexYcZ6eBLlSKPquWc4hhmhIbkBJciSzmS
 /y8w==
X-Gm-Message-State: AAQBX9eYXYEBgNfexesxVRs+1biVt0+LZ3baWuMdQfRFdfWv2bkC7iUp
 g4BSpG+muWN8btDIdIbCM2gBDW7c87iyNgknaM4BgA==
X-Google-Smtp-Source: AKy350YJKNLhRIkayr4XASl9fAKCNqJfAyTYqePCVU1AicXwjJE9DaG6gu9wp2KNhnLqNvo7DPXbSg==
X-Received: by 2002:a05:6214:20af:b0:5e0:5ea6:69d4 with SMTP id
 15-20020a05621420af00b005e05ea669d4mr11040098qvd.0.1681107622668; 
 Sun, 09 Apr 2023 23:20:22 -0700 (PDT)
Received: from [10.41.0.87] ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 o11-20020a056214180b00b005dd8b9345e6sm3219513qvw.126.2023.04.09.23.20.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 09 Apr 2023 23:20:22 -0700 (PDT)
Message-ID: <65b51ce8-41e0-6e6b-fb00-2d9fa61273e6@efficientek.com>
Date: Mon, 10 Apr 2023 03:20:19 -0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH v14 10/10] tests: Add LoongArch to various test cases
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: git@xen0n.name, daniel.kiper@oracle.com, ardb@kernel.org,
 chenhuacai@kernel.org, atishp@rivosinc.com
References: <20230408015024.5552-1-wuxiaotian@loongson.cn>
 <20230408020518.6392-1-wuxiaotian@loongson.cn>
From: Glenn Washburn <development@efficientek.com>
In-Reply-To: <20230408020518.6392-1-wuxiaotian@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2d;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2d.google.com
X-Spam_score_int: -47
X-Spam_score: -4.8
X-Spam_bar: ----
X-Spam_report: (-4.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, NICE_REPLY_A=-2.888, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 10 Apr 2023 06:20:27 -0000

On 4/8/23 02:05, Xiaotian Wu wrote:
> The test results of running "make check" with qemu 7.2 are as follows:
>    ============================================================================
>    Testsuite summary for GRUB 2.11
>    ============================================================================
>    # TOTAL: 85
>    # PASS:  57
>    # SKIP:  8
>    # XFAIL: 0
>    # FAIL:  1
>    # XPASS: 0
>    # ERROR: 19
>    ============================================================================
> 
> These ERROR cases need to be run as root user:
>    ERROR: ext234_test
>    ERROR: hfsplus_test
>    ERROR: ntfs_test
>    ERROR: reiserfs_test
>    ERROR: fat_test
>    ERROR: minixfs_test
>    ERROR: xfs_test
>    ERROR: f2fs_test
>    ERROR: nilfs2_test
>    ERROR: romfs_test
>    ERROR: exfat_test
>    ERROR: udf_test
>    ERROR: hfs_test
>    ERROR: jfs_test
>    ERROR: btrfs_test
>    ERROR: zfs_test
>    ERROR: luks1_test
>    ERROR: luks2_test
>    ERROR: grub_cmd_cryptomount

It would be great if you would follow the instructions in the INSTALL 
file to install the appropriate dependencies and to run the tests as 
root. Are you suggesting that you do not have access to the root user?

> 
> These test cases are skipped:
>    SKIP: pata_test
>    SKIP: ahci_test
>    SKIP: uhci_test
>    SKIP: ohci_test
>    SKIP: ehci_test
>    SKIP: fddboot_test
>    SKIP: netboot_test
>    SKIP: pseries_test
> 
> This test case fails because of: qemu-system-loongarch64: ram_size must be greater than 1G.
>    FAIL: grub_func_test

This sounds strange to me because you give QEMU 4G of memory in 
grub-shell (see below). Are you saying that you ran the tests on a 
system with 1G or less of memory?

> 
> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> ---
>   tests/ahci_test.in       |  2 +-
>   tests/ehci_test.in       |  2 +-
>   tests/ohci_test.in       |  2 +-
>   tests/pata_test.in       |  2 +-
>   tests/uhci_test.in       |  2 +-
>   tests/util/grub-shell.in | 14 ++++++++++++++
>   6 files changed, 19 insertions(+), 5 deletions(-)
> 
> diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> index 6d2e61d4e..70646a24e 100644
> --- a/tests/ahci_test.in
> +++ b/tests/ahci_test.in
> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>       mips*-arc | mips*-qemu_mips)
>   	exit 77;;
>       # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>   	exit 77;;
>   esac
>   
> diff --git a/tests/ehci_test.in b/tests/ehci_test.in
> index df671b4b6..bf823a5de 100644
> --- a/tests/ehci_test.in
> +++ b/tests/ehci_test.in
> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>       mips*-arc | mips*-qemu_mips)
>   	exit 77;;
>       # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>   	exit 77;;
>   esac
>   
> diff --git a/tests/ohci_test.in b/tests/ohci_test.in
> index 741ad881f..a40d3bc0a 100644
> --- a/tests/ohci_test.in
> +++ b/tests/ohci_test.in
> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>       mips*-arc | mips*-qemu_mips)
>   	exit 77;;
>       # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>   	exit 77;;
>   esac
>   
> diff --git a/tests/pata_test.in b/tests/pata_test.in
> index 31144a8fd..4d0e7d573 100644
> --- a/tests/pata_test.in
> +++ b/tests/pata_test.in
> @@ -33,7 +33,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>       i386-efi)
>   	exit 77;;
>       # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>   	exit 77;;
>       i386-ieee1275)
>   	disk=hdb
> diff --git a/tests/uhci_test.in b/tests/uhci_test.in
> index 5aa5eb726..de199a281 100644
> --- a/tests/uhci_test.in
> +++ b/tests/uhci_test.in
> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>       mips*-arc | mips*-qemu_mips)
>   	exit 77;;
>       # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>   	exit 77;;
>   esac
>   
> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> index 75f71dc1a..bbeb63ef4 100644
> --- a/tests/util/grub-shell.in
> +++ b/tests/util/grub-shell.in
> @@ -208,6 +208,16 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>   	disk="device virtio-blk-device,drive=hd1 -drive if=none,id=hd1,file="
>   	serial_port=efi0
>   	;;
> +    loongarch64-efi)
> +	qemu=qemu-system-loongarch64
> +	boot=hd
> +	console=console
> +	trim=1
> +	qemuopts="-machine virt -cpu la464-loongarch-cpu -smp 4 -nographic -m 4G \
> +		  -bios /usr/share/edk2/loongarch64/QEMU_CODE.fd $qemuopts"

The tests are only officially supported on Debian. So is this firmware 
file installed from a Debian package? If so what is the package name and 
what apt repository is it located?

Glenn

> +	disk="device virtio-blk-pci,drive=hd1 -drive if=none,id=hd1,file="
> +	serial_port=
> +	;;
>       *)
>   	boot=hd
>   	qemu=qemu-system-i386
> @@ -423,6 +433,8 @@ fi
>   if [ x$boot = xhd ]; then
>       if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm64-efi ] || [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm-efi ]; then
>   	device="device virtio-blk-device,drive=hd0 -drive if=none,id=hd0,file="
> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = loongarch64-efi ]; then
> +	device="device virtio-blk-pci,drive=grubdisk -drive if=none,id=grubdisk,file="
>       elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = mips-arc ]; then
>   	device="hdb "
>       else
> @@ -433,6 +445,8 @@ fi
>   if [ x$boot = xcd ]; then
>       if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm64-efi ] || [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm-efi ]; then
>   	device="device virtio-blk-device,drive=cd0 -drive if=none,id=cd0,media=cdrom,file="
> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = loongarch64-efi ]; then
> +	device="device virtio-blk-pci,drive=grubcd -drive if=none,id=grubcd,media=cdrom,file="
>       elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = powerpc-ieee1275 ] && [ x$pseries != xy ] ; then
>   	device="-drive if=ide,media=cdrom,file="
>       else


