Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1psbOY-0002JO-4x
	for mharc-grub-devel@gnu.org; Fri, 28 Apr 2023 23:37:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1psbOW-0002JF-4O
 for grub-devel@gnu.org; Fri, 28 Apr 2023 23:37:08 -0400
Received: from mail-qk1-x72f.google.com ([2607:f8b0:4864:20::72f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1psbOS-0007RQ-BB
 for grub-devel@gnu.org; Fri, 28 Apr 2023 23:37:06 -0400
Received: by mail-qk1-x72f.google.com with SMTP id
 af79cd13be357-74adf6adac6so58942485a.0
 for <grub-devel@gnu.org>; Fri, 28 Apr 2023 20:37:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1682739422;
 x=1685331422; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=1JfNgaQ96Qu4TE0/dlzEqQ5ZtDE53Yj3WGEx2fz5xtU=;
 b=ih89yESIMHNHIDFMA5kNA122pybFkJwMdPzfdv3FYI5502rV2po5rk+Is2gI9aRSQO
 yfYUwmsdzFpNhmNB49yZzz47afx7SstzQONwvKDXUSweEbHXC0FvAlG60C0c7vruCqP9
 sym2KATYPW+eBEJAKdi951XWnccY/POCivMPKislGLYeW/Rn9z6ezBV8+Ppy5l2h7EFB
 /gjiIgUcWE3x84V7RaJpDkp6/7HGPkyn2K3jPQH+i++bByqsoyyznW6snxpSHVA11/mK
 zI22Eaz41rXzJ2cvEfPSTix8EtvQAWy/i1jmPxxB0Mz2p6uCPoLdONkODgMJJiyBLD9F
 1PRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1682739422; x=1685331422;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=1JfNgaQ96Qu4TE0/dlzEqQ5ZtDE53Yj3WGEx2fz5xtU=;
 b=DYlEMIirkgqvKtxLn4nU9KWCJ8Mm/cTvUL2yQNRxsBHvmRyhd44/DQw3mZLPD9DHWX
 8HyDsRGFE+eS6A/8bLBbrHEqJnB2vJj8xkbq19RosdT342q+8hWesM1FYweqwnNSQunX
 Vo2wRk6vPc9OZXX+gk+dGLFXwy4K/BjeX1qwY/V7+NsZ53g/fd4SjqB1nOBnQtwKtzQN
 tx2aTaoBL3O3VGHMG/FSdEV650tzm+Is63Ckp0dg+0hSYsMH4Zjxef1ZCiSoLTZOkz5k
 dD7OGn8SDuXuI405CZ8E0PQMMcWX1b1kWH4tqL2la4Z9x4WSK/3gUM81cbrhKxIxeQaN
 zYmQ==
X-Gm-Message-State: AC+VfDzMB5AFuEmJ1qPfgAKGwIqORvI9bw+94ojSFCETYeYLn4hSazVK
 SKx99lnw0YaelC6C9ANGS0fqbg==
X-Google-Smtp-Source: ACHHUZ6/V6d4NgWlGWqJMYrKA91186/dixo0G5sgjscw8T9VRcWEPtzq8yAoB37zNLmZLupSqXpE3A==
X-Received: by 2002:a05:622a:155:b0:3ec:489c:defb with SMTP id
 v21-20020a05622a015500b003ec489cdefbmr12209666qtw.9.1682739422226; 
 Fri, 28 Apr 2023 20:37:02 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 r16-20020ac85e90000000b003ef189ffa82sm7522913qtx.90.2023.04.28.20.37.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Apr 2023 20:37:01 -0700 (PDT)
Date: Fri, 28 Apr 2023 22:36:26 -0500
From: Glenn Washburn <development@efficientek.com>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, daniel.kiper@oracle.com,
 ardb@kernel.org, chenhuacai@kernel.org, atishp@rivosinc.com
Subject: Re: [PATCH v16 10/10] tests: Add LoongArch to various test cases
Message-ID: <20230428223626.0f5989ac@crass-HP-ZBook-15-G2>
In-Reply-To: <20230427074622.16130-4-wuxiaotian@loongson.cn>
References: <20230427074309.15928-1-wuxiaotian@loongson.cn>
 <20230427074622.16130-4-wuxiaotian@loongson.cn>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72f;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72f.google.com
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
X-List-Received-Date: Sat, 29 Apr 2023 03:37:08 -0000

On Thu, 27 Apr 2023 15:46:22 +0800
Xiaotian Wu <wuxiaotian@loongson.cn> wrote:

> I ran the test suite on a 3A5000 desktop, a LoongArch architecture
> machine, using Archlinux for LoongArch distro, see
> https://github.com/loongarchlinux.
> 
> Some software versions are:
> * linux 6.3.0-rc4
> * gcc 13.0.1 20230312
> * binutils 2.40
> * qemu 7.2.0
> 
> The test results of running "make check" with qemu 7.2 are as follows:
> 
> =================================
>    GRUB 2.11: ./test-suite.log
> =================================
> 
>   # TOTAL: 85
>   # PASS:  73
>   # SKIP:  8
>   # XFAIL: 0
>   # FAIL:  2
>   # XPASS: 0
>   # ERROR: 2
> 
> .. contents:: :depth: 2
> 
> ERROR: f2fs_test
> ================
> 
> mount: /tmp/grub-fs-tester.20230418175640563815408.f2fs.UDs/f2fs_rw:
> unknown filesystem type 'f2fs'. dmesg(1) may have more information
> after failed mount system call. MOUNT FAILED.
> ERROR f2fs_test (exit status: 99)
> 
> FAIL: hfs_test
> ==============
> 
> recode: Request `utf8..macroman' is erroneous
> mkfs.hfs: name required with -v option
> FAIL hfs_test (exit status: 1)
> 
> ERROR: zfs_test
> ===============
> 
> zpool not installed; cannot test zfs.
> ERROR zfs_test (exit status: 99)
> 
> SKIP: pata_test
> ===============
> 
> SKIP pata_test (exit status: 77)
> 
> SKIP: ahci_test
> ===============
> 
> SKIP ahci_test (exit status: 77)
> 
> SKIP: uhci_test
> ===============
> 
> SKIP uhci_test (exit status: 77)
> 
> SKIP: ohci_test
> ===============
> 
> SKIP ohci_test (exit status: 77)
> 
> SKIP: ehci_test
> ===============
> 
> SKIP ehci_test (exit status: 77)
> 
> SKIP: fddboot_test
> ==================
> 
> SKIP fddboot_test (exit status: 77)
> 
> SKIP: netboot_test
> ==================
> 
> SKIP netboot_test (exit status: 77)
> 
> SKIP: pseries_test
> ==================
> 
> SKIP pseries_test (exit status: 77)
> 
> FAIL: grub_func_test
> ====================
> 
> WARNING: Image format was not specified for
> '/tmp/grub-shell.HeTAD8Ty3U/grub.iso' and probing guessed raw.
> Automatically detecting the format is dangerous for raw images, write
> operations on block 0 will be restricted. Specify the 'raw' format
> explicitly to remove the restrictions. Functional test failure:
> shift_test: ... gfxterm_menu_640x480xi16:3 failed: 0xce34981e vs
> 0xd9f04953 tests/video_checksum.c:checksum:615: assert failed: 0
> Checksum gfxterm_menu_640x480xi16:2 failed: 0xa8fb749d vs 0xbf3fa5d0
>  tests/video_checksum.c:checksum:615: assert failed: 0 Checksum
> gfxterm_menu_640x480xi16:1 failed: 0xce34981e vs 0xd9f04953
> gfxterm_menu: FAIL
> ...
> videotest_checksum:
> videotest_checksum: PASS
> exfctest:
> exfctest: PASS
> TEST FAILURE
> FAIL grub_func_test (exit status: 1)
> 
> We got 2 errors:
> 
> * f2fs_test
> The kernel uses 16k pages, causing failures when loading the f2fs
> kernel module, see
> https://github.com/torvalds/linux/blob/master/fs/f2fs/super.c#L4670
> This error can be ignored.
> 
> * zfs_test
> zfs does not support the LoongArch architecture and is not compatible
> with the 6.3 kernel.
> This error can be ignored.
> 
> We got 2 failures:
> 
> * hfs_test
> I use recode 3.7.14-1 on Archlinux, running `recode -l` gives no
> output `MacRoman`, so we get this error.
> On Linux systems that support LoongArch, there is currently no need
> to use HFS, so this failure can be ignored.

This might be because the "mac-roman" kernel module is not loaded.
Regardless, I think its fine for the HFS tests to not work on this
architecture.

> 
> * grub_func_test
> I don't know the reason for this failure. I guess it may be related
> to qemu's edk2. In the previous review, I was told that the failure
> here is the expected behavior. So, we can ignore this failure.

The above all seems good to me.

> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> ---
>  tests/ahci_test.in                   |  2 +-
>  tests/ehci_test.in                   |  2 +-
>  tests/grub_func_test.in              |  2 ++
>  tests/ohci_test.in                   |  2 +-
>  tests/pata_test.in                   |  2 +-
>  tests/uhci_test.in                   |  2 +-
>  tests/util/grub-shell-luks-tester.in |  3 +++
>  tests/util/grub-shell.in             | 15 +++++++++++++++
>  8 files changed, 25 insertions(+), 5 deletions(-)
> 
> diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> index 6d2e61d4e..70646a24e 100644
> --- a/tests/ahci_test.in
> +++ b/tests/ahci_test.in
> @@ -30,7 +30,7 @@ case
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in mips*-arc |
> mips*-qemu_mips) exit 77;;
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
> @@ -30,7 +30,7 @@ case
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in mips*-arc |
> mips*-qemu_mips) exit 77;;
>      # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>  	exit 77;;
>  esac
>  
> diff --git a/tests/grub_func_test.in b/tests/grub_func_test.in
> index d43427c56..1fa3c4352 100644
> --- a/tests/grub_func_test.in
> +++ b/tests/grub_func_test.in
> @@ -12,6 +12,8 @@ case
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in # PLATFORM:
> Max RAM is 256M mips-qemu_mips | mipsel-qemu_mips)
>  	mem=256M;;
> +    loongarch64-efi)
> +	mem=3G;;
>      *)
>  	mem=512M;;
>  esac
> diff --git a/tests/ohci_test.in b/tests/ohci_test.in
> index 741ad881f..a40d3bc0a 100644
> --- a/tests/ohci_test.in
> +++ b/tests/ohci_test.in
> @@ -30,7 +30,7 @@ case
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in mips*-arc |
> mips*-qemu_mips) exit 77;;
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
> @@ -33,7 +33,7 @@ case
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in i386-efi)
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
> @@ -30,7 +30,7 @@ case
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in mips*-arc |
> mips*-qemu_mips) exit 77;;
>      # FIXME: No native drivers are available for those
> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>  	exit 77;;
>  esac
>  
> diff --git a/tests/util/grub-shell-luks-tester.in
> b/tests/util/grub-shell-luks-tester.in index 258f043a6..18920619a
> 100644 --- a/tests/util/grub-shell-luks-tester.in
> +++ b/tests/util/grub-shell-luks-tester.in
> @@ -72,6 +72,9 @@ case
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in i386-qemu)
>  	disk="ata0"
>  	;;
> +    loongarch64-efi)
> +	disk="hd1"
> +	;;
>  esac
>  
>  # Check the arguments.
> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> index 75f71dc1a..a0ca18e41 100644
> --- a/tests/util/grub-shell.in
> +++ b/tests/util/grub-shell.in
> @@ -208,6 +208,17 @@ case
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in disk="device
> virtio-blk-device,drive=hd1 -drive if=none,id=hd1,file="
> serial_port=efi0 ;;
> +    loongarch64-efi)
> +	qemu=qemu-system-loongarch64
> +	boot=hd
> +	console=console
> +	trim=1
> +	qemuopts="-machine virt -cpu la464-loongarch-cpu -smp 4
> -nographic -m 3G \

Do we still need this to be 3G since you have it set to 3G in the
functional tests already? The way you're running QEMU here, won't 3G of
memory always be used? So that if you're running the tests in parallel,
they might fail from not being able to allocate the needed memory?

> +		  -bios QEMU_EFI.fd -L ${srcdir} -L
> /usr/share/edk2/loongarch64  \

As I mentioned before, QEMU_EFI.fd is a bad name (because we want the
source directory to be able to contain firmwares for many
architectures). It should have the architecture encoded in it. See the
Debian firmware files for ARM[1] and ARM64[2]. I can see how you just
modeled the naming for ARM and ARM64 firmwares from grub-shell.in.
Those are not correct for Debian and I have a patch that changes it, so
they should not be used as a model.

[1] https://packages.debian.org/sid/all/qemu-efi-arm/filelist
[2] https://packages.debian.org/sid/all/qemu-efi-aarch64/filelist

> +		  -L /usr/share/qemu-efi-loongarch64 $qemuopts"
> +	disk="device virtio-blk-pci,drive=hd1 -drive
> if=none,id=hd1,file="

I believe if you make this hd0 instead of hd1, then you will not need
the change in grub-shell-luks-tester.in. Please verify this, and if so
change this.

Except for this...

Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

> +	serial_port=
> +	;;
>      *)
>  	boot=hd
>  	qemu=qemu-system-i386
> @@ -423,6 +434,8 @@ fi
>  if [ x$boot = xhd ]; then
>      if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =
> arm64-efi ] || [
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm-efi ];
> then device="device virtio-blk-device,drive=hd0 -drive
> if=none,id=hd0,file="
> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =
> loongarch64-efi ]; then
> +	device="device virtio-blk-pci,drive=grubdisk -drive
> if=none,id=grubdisk,file=" elif [
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = mips-arc ];
> then device="hdb " else
> @@ -433,6 +446,8 @@ fi
>  if [ x$boot = xcd ]; then
>      if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =
> arm64-efi ] || [
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm-efi ];
> then device="device virtio-blk-device,drive=cd0 -drive
> if=none,id=cd0,media=cdrom,file="
> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =
> loongarch64-efi ]; then
> +	device="device virtio-blk-pci,drive=grubcd -drive
> if=none,id=grubcd,media=cdrom,file=" elif [
> "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =
> powerpc-ieee1275 ] && [ x$pseries != xy ] ; then device="-drive
> if=ide,media=cdrom,file=" else

