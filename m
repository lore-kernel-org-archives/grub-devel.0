Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pmUvn-0000pW-ML
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2023 03:30:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pmUvk-0000pG-VU
 for grub-devel@gnu.org; Wed, 12 Apr 2023 03:30:13 -0400
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pmUvf-00057U-Je
 for grub-devel@gnu.org; Wed, 12 Apr 2023 03:30:12 -0400
Received: by mail-qv1-xf32.google.com with SMTP id e9so7079817qvv.2
 for <grub-devel@gnu.org>; Wed, 12 Apr 2023 00:30:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112; t=1681284604;
 x=1683876604; 
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Z8FAulWpB5jiYppQ+rkGDG8+J5wNujmRhN+c5cqzjq0=;
 b=rm298wTCwd9GEpAEQ3qXjy36PVaNVr0XqDglYuObhuaE3zb92GxI202OVlPeo6inuj
 kg594Ky7xeoU4kUBWZqISD7zNjaxtX7flpKEVKbTL7+67mUmqSzVHJFpViVaABbA59lW
 6ZaNWSICR8brzm6Z5/Tuvt/zw8dAbmR8pb5jKEEeRMBuqEa5JqVPUsGjr2sdp6Xt5hSf
 iiJ9XipGg4Ar27NVWPfuwwg/ikDlLNavpgdKBlQpJFgBVWNrTE0gs9hx//YhhrMdt+zi
 6fLlx3yQ3r2zzV9IOETNdUzwv0lxtYyHpbIFbIXxmH0Q1jV00U5PeRj67amGq6aLAPts
 YZ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1681284604; x=1683876604;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Z8FAulWpB5jiYppQ+rkGDG8+J5wNujmRhN+c5cqzjq0=;
 b=s35HxchwQ8wJ47pG6hFxdvCCcVTIe6HzS7BoDPSGT7G6xDXZ8GG/o6glooOiUFAqnk
 Wd612qEguy9Vq189om0PEENIkSJhsIp4TMQ2eIJ+/2QDr2RBBtAmmLrM8QzEi9WPEVS/
 lop8j45NcbqjoJo6Rl4byZHpudt3JygsGAbw0GYzEQcRN52CUCtWTZ1iFuDpxWQW0JNQ
 MtFE/tjOjfjEy0h8na4YA4/34gv+ltGkiuk74fqlmQabJV6XkT8mAbQjuKtKou+UBFZi
 90uqOFCw5QBd87tuacH8odJ5NqaB3iJFPPle6+RvViO0AzQHhM9YzUp040zgVNYiNo/x
 LhaA==
X-Gm-Message-State: AAQBX9c5CJlmsZsGNa24fNRsWykdIknV4J+ORr+j9JSaQGjVhskLOr3I
 /dpnfolYYnbNWOdJqSW/AWI0GTvN0P0kG+vWxpQ=
X-Google-Smtp-Source: AKy350ZHNEEcqdrYbhUoqdCZS4e8Ne1xeT5i4TUS6BoN+aEs3dmoVjSt4LG9jvl1sBJ9I6VkDrFH1g==
X-Received: by 2002:a05:6214:2341:b0:5e0:5ea6:69d2 with SMTP id
 hu1-20020a056214234100b005e05ea669d2mr27538522qvb.0.1681284604004; 
 Wed, 12 Apr 2023 00:30:04 -0700 (PDT)
Received: from [10.41.0.87] ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 fc2-20020ad44f22000000b005dd8b9345c2sm4704889qvb.90.2023.04.12.00.30.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 12 Apr 2023 00:30:03 -0700 (PDT)
Message-ID: <5c3c3b0a-88b9-0b81-13e7-2e33f7f893c2@efficientek.com>
Date: Wed, 12 Apr 2023 04:30:00 -0300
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
 <65b51ce8-41e0-6e6b-fb00-2d9fa61273e6@efficientek.com>
 <5f1066666355c352e5f3c9a0b1f8f24c3913c039.camel@loongson.cn>
 <4d5a336ea84357fd60952c93b22df0b64e40dedf.camel@loongson.cn>
From: Glenn Washburn <development@efficientek.com>
In-Reply-To: <4d5a336ea84357fd60952c93b22df0b64e40dedf.camel@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf32.google.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, NICE_REPLY_A=-2.17, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Wed, 12 Apr 2023 07:30:13 -0000

On 4/10/23 07:58, Xiaotian Wu wrote:
> 在 2023-04-10星期一的 15:36 +0800，Xiaotian Wu写道：
>> 在 2023-04-10星期一的 03:20 -0300，Glenn Washburn写道：
>>> On 4/8/23 02:05, Xiaotian Wu wrote:
>>>> The test results of running "make check" with qemu 7.2 are as
>>>> follows:
>>>>    
>>>> =================================================================
>>>> ==
>>>> =========
>>>>     Testsuite summary for GRUB 2.11
>>>>    
>>>> =================================================================
>>>> ==
>>>> =========
>>>>     # TOTAL: 85
>>>>     # PASS:  57
>>>>     # SKIP:  8
>>>>     # XFAIL: 0
>>>>     # FAIL:  1
>>>>     # XPASS: 0
>>>>     # ERROR: 19
>>>>    
>>>> =================================================================
>>>> ==
>>>> =========
>>>>
>>>> These ERROR cases need to be run as root user:
>>>>     ERROR: ext234_test
>>>>     ERROR: hfsplus_test
>>>>     ERROR: ntfs_test
>>>>     ERROR: reiserfs_test
>>>>     ERROR: fat_test
>>>>     ERROR: minixfs_test
>>>>     ERROR: xfs_test
>>>>     ERROR: f2fs_test
>>>>     ERROR: nilfs2_test
>>>>     ERROR: romfs_test
>>>>     ERROR: exfat_test
>>>>     ERROR: udf_test
>>>>     ERROR: hfs_test
>>>>     ERROR: jfs_test
>>>>     ERROR: btrfs_test
>>>>     ERROR: zfs_test
>>>>     ERROR: luks1_test
>>>>     ERROR: luks2_test
>>>>     ERROR: grub_cmd_cryptomount
>>>
>>> It would be great if you would follow the instructions in the
>>> INSTALL
>>> file to install the appropriate dependencies and to run the tests
>>> as
>>> root. Are you suggesting that you do not have access to the root
>>> user?
>> I can try to retest with root, but maybe the test case will fail.
>>
>>>>
>>>> These test cases are skipped:
>>>>     SKIP: pata_test
>>>>     SKIP: ahci_test
>>>>     SKIP: uhci_test
>>>>     SKIP: ohci_test
>>>>     SKIP: ehci_test
>>>>     SKIP: fddboot_test
>>>>     SKIP: netboot_test
>>>>     SKIP: pseries_test
>>>>
>>>> This test case fails because of: qemu-system-loongarch64:
>>>> ram_size
>>>> must be greater than 1G.
>>>>     FAIL: grub_func_test
>>>
>>> This sounds strange to me because you give QEMU 4G of memory in
>>> grub-shell (see below). Are you saying that you ran the tests on a
>>> system with 1G or less of memory?
>>>
>> Yes, I set the memory to 4G, but on line 16 of the

And does it need to be 4G? Seems like a lot.

>> "tests/grub_func_test.in" file, it is reset to 512M.

You should modify tests/grub_func_test.in to add a specific case for 
loongarch target which increases the memory size to what is needed.

> After modifying "test/grub_func_test.in", I made a test, but it failed,
> the log is below, I'm not sure if it's related to grub, please check,
> thanks.
> 
> https://gist.github.com/yetist/7abfb78b84f06dc198148ce6e344d7bb

This looks good to me. The failures are all expected.

Glenn

> 
>>
>>>>
>>>> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
>>>> ---
>>>>    tests/ahci_test.in       |  2 +-
>>>>    tests/ehci_test.in       |  2 +-
>>>>    tests/ohci_test.in       |  2 +-
>>>>    tests/pata_test.in       |  2 +-
>>>>    tests/uhci_test.in       |  2 +-
>>>>    tests/util/grub-shell.in | 14 ++++++++++++++
>>>>    6 files changed, 19 insertions(+), 5 deletions(-)
>>>>
>>>> diff --git a/tests/ahci_test.in b/tests/ahci_test.in
>>>> index 6d2e61d4e..70646a24e 100644
>>>> --- a/tests/ahci_test.in
>>>> +++ b/tests/ahci_test.in
>>>> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
>>>> ${grub_modinfo_platform}" in
>>>>        mips*-arc | mips*-qemu_mips)
>>>>          exit 77;;
>>>>        # FIXME: No native drivers are available for those
>>>> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
>>>> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi |
>>>> loongarch64-
>>>> efi)
>>>>          exit 77;;
>>>>    esac
>>>>    
>>>> diff --git a/tests/ehci_test.in b/tests/ehci_test.in
>>>> index df671b4b6..bf823a5de 100644
>>>> --- a/tests/ehci_test.in
>>>> +++ b/tests/ehci_test.in
>>>> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
>>>> ${grub_modinfo_platform}" in
>>>>        mips*-arc | mips*-qemu_mips)
>>>>          exit 77;;
>>>>        # FIXME: No native drivers are available for those
>>>> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
>>>> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi |
>>>> loongarch64-
>>>> efi)
>>>>          exit 77;;
>>>>    esac
>>>>    
>>>> diff --git a/tests/ohci_test.in b/tests/ohci_test.in
>>>> index 741ad881f..a40d3bc0a 100644
>>>> --- a/tests/ohci_test.in
>>>> +++ b/tests/ohci_test.in
>>>> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
>>>> ${grub_modinfo_platform}" in
>>>>        mips*-arc | mips*-qemu_mips)
>>>>          exit 77;;
>>>>        # FIXME: No native drivers are available for those
>>>> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
>>>> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi |
>>>> loongarch64-
>>>> efi)
>>>>          exit 77;;
>>>>    esac
>>>>    
>>>> diff --git a/tests/pata_test.in b/tests/pata_test.in
>>>> index 31144a8fd..4d0e7d573 100644
>>>> --- a/tests/pata_test.in
>>>> +++ b/tests/pata_test.in
>>>> @@ -33,7 +33,7 @@ case "${grub_modinfo_target_cpu}-
>>>> ${grub_modinfo_platform}" in
>>>>        i386-efi)
>>>>          exit 77;;
>>>>        # FIXME: No native drivers are available for those
>>>> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
>>>> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi |
>>>> loongarch64-
>>>> efi)
>>>>          exit 77;;
>>>>        i386-ieee1275)
>>>>          disk=hdb
>>>> diff --git a/tests/uhci_test.in b/tests/uhci_test.in
>>>> index 5aa5eb726..de199a281 100644
>>>> --- a/tests/uhci_test.in
>>>> +++ b/tests/uhci_test.in
>>>> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
>>>> ${grub_modinfo_platform}" in
>>>>        mips*-arc | mips*-qemu_mips)
>>>>          exit 77;;
>>>>        # FIXME: No native drivers are available for those
>>>> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
>>>> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi |
>>>> loongarch64-
>>>> efi)
>>>>          exit 77;;
>>>>    esac
>>>>    
>>>> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
>>>> index 75f71dc1a..bbeb63ef4 100644
>>>> --- a/tests/util/grub-shell.in
>>>> +++ b/tests/util/grub-shell.in
>>>> @@ -208,6 +208,16 @@ case "${grub_modinfo_target_cpu}-
>>>> ${grub_modinfo_platform}" in
>>>>          disk="device virtio-blk-device,drive=hd1 -drive
>>>> if=none,id=hd1,file="
>>>>          serial_port=efi0
>>>>          ;;
>>>> +    loongarch64-efi)
>>>> +       qemu=qemu-system-loongarch64
>>>> +       boot=hd
>>>> +       console=console
>>>> +       trim=1
>>>> +       qemuopts="-machine virt -cpu la464-loongarch-cpu -smp 4 -
>>>> nographic -m 4G \
>>>> +                 -bios /usr/share/edk2/loongarch64/QEMU_CODE.fd
>>>> $qemuopts"
>>>
>>> The tests are only officially supported on Debian. So is this
>>> firmware
>>> file installed from a Debian package? If so what is the package
>>> name
>>> and
>>> what apt repository is it located?
>>
>> I did a local test on archlinux, the package is "edk2-loongarch64",
>> the
>> installation directory refers to the packaging rules of fedora and
>> archlinux, it will be installed in the "/usr/share/edk2/<arch>/"
>> directory.
>>
>> edk2-aarch64 on fedora:
>> https://koji.fedoraproject.org/koji/rpminfo?rpmID=33833091
>> edk2-riscv64 on fedora:
>> https://koji.fedoraproject.org/koji/rpminfo?rpmID=33833092
>>
>> edk2-aarch64 on archlinux:
>> https://archlinux.org/packages/extra/any/edk2-aarch64/
>> edk2-arm on archlinux:
>> https://archlinux.org/packages/extra/any/edk2-arm/
>> edk2-loongarch64 on archlinux:
>> https://mirrors.wsyu.edu.cn/loongarch/archlinux/extra/os/loong64/edk2-loongarch64-202211-4-any.pkg.tar.zst
>>
> 
> debian doesn't support LoongArch yet, maybe I should use "-L" to load
> "QEMU_CODE.fd" from the current directory as in previous versions?
>>>
>>> Glenn
>>>
>>>> +       disk="device virtio-blk-pci,drive=hd1 -drive
>>>> if=none,id=hd1,file="
>>>> +       serial_port=
>>>> +       ;;
>>>>        *)
>>>>          boot=hd
>>>>          qemu=qemu-system-i386
>>>> @@ -423,6 +433,8 @@ fi
>>>>    if [ x$boot = xhd ]; then
>>>>        if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}"
>>>> =
>>>> arm64-efi ] || [ "${grub_modinfo_target_cpu}-
>>>> ${grub_modinfo_platform}" = arm-efi ]; then
>>>>          device="device virtio-blk-device,drive=hd0 -drive
>>>> if=none,id=hd0,file="
>>>> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}"
>>>> =
>>>> loongarch64-efi ]; then
>>>> +       device="device virtio-blk-pci,drive=grubdisk -drive
>>>> if=none,id=grubdisk,file="
>>>>        elif [ "${grub_modinfo_target_cpu}-
>>>> ${grub_modinfo_platform}"
>>>> = mips-arc ]; then
>>>>          device="hdb "
>>>>        else
>>>> @@ -433,6 +445,8 @@ fi
>>>>    if [ x$boot = xcd ]; then
>>>>        if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}"
>>>> =
>>>> arm64-efi ] || [ "${grub_modinfo_target_cpu}-
>>>> ${grub_modinfo_platform}" = arm-efi ]; then
>>>>          device="device virtio-blk-device,drive=cd0 -drive
>>>> if=none,id=cd0,media=cdrom,file="
>>>> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}"
>>>> =
>>>> loongarch64-efi ]; then
>>>> +       device="device virtio-blk-pci,drive=grubcd -drive
>>>> if=none,id=grubcd,media=cdrom,file="
>>>>        elif [ "${grub_modinfo_target_cpu}-
>>>> ${grub_modinfo_platform}"
>>>> = powerpc-ieee1275 ] && [ x$pseries != xy ] ; then
>>>>          device="-drive if=ide,media=cdrom,file="
>>>>        else
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> 


