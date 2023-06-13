Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8xOi-0007k1-Rs
	for mharc-grub-devel@gnu.org; Tue, 13 Jun 2023 02:20:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mengqinggang@loongson.cn>)
 id 1q8uel-0004ze-Uo
 for grub-devel@gnu.org; Mon, 12 Jun 2023 23:25:19 -0400
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mengqinggang@loongson.cn>) id 1q8ueh-0005IO-Ab
 for grub-devel@gnu.org; Mon, 12 Jun 2023 23:25:19 -0400
Received: from loongson.cn (unknown [10.20.4.171])
 by gateway (Coremail) with SMTP id _____8Cx+emP4Ydk+mUEAA--.9424S3;
 Tue, 13 Jun 2023 11:25:03 +0800 (CST)
Received: from [10.20.4.171] (unknown [10.20.4.171])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8CxReSM4Ydke0gYAA--.4366S3; 
 Tue, 13 Jun 2023 11:25:00 +0800 (CST)
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
To: Xiaotian Wu <wuxiaotian@loongson.cn>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Xi Ruoyao <xry111@xry111.site>, git@xen0n.name, chenhuacai@kernel.org
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
 <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
 <6650c6225566779ddba3478dc9ebcd21876544e8.camel@loongson.cn>
From: mengqinggang <mengqinggang@loongson.cn>
Message-ID: <859388cf-d741-efbd-2cfe-2b856f075e7d@loongson.cn>
Date: Tue, 13 Jun 2023 11:25:00 +0800
User-Agent: Mozilla/5.0 (X11; Linux mips64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <6650c6225566779ddba3478dc9ebcd21876544e8.camel@loongson.cn>
Content-Type: multipart/alternative;
 boundary="------------7DACFC01273AB3D109E28FC2"
Content-Language: en-US
X-CM-TRANSID: AQAAf8CxReSM4Ydke0gYAA--.4366S3
X-CM-SenderInfo: 5phqw15lqjwttqj6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7Wry7Ar1UXrW7Xw17Gw47WrX_yoW5JF1rpa
 y8Cr4rJFWxJ34xArnrJw18W345Xr4Iqa47JF1aqF18CrsrJryjgF4SvFyYgFnrAw4Sgr1Y
 qF18K3WUuFn8AFcCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnRJUUU9Fb4IE77IF4wAF
 F20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r
 1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAF
 wI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67
 AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq
 07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1lYx0E2Ix0cI8IcVAFwI0_JrI_Jr
 ylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCj
 r7xvwVCIw2I0I7xG6c02F41lc7I2V7IY0VAS07AlzVAYIcxG8wCF04k20xvY0x0EwIxGrw
 CFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v2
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
X-Mailman-Approved-At: Tue, 13 Jun 2023 02:20:55 -0400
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
X-List-Received-Date: Tue, 13 Jun 2023 03:25:20 -0000

This is a multi-part message in MIME format.
--------------7DACFC01273AB3D109E28FC2
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit

Is this  patch used to check if ld supports --no-relax option?

It need to pass -mno-relax option to as or gcc to disable binutils
generate relaxation relocations.


在 2023/6/13 上午10:37, Xiaotian Wu 写道:
> New patch is ready:
> https://github.com/loongarch64/grub/commits/dev-master
>
> I need your help to confirm that binutils-2.40 and binutils-dev code
> have the same behavior when using compile options, thanks.
>
> 在 2023-06-12星期一的 06:35 +0800，Xi Ruoyao via Grub-devel写道：
>> On Wed, 2023-06-07 at 15:34 +0800, Xiaotian Wu wrote:
>>> Because the binutils of the loongarch architecture adds relaxation
>>> support [1], the next version of binutils will not be able to build
>>> grub.
>>>
>>> So we added the R_LARCH_B16, R_LARCH_B21 and R_LARCH_RELAX
>>> relocations
>>> to enhance grub compatibility.
>> Wouldn't it be easier to just pass -mno-relax to the toolchain when
>> we
>> build GRUB?  I don't think it makes too much sense to perform
>> relaxation
>> on a boot loader.  The boot loader is generally the coldest code
>> paths
>> in a system, so relaxing it won't give any real benefit (well, if you
>> reboot a system 100 times you may finally save one second), but
>> increases the maintenance burden.
>>
>> Consider a new relaxation pattern is added after we release GRUB
>> 2.12.
>> Then if we simply pass -mno-relax, GRUB 2.12 will continue to work.
>> But
>> if we try to "support" relaxation this way, every distro will have to
>> patch GRUB 2.12 when the toolchain is updated.
>>
>>> [1]:
>>> https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=56576f4a722b7398d35802ecf7d4185c27d6d69b
>>>
>>> v1->v2:
>>> - split patch
>>> - drop cast code
>>>
>>> Xiaotian Wu (5):
>>>    Use the correct format specifier for formatted output
>>>    loongarch: Optimize code using pc variable
>>>    loongarch: Rename function names
>>>    loongarch: Add ELF relocation types documentation and comments
>>>    loongarch: Add relaxation support
>>>
>>>   grub-core/kern/arm64/dl_helper.c       |  4 +-
>>>   grub-core/kern/loongarch64/dl.c        | 21 +++++++-
>>>   grub-core/kern/loongarch64/dl_helper.c | 72
>>> ++++++++++++++++++++++++-
>>> -
>>>   include/grub/elf.h                     |  3 ++
>>>   include/grub/loongarch64/reloc.h       |  6 ++-
>>>   util/grub-mkimagexx.c                  | 28 ++++++++--
>>>   util/grub-module-verifier.c            |  3 ++
>>>   7 files changed, 124 insertions(+), 13 deletions(-)
>>>

--------------7DACFC01273AB3D109E28FC2
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: 8bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p>Is this  patch used to check if ld supports --no-relax option?</p>
    <pre>It need to pass -mno-relax option to as or gcc to disable binutils
generate relaxation relocations.</pre>
    <p><br>
    </p>
    <div class="moz-cite-prefix">在 2023/6/13 上午10:37, Xiaotian Wu 写道:<br>
    </div>
    <blockquote type="cite"
      cite="mid:6650c6225566779ddba3478dc9ebcd21876544e8.camel@loongson.cn">
      <pre class="moz-quote-pre" wrap="">New patch is ready:
<a class="moz-txt-link-freetext" href="https://github.com/loongarch64/grub/commits/dev-master">https://github.com/loongarch64/grub/commits/dev-master</a>

I need your help to confirm that binutils-2.40 and binutils-dev code
have the same behavior when using compile options, thanks.

在 2023-06-12星期一的 06:35 +0800，Xi Ruoyao via Grub-devel写道：
</pre>
      <blockquote type="cite">
        <pre class="moz-quote-pre" wrap="">On Wed, 2023-06-07 at 15:34 +0800, Xiaotian Wu wrote:
</pre>
        <blockquote type="cite">
          <pre class="moz-quote-pre" wrap="">Because the binutils of the loongarch architecture adds relaxation
support [1], the next version of binutils will not be able to build
grub.

So we added the R_LARCH_B16, R_LARCH_B21 and R_LARCH_RELAX
relocations
to enhance grub compatibility.
</pre>
        </blockquote>
        <pre class="moz-quote-pre" wrap="">
Wouldn't it be easier to just pass -mno-relax to the toolchain when
we
build GRUB?  I don't think it makes too much sense to perform
relaxation
on a boot loader.  The boot loader is generally the coldest code
paths
in a system, so relaxing it won't give any real benefit (well, if you
reboot a system 100 times you may finally save one second), but
increases the maintenance burden.

Consider a new relaxation pattern is added after we release GRUB
2.12. 
Then if we simply pass -mno-relax, GRUB 2.12 will continue to work. 
But
if we try to "support" relaxation this way, every distro will have to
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
  loongarch: Add ELF relocation types documentation and comments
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
        <pre class="moz-quote-pre" wrap="">
</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">
</pre>
    </blockquote>
  </body>
</html>

--------------7DACFC01273AB3D109E28FC2--


