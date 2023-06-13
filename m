Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8yRz-00022A-8O
	for mharc-grub-devel@gnu.org; Tue, 13 Jun 2023 03:28:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mengqinggang@loongson.cn>)
 id 1q8yRw-00021s-S4
 for grub-devel@gnu.org; Tue, 13 Jun 2023 03:28:20 -0400
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mengqinggang@loongson.cn>) id 1q8yRt-0007Gp-Bx
 for grub-devel@gnu.org; Tue, 13 Jun 2023 03:28:20 -0400
Received: from loongson.cn (unknown [10.20.4.171])
 by gateway (Coremail) with SMTP id _____8DxTuuMGohkBYAEAA--.9497S3;
 Tue, 13 Jun 2023 15:28:13 +0800 (CST)
Received: from [10.20.4.171] (unknown [10.20.4.171])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8DxVeSLGohkqKEYAA--.5139S3; 
 Tue, 13 Jun 2023 15:28:12 +0800 (CST)
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
To: Xiaotian Wu <wuxiaotian@loongson.cn>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Xi Ruoyao <xry111@xry111.site>, git@xen0n.name, chenhuacai@kernel.org
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
 <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
 <6650c6225566779ddba3478dc9ebcd21876544e8.camel@loongson.cn>
 <859388cf-d741-efbd-2cfe-2b856f075e7d@loongson.cn>
 <82776bbb442ea2bd752f9e9ebaf63cd904b8c1a6.camel@loongson.cn>
 <0e94e3ec-6015-ffcf-fa84-a0e50a6bfb7f@loongson.cn>
 <500a70d398ed34c0f36945232cc6f84eb2260c6d.camel@loongson.cn>
 <0d52727d2bca447c3a2fb94e40e8e15f75f6a5e1.camel@loongson.cn>
From: mengqinggang <mengqinggang@loongson.cn>
Message-ID: <ad2aed57-d957-f593-b8da-60cac4fd00ec@loongson.cn>
Date: Tue, 13 Jun 2023 15:28:11 +0800
User-Agent: Mozilla/5.0 (X11; Linux mips64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <0d52727d2bca447c3a2fb94e40e8e15f75f6a5e1.camel@loongson.cn>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
Content-Language: en-US
X-CM-TRANSID: AQAAf8DxVeSLGohkqKEYAA--.5139S3
X-CM-SenderInfo: 5phqw15lqjwttqj6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxZw1UKFykKr13uFyDtF4DZFc_yoWruFW5p3
 48JF13tFWUJw1fAr17tw1UJ345Kr18J34UXr15Jr18Jr4qyr1jqF47Zr1YgF1DJw48Gr1j
 qr1Uta47ur15ArcCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUB2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
 xVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
 AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
 XVWUAwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI4
 8JMxk0xIA0c2IEe2xFo4CEbIxvr21l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
 Jr0_Gr1l4IxYO2xFxVAFwI0_GFv_Wrylx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
 xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0
 cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8V
 AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E
 14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU4oGQDUUUU
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=mengqinggang@loongson.cn; helo=mail.loongson.cn
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.096,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 13 Jun 2023 07:28:21 -0000

Just like Xi Ruoyao said, just pass -mno-relax option to gcc.


在 2023/6/13 下午3:22, Xiaotian Wu 写道:
> Maybe you can tell me how to add compiler options, thank you.
>
> 在 2023-06-13星期二的 14:54 +0800，Xiaotian Wu写道：
>> 在 2023-06-13星期二的 14:33 +0800，mengqinggang写道：
>>> LDFLAGS do not affect relocations generation. If just modify
>>> LDFLAGS,
>>> grub still needs to process relaxation relocations.
>>>   
>> According to you, the no-relax test logic of sparc64 is wrong? So we
>> still need patch #5 in v2?
>>
>>> 在 2023/6/13 下午2:22, Xiaotian Wu 写道:
>>>   
>>>> 在 2023-06-13星期二的 11:25 +0800，mengqinggang写道：
>>>>   
>>>>> Is this  patch used to check if ld supports --no-relax option?
>>>>> It need to pass -mno-relax option to as or gcc to disable
>>>>> binutils
>>>>> generate relaxation relocations.
>>>>>
>>>> Check "-mno-relax" and "-Wl,--no-relax" in order, if "-mno-relax"
>>>> is
>>>> valid, then LDFLAGS="$LDFLAGS -mno-relax"; if "-Wl,--no-relax" is
>>>> valid, then LDFLAGS="$LDFLAGS -Wl,--no-relax", otherwise report
>>>> an
>>>> error.
>>>>
>>>> The full code is here:
>>>> https://github.com/loongarch64/grub/blob/dev-master/configure.ac#L976-L1000
>>>>
>>>> Using binutils 2.40, the LDFLAGS value displayed in the Makefile
>>>> is
>>>> as
>>>> follows, without "-mno-relax" in it:
>>>>
>>>> TARGET_LDFLAGS =  "-Wl,--no-relax -no-pie -Wl,--build-id=none"
>>>>
>>>>   
>>>>> 在 2023/6/13 上午10:37, Xiaotian Wu 写道:
>>>>>   
>>>>>   
>>>>>> New patch is ready:
>>>>>> https://github.com/loongarch64/grub/commits/dev-master
>>>>>>
>>>>>> I need your help to confirm that binutils-2.40 and binutils-
>>>>>> dev
>>>>>> code
>>>>>> have the same behavior when using compile options, thanks.
>>>>>>
>>>>>> 在 2023-06-12星期一的 06:35 +0800，Xi Ruoyao via Grub-devel写道：
>>>>>>   
>>>>>>   
>>>>>>> On Wed, 2023-06-07 at 15:34 +0800, Xiaotian Wu wrote:
>>>>>>>   
>>>>>>>   
>>>>>>>> Because the binutils of the loongarch architecture adds
>>>>>>>> relaxation
>>>>>>>> support [1], the next version of binutils will not be
>>>>>>>> able
>>>>>>>> to
>>>>>>>> build
>>>>>>>> grub.
>>>>>>>>
>>>>>>>> So we added the R_LARCH_B16, R_LARCH_B21 and
>>>>>>>> R_LARCH_RELAX
>>>>>>>> relocations
>>>>>>>> to enhance grub compatibility.
>>>>>>> Wouldn't it be easier to just pass -mno-relax to the
>>>>>>> toolchain
>>>>>>> when
>>>>>>> we
>>>>>>> build GRUB?  I don't think it makes too much sense to
>>>>>>> perform
>>>>>>> relaxation
>>>>>>> on a boot loader.  The boot loader is generally the coldest
>>>>>>> code
>>>>>>> paths
>>>>>>> in a system, so relaxing it won't give any real benefit
>>>>>>> (well, if
>>>>>>> you
>>>>>>> reboot a system 100 times you may finally save one second),
>>>>>>> but
>>>>>>> increases the maintenance burden.
>>>>>>>
>>>>>>> Consider a new relaxation pattern is added after we release
>>>>>>> GRUB
>>>>>>> 2.12.
>>>>>>> Then if we simply pass -mno-relax, GRUB 2.12 will continue
>>>>>>> to
>>>>>>> work.
>>>>>>> But
>>>>>>> if we try to "support" relaxation this way, every distro
>>>>>>> will
>>>>>>> have to
>>>>>>> patch GRUB 2.12 when the toolchain is updated.
>>>>>>>
>>>>>>>   
>>>>>>>   
>>>>>>>> [1]:
>>>>>>>> https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=56576f4a722b7398d35802ecf7d4185c27d6d69b
>>>>>>>>
>>>>>>>> v1->v2:
>>>>>>>> - split patch
>>>>>>>> - drop cast code
>>>>>>>>
>>>>>>>> Xiaotian Wu (5):
>>>>>>>>    Use the correct format specifier for formatted output
>>>>>>>>    loongarch: Optimize code using pc variable
>>>>>>>>    loongarch: Rename function names
>>>>>>>>    loongarch: Add ELF relocation types documentation and
>>>>>>>> comments
>>>>>>>>    loongarch: Add relaxation support
>>>>>>>>
>>>>>>>>   grub-core/kern/arm64/dl_helper.c       |  4 +-
>>>>>>>>   grub-core/kern/loongarch64/dl.c        | 21 +++++++-
>>>>>>>>   grub-core/kern/loongarch64/dl_helper.c | 72
>>>>>>>> ++++++++++++++++++++++++-
>>>>>>>> -
>>>>>>>>   include/grub/elf.h                     |  3 ++
>>>>>>>>   include/grub/loongarch64/reloc.h       |  6 ++-
>>>>>>>>   util/grub-mkimagexx.c                  | 28 ++++++++--
>>>>>>>>   util/grub-module-verifier.c            |  3 ++
>>>>>>>>   7 files changed, 124 insertions(+), 13 deletions(-)
>>>>>>>>
>>>>>   
>>>   


