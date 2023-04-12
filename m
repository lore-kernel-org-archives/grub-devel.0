Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pmfbH-0004sQ-UY
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2023 14:53:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pmfbG-0004qV-6x
 for grub-devel@gnu.org; Wed, 12 Apr 2023 14:53:46 -0400
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pmfbC-0003ld-92
 for grub-devel@gnu.org; Wed, 12 Apr 2023 14:53:45 -0400
Received: by mail-qv1-xf29.google.com with SMTP id lz6so8310577qvb.6
 for <grub-devel@gnu.org>; Wed, 12 Apr 2023 11:53:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112; t=1681325620;
 x=1683917620; 
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=NlkVr9XUKtu1+wa6MSkY9+qmqKoBg+SdzCv4D7nON24=;
 b=tp5e2eGuiGJ9QR7p5/yVRsUrMneRTaHC2R+SXhnAkWHojHUlZQO2C2tWHhhKGF+TA9
 oegNHZrXWaTuoZP7HNvoMQei/eE5KQ+LzbRrqqsOWe/FI2zAxiw/2oPaqe4WD/1vVTkL
 ntHXS9KUIjviOc97u7SCpGIwM4LBH0XSbSFRDoqjGcCJ8mUnt7R3VsLDkDZbZ4o8si9z
 CgqkkMBai4odQHUGVemZmFzCKNic4G3kUVmMUiO1Zs4ua3AsnIHB92QUjBQ1gtGTxIKa
 0HKYebXMhH2Btl3rh4Dv/b4+40QF5nrk0L0fHJZiwBnTFa3fTB/dS/kfX+Dp+mcfkZth
 FRKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1681325620; x=1683917620;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=NlkVr9XUKtu1+wa6MSkY9+qmqKoBg+SdzCv4D7nON24=;
 b=ZekIihvhL/fcCfkyheum3T/tbgTxlLH9hupgnMsiQSHeaNQl0gUbkAX3oU1XXIF3F3
 OshW3bMFFOxywhaKhmYvU0XHPSLNYWpS3Jp8S/Icl8oXi1nVpA/SWdVnkj45h3k/+Ql+
 T3i5unLK2maBZy2tzMjTUKEwRLdwSfXgIhGczffnj5JAG2/kyL98pgshcPS15uwmflZJ
 sNik3TleUcXfCjZg56eRpWcF5fOqE7I8vQc/oe3zhSuCT1z6D8VJ9qvrpM+YD3z4Fu7U
 ursm6tzbjw8hi+nHhOyJtvq6OV/BWqGBU14gA7woStkrGvrzjKP4WFSB4Y5UJX4MxRD3
 359Q==
X-Gm-Message-State: AAQBX9fOfdW+a9tuJhTQ7wVdfnxrb8RHQMtx9fiSQsQn9Kf8jV+bPjPA
 EdO7GtFZMpoUuJAZfs6wK4md9vy3Okja0lnR5+o=
X-Google-Smtp-Source: AKy350YGvOUwvNUQUVjgYs6khruPNF5W/1CmXN3rp2Lz6IAoCcWGjlmQg5tyYFJpv6g84GBa5Yohhg==
X-Received: by 2002:a05:6214:76e:b0:5e0:e52c:5d7a with SMTP id
 f14-20020a056214076e00b005e0e52c5d7amr4376061qvz.38.1681325620335; 
 Wed, 12 Apr 2023 11:53:40 -0700 (PDT)
Received: from [10.41.0.87] ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 dz8-20020ad45888000000b005dd8b9345a2sm4300219qvb.58.2023.04.12.11.53.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 12 Apr 2023 11:53:39 -0700 (PDT)
Message-ID: <ec5216d4-9ea6-9ea1-9018-49071fd0d763@efficientek.com>
Date: Wed, 12 Apr 2023 15:53:36 -0300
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::f29;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf29.google.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, NICE_REPLY_A=-1.083, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Wed, 12 Apr 2023 18:53:46 -0000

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
>> "tests/grub_func_test.in" file, it is reset to 512M.
> After modifying "test/grub_func_test.in", I made a test, but it failed,
> the log is below, I'm not sure if it's related to grub, please check,
> thanks.
> 
> https://gist.github.com/yetist/7abfb78b84f06dc198148ce6e344d7bb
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

This is something we've yet to resolve well, IMO. Currently the absolute 
path should be to the location that the firmware resides in Debian. 
Since, as you note, there is no Debian package yet, there is no such 
path. I suppose for now, you can keep the path as is, with the idea of 
changing it to the Debian path when that becomes available.

I have a pending patch that looks first in the source directory and then 
in an absolute path, which is the Debian location. When that gets 
merged, the firmware file name searched for in the source directory 
should not be "QEMU_CODE.fd", which is too generic. Can you think of a 
name more specific to LoongArch? Maybe LOONGARCH64_CODE.fd? This should 
probably be the name for the absolute path as well (notice how fedora 
names riscv64 firmware).

Glenn


