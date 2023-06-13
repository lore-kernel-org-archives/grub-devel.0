Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8xbF-00017H-VE
	for mharc-grub-devel@gnu.org; Tue, 13 Jun 2023 02:33:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mengqinggang@loongson.cn>)
 id 1q8xbD-000171-S5
 for grub-devel@gnu.org; Tue, 13 Jun 2023 02:33:51 -0400
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mengqinggang@loongson.cn>) id 1q8xb9-0005wK-Qr
 for grub-devel@gnu.org; Tue, 13 Jun 2023 02:33:51 -0400
Received: from loongson.cn (unknown [10.20.4.171])
 by gateway (Coremail) with SMTP id _____8Bxb+vEDYhk53cEAA--.9550S3;
 Tue, 13 Jun 2023 14:33:40 +0800 (CST)
Received: from [10.20.4.171] (unknown [10.20.4.171])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8CxG8rDDYhkN48YAA--.61387S3; 
 Tue, 13 Jun 2023 14:33:40 +0800 (CST)
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
To: Xiaotian Wu <wuxiaotian@loongson.cn>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Xi Ruoyao <xry111@xry111.site>, git@xen0n.name, chenhuacai@kernel.org
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
 <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
 <6650c6225566779ddba3478dc9ebcd21876544e8.camel@loongson.cn>
 <859388cf-d741-efbd-2cfe-2b856f075e7d@loongson.cn>
 <82776bbb442ea2bd752f9e9ebaf63cd904b8c1a6.camel@loongson.cn>
From: mengqinggang <mengqinggang@loongson.cn>
Message-ID: <0e94e3ec-6015-ffcf-fa84-a0e50a6bfb7f@loongson.cn>
Date: Tue, 13 Jun 2023 14:33:39 +0800
User-Agent: Mozilla/5.0 (X11; Linux mips64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <82776bbb442ea2bd752f9e9ebaf63cd904b8c1a6.camel@loongson.cn>
Content-Type: multipart/alternative;
 boundary="------------49AABF844329CA6DD24E762A"
Content-Language: en-US
X-CM-TRANSID: AQAAf8CxG8rDDYhkN48YAA--.61387S3
X-CM-SenderInfo: 5phqw15lqjwttqj6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxGw1DWrWDur17JFy8tFyUtwc_yoW5Zw1xpa
 y8Cr13JayxG34xGrnrtw18u3y5Gw18Xa47JF15XF18CrsxJryjvF4FvFyYgFnrXw4SgrWj
 qr18K3W7uFn8ArcCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnRJUUU9Fb4IE77IF4wAF
 F20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r
 1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAF
 wI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67
 AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq
 07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1lYx0E2Ix0cI8IcVAFwI0_JrI_Jr
 ylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCj
 r7xvwVCIw2I0I7xG6c02F41lc7I2V7IY0VAS07AlzVAYIcxG8wCF04k20xvY0x0EwIxGrw
 CFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v2
 6r106r1rMI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2
 Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_
 Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMI
 IF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU14rW5UUUUU=
 =
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=mengqinggang@loongson.cn; helo=mail.loongson.cn
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 NICE_REPLY_A=-0.096, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 13 Jun 2023 06:33:52 -0000

This is a multi-part message in MIME format.
--------------49AABF844329CA6DD24E762A
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit

LDFLAGS do not affect relocations generation. If just modify LDFLAGS,
grub still needs to process relaxation relocations.
  

在 2023/6/13 下午2:22, Xiaotian Wu 写道:
> 在 2023-06-13星期二的 11:25 +0800，mengqinggang写道：
>> Is this  patch used to check if ld supports --no-relax option?
>> It need to pass -mno-relax option to as or gcc to disable binutils
>> generate relaxation relocations.
>>
> Check "-mno-relax" and "-Wl,--no-relax" in order, if "-mno-relax" is
> valid, then LDFLAGS="$LDFLAGS -mno-relax"; if "-Wl,--no-relax" is
> valid, then LDFLAGS="$LDFLAGS -Wl,--no-relax", otherwise report an
> error.
>
> The full code is here:
> https://github.com/loongarch64/grub/blob/dev-master/configure.ac#L976-L1000
>
> Using binutils 2.40, the LDFLAGS value displayed in the Makefile is as
> follows, without "-mno-relax" in it:
>
> TARGET_LDFLAGS =  "-Wl,--no-relax -no-pie -Wl,--build-id=none"
>
>> 在 2023/6/13 上午10:37, Xiaotian Wu 写道:
>>   
>>> New patch is ready:
>>> https://github.com/loongarch64/grub/commits/dev-master
>>>
>>> I need your help to confirm that binutils-2.40 and binutils-dev
>>> code
>>> have the same behavior when using compile options, thanks.
>>>
>>> 在 2023-06-12星期一的 06:35 +0800，Xi Ruoyao via Grub-devel写道：
>>>   
>>>> On Wed, 2023-06-07 at 15:34 +0800, Xiaotian Wu wrote:
>>>>   
>>>>> Because the binutils of the loongarch architecture adds
>>>>> relaxation
>>>>> support [1], the next version of binutils will not be able to
>>>>> build
>>>>> grub.
>>>>>
>>>>> So we added the R_LARCH_B16, R_LARCH_B21 and R_LARCH_RELAX
>>>>> relocations
>>>>> to enhance grub compatibility.
>>>> Wouldn't it be easier to just pass -mno-relax to the toolchain
>>>> when
>>>> we
>>>> build GRUB?  I don't think it makes too much sense to perform
>>>> relaxation
>>>> on a boot loader.  The boot loader is generally the coldest code
>>>> paths
>>>> in a system, so relaxing it won't give any real benefit (well, if
>>>> you
>>>> reboot a system 100 times you may finally save one second), but
>>>> increases the maintenance burden.
>>>>
>>>> Consider a new relaxation pattern is added after we release GRUB
>>>> 2.12.
>>>> Then if we simply pass -mno-relax, GRUB 2.12 will continue to
>>>> work.
>>>> But
>>>> if we try to "support" relaxation this way, every distro will
>>>> have to
>>>> patch GRUB 2.12 when the toolchain is updated.
>>>>
>>>>   
>>>>> [1]:
>>>>> https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=56576f4a722b7398d35802ecf7d4185c27d6d69b
>>>>>
>>>>> v1->v2:
>>>>> - split patch
>>>>> - drop cast code
>>>>>
>>>>> Xiaotian Wu (5):
>>>>>    Use the correct format specifier for formatted output
>>>>>    loongarch: Optimize code using pc variable
>>>>>    loongarch: Rename function names
>>>>>    loongarch: Add ELF relocation types documentation and
>>>>> comments
>>>>>    loongarch: Add relaxation support
>>>>>
>>>>>   grub-core/kern/arm64/dl_helper.c       |  4 +-
>>>>>   grub-core/kern/loongarch64/dl.c        | 21 +++++++-
>>>>>   grub-core/kern/loongarch64/dl_helper.c | 72
>>>>> ++++++++++++++++++++++++-
>>>>> -
>>>>>   include/grub/elf.h                     |  3 ++
>>>>>   include/grub/loongarch64/reloc.h       |  6 ++-
>>>>>   util/grub-mkimagexx.c                  | 28 ++++++++--
>>>>>   util/grub-module-verifier.c            |  3 ++
>>>>>   7 files changed, 124 insertions(+), 13 deletions(-)
>>>>>
>>   

--------------49AABF844329CA6DD24E762A
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: 8bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <pre style="color: rgb(0, 0, 0); font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; overflow-wrap: break-word;" wrap="soft">LDFLAGS do not affect relocations generation. If just modify LDFLAGS,
grub still needs to process relaxation relocations.
 
</pre>
    <div class="moz-cite-prefix">在 2023/6/13 下午2:22, Xiaotian Wu 写道:<br>
    </div>
    <blockquote type="cite"
      cite="mid:82776bbb442ea2bd752f9e9ebaf63cd904b8c1a6.camel@loongson.cn">
      <pre class="moz-quote-pre" wrap="">在 2023-06-13星期二的 11:25 +0800，mengqinggang写道：
</pre>
      <blockquote type="cite">
        <pre class="moz-quote-pre" wrap="">Is this  patch used to check if ld supports --no-relax option?
It need to pass -mno-relax option to as or gcc to disable binutils
generate relaxation relocations.

</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">
Check "-mno-relax" and "-Wl,--no-relax" in order, if "-mno-relax" is
valid, then LDFLAGS="$LDFLAGS -mno-relax"; if "-Wl,--no-relax" is
valid, then LDFLAGS="$LDFLAGS -Wl,--no-relax", otherwise report an
error.

The full code is here:
<a class="moz-txt-link-freetext" href="https://github.com/loongarch64/grub/blob/dev-master/configure.ac#L976-L1000">https://github.com/loongarch64/grub/blob/dev-master/configure.ac#L976-L1000</a>

Using binutils 2.40, the LDFLAGS value displayed in the Makefile is as
follows, without "-mno-relax" in it:

TARGET_LDFLAGS =  "-Wl,--no-relax -no-pie -Wl,--build-id=none"

</pre>
      <blockquote type="cite">
        <pre class="moz-quote-pre" wrap="">在 2023/6/13 上午10:37, Xiaotian Wu 写道:
 
</pre>
        <blockquote type="cite">
          <pre class="moz-quote-pre" wrap="">New patch is ready:
<a class="moz-txt-link-freetext" href="https://github.com/loongarch64/grub/commits/dev-master">https://github.com/loongarch64/grub/commits/dev-master</a>

I need your help to confirm that binutils-2.40 and binutils-dev
code
have the same behavior when using compile options, thanks.

在 2023-06-12星期一的 06:35 +0800，Xi Ruoyao via Grub-devel写道：
 
</pre>
          <blockquote type="cite">
            <pre class="moz-quote-pre" wrap="">On Wed, 2023-06-07 at 15:34 +0800, Xiaotian Wu wrote:
 
</pre>
            <blockquote type="cite">
              <pre class="moz-quote-pre" wrap="">Because the binutils of the loongarch architecture adds
relaxation
support [1], the next version of binutils will not be able to
build
grub.

So we added the R_LARCH_B16, R_LARCH_B21 and R_LARCH_RELAX
relocations
to enhance grub compatibility.
</pre>
            </blockquote>
            <pre class="moz-quote-pre" wrap="">Wouldn't it be easier to just pass -mno-relax to the toolchain
when
we
build GRUB?  I don't think it makes too much sense to perform
relaxation
on a boot loader.  The boot loader is generally the coldest code
paths
in a system, so relaxing it won't give any real benefit (well, if
you
reboot a system 100 times you may finally save one second), but
increases the maintenance burden.

Consider a new relaxation pattern is added after we release GRUB
2.12. 
Then if we simply pass -mno-relax, GRUB 2.12 will continue to
work. 
But
if we try to "support" relaxation this way, every distro will
have to
patch GRUB 2.12 when the toolchain is updated.

 
</pre>
            <blockquote type="cite">
              <pre class="moz-quote-pre" wrap="">[1]:
<a class="moz-txt-link-freetext" href="https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=56576f4a722b7398d35802ecf7d4185c27d6d69b">https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=56576f4a722b7398d35802ecf7d4185c27d6d69b</a>

v1-&gt;v2:
- split patch
- drop cast code

Xiaotian Wu (5):
  Use the correct format specifier for formatted output
  loongarch: Optimize code using pc variable
  loongarch: Rename function names
  loongarch: Add ELF relocation types documentation and
comments
  loongarch: Add relaxation support

 grub-core/kern/arm64/dl_helper.c       |  4 +-
 grub-core/kern/loongarch64/dl.c        | 21 +++++++-
 grub-core/kern/loongarch64/dl_helper.c | 72
++++++++++++++++++++++++-
-
 include/grub/elf.h                     |  3 ++
 include/grub/loongarch64/reloc.h       |  6 ++-
 util/grub-mkimagexx.c                  | 28 ++++++++--
 util/grub-module-verifier.c            |  3 ++
 7 files changed, 124 insertions(+), 13 deletions(-)

</pre>
            </blockquote>
          </blockquote>
        </blockquote>
        <pre class="moz-quote-pre" wrap=""> 
</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">
</pre>
    </blockquote>
  </body>
</html>

--------------49AABF844329CA6DD24E762A--


