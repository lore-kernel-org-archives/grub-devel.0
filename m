Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oKxpM-0005hA-UM
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2022 04:09:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48336)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1oKxp0-0005d8-3E
 for grub-devel@gnu.org; Mon, 08 Aug 2022 04:09:18 -0400
Received: from mail.loongson.cn ([114.242.206.163]:45366 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1oKxow-0002P9-UM
 for grub-devel@gnu.org; Mon, 08 Aug 2022 04:09:09 -0400
Received: from [10.40.24.75] (unknown [192.168.200.1])
 by mail.loongson.cn (Coremail) with SMTP id AQAAf9DxAM+YxPBiP_kJAA--.33659S3; 
 Mon, 08 Aug 2022 16:08:57 +0800 (CST)
Subject: Re: [PATCH v7 10/10] tests: add support for LoongArch
To: development@efficientek.com
Cc: grub-devel@gnu.org, git@xen0n.name, daniel.kiper@oracle.com
References: <20220804130143.9406-1-wuxiaotian@loongson.cn>
 <20220804130143.9406-11-wuxiaotian@loongson.cn>
 <20220804235829.7de86e1c@crass-HP-ZBook-15-G2>
From: Xiaotian Wu <wuxiaotian@loongson.cn>
Message-ID: <81ecc6ac-11bf-a2d6-77b3-fc2ffa87f59a@loongson.cn>
Date: Mon, 8 Aug 2022 16:08:55 +0800
User-Agent: Mozilla/5.0 (X11; Linux mips64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20220804235829.7de86e1c@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=gbk; format=flowed
Content-Transfer-Encoding: 8bit
Content-Language: en-US
X-CM-TRANSID: AQAAf9DxAM+YxPBiP_kJAA--.33659S3
X-Coremail-Antispam: 1UD129KBjvJXoWxtrW5ZrWDZFy7ZF4xuFy8Krg_yoW7AF18pa
 y7Xa4FyF4xGr17u3WIga4UJr4fCw40vryfCryaq3yFkan5C3s0qF1ayrn5CF15XasxX3Wx
 Zr18Kr9YqFsxuw7anT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAMCF3QvP-Y7AADs8
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, MIME_CHARSET_FARAWAY=2.45,
 NICE_REPLY_A=-0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 08 Aug 2022 08:09:27 -0000


ÔÚ 2022/8/5 ÏÂÎç12:58, Glenn Washburn Ð´µÀ:
> On Thu,  4 Aug 2022 21:01:44 +0800
> Xiaotian Wu <wuxiaotian@loongson.cn> wrote:
>
>> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
>> ---
>>   tests/ahci_test.in       |  2 +-
>>   tests/ehci_test.in       |  2 +-
>>   tests/ohci_test.in       |  2 +-
>>   tests/pata_test.in       |  2 +-
>>   tests/uhci_test.in       |  2 +-
>>   tests/util/grub-shell.in | 14 ++++++++++++++
>>   6 files changed, 19 insertions(+), 5 deletions(-)
>>
>> diff --git a/tests/ahci_test.in b/tests/ahci_test.in
>> index 6d2e61d4e..70646a24e 100644
>> --- a/tests/ahci_test.in
>> +++ b/tests/ahci_test.in
>> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>>       mips*-arc | mips*-qemu_mips)
>>   	exit 77;;
>>       # FIXME: No native drivers are available for those
>> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
>> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>>   	exit 77;;
>>   esac
>>   
>> diff --git a/tests/ehci_test.in b/tests/ehci_test.in
>> index df671b4b6..bf823a5de 100644
>> --- a/tests/ehci_test.in
>> +++ b/tests/ehci_test.in
>> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>>       mips*-arc | mips*-qemu_mips)
>>   	exit 77;;
>>       # FIXME: No native drivers are available for those
>> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
>> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>>   	exit 77;;
>>   esac
>>   
>> diff --git a/tests/ohci_test.in b/tests/ohci_test.in
>> index 741ad881f..a40d3bc0a 100644
>> --- a/tests/ohci_test.in
>> +++ b/tests/ohci_test.in
>> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>>       mips*-arc | mips*-qemu_mips)
>>   	exit 77;;
>>       # FIXME: No native drivers are available for those
>> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
>> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>>   	exit 77;;
>>   esac
>>   
>> diff --git a/tests/pata_test.in b/tests/pata_test.in
>> index 31144a8fd..4d0e7d573 100644
>> --- a/tests/pata_test.in
>> +++ b/tests/pata_test.in
>> @@ -33,7 +33,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>>       i386-efi)
>>   	exit 77;;
>>       # FIXME: No native drivers are available for those
>> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
>> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>>   	exit 77;;
>>       i386-ieee1275)
>>   	disk=hdb
>> diff --git a/tests/uhci_test.in b/tests/uhci_test.in
>> index 5aa5eb726..de199a281 100644
>> --- a/tests/uhci_test.in
>> +++ b/tests/uhci_test.in
>> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>>       mips*-arc | mips*-qemu_mips)
>>   	exit 77;;
>>       # FIXME: No native drivers are available for those
>> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
>> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
>>   	exit 77;;
>>   esac
>>   
>> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
>> index 4828afb7c..edf738c2a 100644
>> --- a/tests/util/grub-shell.in
>> +++ b/tests/util/grub-shell.in
>> @@ -194,6 +194,16 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>>   	disk="device virtio-blk-device,drive=hd1 -drive if=none,id=hd1,file="
>>   	serial_port=efi0
>>   	;;
>> +    loongarch64-efi)
>> +	qemu=qemu-system-loongarch64
>> +	boot=hd
>> +	console=console
>> +	trim=1
>> +	qemuopts="-machine virt -cpu la464 -smp 2 -nographic -L ${srcdir} \
>> +		  -bios edk2-loongarch64-code.fd $qemuopts"
>> +	disk="device virtio-blk-pci,drive=hd1 -drive if=none,id=hd1,file="
>> +	serial_port=
>> +	;;
>>       *)
>>   	boot=hd
>>   	qemu=qemu-system-i386
>> @@ -395,6 +405,8 @@ fi
>>   if [ x$boot = xhd ]; then
>>       if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm64-efi ] || [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm-efi ]; then
>>   	device="device virtio-blk-device,drive=hd0 -drive if=none,id=hd0,file="
>> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = loongarch64-efi ]; then
>> +	device="device virtio-blk-pci,drive=hd0 -drive if=none,id=hd0,file="
> I thought you were going to change hd0 to "grubdisk" (I actually
> suggested grubdev, but I think grubdisk is better).
OK, maybe in this patch, I should change the "hd0" to "grubdisk0", "hd1" 
to "grubdisk1", and change the "cd0" to "grubcd"?
>
>>       elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = mips-arc ]; then
>>   	device="hdb "
>>       else
>> @@ -405,6 +417,8 @@ fi
>>   if [ x$boot = xcd ]; then
>>       if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm64-efi ] || [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = arm-efi ]; then
>>   	device="device virtio-blk-device,drive=cd0 -drive if=none,id=cd0,media=cdrom,file="
>> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = loongarch64-efi ]; then
>> +	device="device virtio-blk-pci,drive=cd0 -drive if=none,id=cd0,media=cdrom,file="
> Would be nice to change cd0 to "grubcd" also.
>
> Glenn
>
>>       elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = powerpc-ieee1275 ] && [ x$pseries != xy ] ; then
>>   	device="-drive if=ide,media=cdrom,file="
>>       else

-- 
Best Regards
Xiaotian Wu


