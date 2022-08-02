Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIwyA-0006VE-1a
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2022 14:50:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41172)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIwy8-0006V5-Ei
 for grub-devel@gnu.org; Tue, 02 Aug 2022 14:50:16 -0400
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732]:45770)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIwy6-0003AU-0j
 for grub-devel@gnu.org; Tue, 02 Aug 2022 14:50:16 -0400
Received: by mail-qk1-x732.google.com with SMTP id m16so11286855qka.12
 for <grub-devel@gnu.org>; Tue, 02 Aug 2022 11:50:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=PRi1O4/NJ5CpqQYq6eOOEQXAu/oRzweiRO0fMk4SWc0=;
 b=n8XFAbIZIIhV6TvHCO0s2bx9vysBOfrNOkGOWUudVuZcUGXqz4pkNNLfH5O03IQCSY
 rwlWm9q6LoBrQPZum+9mBgT2rCsiMm11kDx7pHS1mOsbh7ncTr8boKLIfoZST/oJaau4
 VXb9nE45fsOejpijvr9d3dtMyZf/0cgXht2ro3SZ1FNKGLFOHAriUk2hkK9YfE3QHOiK
 TYZJDmMGPRRrlqs+YmgfcSTa158Qjf0KlcZgt9/fMf2j0gJXT+9IkE/Tuf5TOyIG6s8g
 A5KzZu5TehhglopoOUGyWBG3U52r6RU7rjCDnkZyNH1Bsu5lOl+bCt6r4RD8di0Ir3q4
 /McA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=PRi1O4/NJ5CpqQYq6eOOEQXAu/oRzweiRO0fMk4SWc0=;
 b=K+EBf/JguhGTxCHnyMGHwyfvGBH1f4iutZcYdZrzzn/MKp48yvwPpOl4Tha442s7VN
 xWeIEbXuCFBr9yj529u5gKKD9LPnwTjhEulrb7MDkEHfVbwH+tvF+3I9+z0RD1k9xW80
 nxQNTpcFiduhFv59lrrIuUFVuVcukNTeUi80Otf5Gdo3jJ0XBE9jcJoOjFX5EPF0Td8I
 YaU+BNXO3yY02JOzs7awdgJLAd0pxcGkjBXxj3pk16CNjsuOPx8ypML9Gk+SMuyZQbsA
 +WrQ4yWHpdF/PX+lPHlmkLqkzSi/MXP6oioybYdNVnY4CSPGIztKZfNCNUvw0VfhEBqi
 Z0VA==
X-Gm-Message-State: AJIora+yr8/hEYsWyPmh97xmCRqbZHWHNXXX2i9wt36BMnRqYcn74Cdn
 tiRgBfBWKMFutF47kMQqNql+pA==
X-Google-Smtp-Source: AGRyM1sM768IFd8/KaVbgyFTEdsIQXZe3BLWhrBYfpqH4I0+8HYeCgUhx78sLazHVv3dJ69uvmCHpw==
X-Received: by 2002:a05:620a:31a7:b0:6b6:18f3:7a15 with SMTP id
 bi39-20020a05620a31a700b006b618f37a15mr16071643qkb.374.1659466212108; 
 Tue, 02 Aug 2022 11:50:12 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 h4-20020a05620a244400b006b58d8f6181sm11406476qkn.72.2022.08.02.11.50.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Aug 2022 11:50:11 -0700 (PDT)
Date: Tue, 2 Aug 2022 13:50:06 -0500
From: Glenn Washburn <development@efficientek.com>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, daniel.kiper@oracle.com
Subject: Re: [PATCH v6 10/10] tests: add support for LoongArch
Message-ID: <20220802135006.1053702d@crass-HP-ZBook-15-G2>
In-Reply-To: <20220802071336.10910-11-wuxiaotian@loongson.cn>
References: <20220802071336.10910-1-wuxiaotian@loongson.cn>
 <20220802071336.10910-11-wuxiaotian@loongson.cn>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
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
X-List-Received-Date: Tue, 02 Aug 2022 18:50:16 -0000

On Tue,  2 Aug 2022 15:13:37 +0800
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
> index 4828afb7c..e0cfe6f01 100644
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
> +		  -bios /usr/share/qemu/edk2-loongarch64-code.fd $qemuopts"

The firmware should not be specified with an absolute path because that
effectively disables searching for the firmware and make the -L option
useless. So I believe it should just be "-bios edk2-loongarch64-code.fd".

> +	disk="device virtio-blk-pci,drive=hd1 -drive if=none,id=hd1,file="

I realize now that I was confused by the hd1 here. This is just an identifier
and has no other meaning. In fact, this disk gets set as the first disk
in QEMU. Looking at the code again, the extra disk handling code really needs
to be updated and reworked. I think this line is fine for now.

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

The hd0 here is also misleading, as it will get set as the last of a series
of disks, which in the case of the partmap_test will the the second disk.
I know this is essentially copied from the if block above it, but instead
of using hd0, how about using "grubdev", which seems a more accurate name.

Also, I'm wondering why use "virtio-blk-pci" instead of "virtio-blk-device"
as ARM does above? I this just the more preferred way to do this with QEMU
now, or is there an important functional difference?

Glenn

>      elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = mips-arc ]; then
>  	device="hdb "
>      else
> @@ -405,6 +417,8 @@ fi
>  if [ x$boot = xcd ]; then
>      if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm64-efi ] || [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm-efi ]; then
>  	device="device virtio-blk-device,drive=cd0 -drive if=none,id=cd0,media=cdrom,file="
> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = loongarch64-efi ]; then
> +	device="device virtio-blk-pci,drive=cd0 -drive if=none,id=cd0,media=cdrom,file="
>      elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = powerpc-ieee1275 ] && [ x$pseries != xy ] ; then
>  	device="-drive if=ide,media=cdrom,file="
>      else

