Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o7Dqv-0001eB-DW
	for mharc-grub-devel@gnu.org; Fri, 01 Jul 2022 06:26:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41224)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1o7Dqr-0001cX-Dh
 for grub-devel@gnu.org; Fri, 01 Jul 2022 06:26:19 -0400
Received: from mail.loongson.cn ([114.242.206.163]:57000 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1o7Dqm-0000sD-R8
 for grub-devel@gnu.org; Fri, 01 Jul 2022 06:26:16 -0400
Received: from [10.40.24.75] (unknown [192.168.200.1])
 by mail.loongson.cn (Coremail) with SMTP id AQAAf9AxSeG9y75icPUAAA--.3312S3;
 Fri, 01 Jul 2022 18:26:06 +0800 (CST)
Subject: Re: GRUB 2.12 release, etc.
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>
Cc: WANG Xuerui <git@xen0n.name>
References: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
 <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
 <20220614113047.2a024bce@crass-HP-ZBook-15-G2>
 <20220630131213.tsubekvxwcgu2zzh@tomti.i.net-space.pl>
From: Xiaotian Wu <wuxiaotian@loongson.cn>
Message-ID: <148e7945-0d01-3314-4aa3-d3c6e3a824ff@loongson.cn>
Date: Fri, 1 Jul 2022 18:26:05 +0800
User-Agent: Mozilla/5.0 (X11; Linux mips64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20220630131213.tsubekvxwcgu2zzh@tomti.i.net-space.pl>
Content-Type: multipart/alternative;
 boundary="------------994245831C197AFDD8A90659"
Content-Language: en-US
X-CM-TRANSID: AQAAf9AxSeG9y75icPUAAA--.3312S3
X-Coremail-Antispam: 1UD129KBjvJXoWxury7WFykCr48tr4DAw43Jrb_yoW5Cr13pF
 W3uF15Kr4DJrs7Jw1v934YgF4Fvr1fCryUJ3WrK34UurWDXFyUJryFyF4Y9a4UC34fGrWS
 qr10g34UJa1kZFJanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAOCF3QvPwN3wADsb
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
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
X-List-Received-Date: Fri, 01 Jul 2022 10:26:19 -0000

This is a multi-part message in MIME format.
--------------994245831C197AFDD8A90659
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2022/6/30 下午9:12, Daniel Kiper 写道:
> On Tue, Jun 14, 2022 at 11:30:47AM -0500, Glenn Washburn wrote:
>> On Tue, 14 Jun 2022 17:48:39 +0800
>> Xiaotian Wu <wuxiaotian@loongson.cn> wrote:
>>
>>> Hi Daniel.
>>>
>>> Thank you for your release plan.
>>>
>>> I would like to ask, can GRUB-2.12 add a new LoongArch architecture support?
>>>
>>> LoongArch is a RISC instruction set from China. Currently, Linux-5.19
>>> adds LoongArch CPU support and will support complete EFIStub in version
>>> 5.20.
>>>
>>> On GRUB, including 2 patch sets:
>>>
>>> 1. Add the basic support of LoongArch so that GRUB can run on the
>>> LoongArch machine. See
>>> https://github.com/loongarch64/grub/tree/dev/patchwork/base
>>>
>>> 2. Add the loader for kernel, but it depends on a series of patch of
>>> Loadfile2. See https://github.com/loongarch64/grub/tree/dev/patchwork/efi
>>>
>>> These patchs are already available, and tested on CLFS and Archlinux for
>>> LoongArch.
>>>
>>> If we plan to support LoongArch in GRUB-2.12, I will update these patchs
>>> and release the 4th version of the patch for review.
>> I think it would be great to have LoongArch in GRUB. It should be a hard
>> requirement that support for the architecture be added for the make
>> check tests. This will require that QEMU have support for LoongArch. It
>> looks like the current release of QEMU does not have support for
>> LoongArch, but there is a patch series[1] which adds it. I presume that
> What is the status of this patch series right now? If it is in or close
> by I would ask for at least minimal tests for the LoongArch support in
> the GRUB.

These patchs can be worked, and I just sent the V4 version of the patch 
to the email list.

About the QEMU, we have maintained a branch[1] to generate 
qemu-system-loongarch64, but there are still some jobs that are not 
completed. The expected result is to add it to QEMU-7.1.

I have added related tests in the patch of the second part[2], but 
because the QEMU work is not completed, it cannot pass the all testcase, 
although it works well on the physical machine.

[1] https://github.com/loongson/qemu/tree/tcg-full-system

[2] 
https://github.com/loongarch64/grub/commit/fe92204a681d9d550b724bd9fdc31971eebc77e0


>> will get accepted at some point. I'd suggest the tests be made assuming
>> that (or some other patch LoongArch patch series) will get accepted.
>> The INSTALL file can be updated to indicate that QEMU > 7 is required,
>> or something like that. Also, if there's any special build requirements
>> those should also be noted in the INSTALL file and docs/grub*.texi
>> should be updated for the new arch. For example, what's the minimum GCC
>> version needed to compile?
> Yeah, that would be nice if INSTALL file is updated too.
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
-- 
*武校田*
*通用事业部*
<http://www.loongson.cn>
北京市海淀区中关村环保科技示范园龙芯产业园2号楼 100095
电话: +86 (10) 62546668-1724
传真: +86 (10) 62600826
手机: +86 13120280005

--------------994245831C197AFDD8A90659
Content-Type: multipart/related;
 boundary="------------686020C8CF244E9E923CE81A"


--------------686020C8CF244E9E923CE81A
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: 8bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">在 2022/6/30 下午9:12, Daniel Kiper 写道:<br>
    </div>
    <blockquote type="cite"
      cite="mid:20220630131213.tsubekvxwcgu2zzh@tomti.i.net-space.pl">
      <pre class="moz-quote-pre" wrap="">On Tue, Jun 14, 2022 at 11:30:47AM -0500, Glenn Washburn wrote:
</pre>
      <blockquote type="cite">
        <pre class="moz-quote-pre" wrap="">On Tue, 14 Jun 2022 17:48:39 +0800
Xiaotian Wu <a class="moz-txt-link-rfc2396E" href="mailto:wuxiaotian@loongson.cn">&lt;wuxiaotian@loongson.cn&gt;</a> wrote:

</pre>
        <blockquote type="cite">
          <pre class="moz-quote-pre" wrap="">Hi Daniel.

Thank you for your release plan.

I would like to ask, can GRUB-2.12 add a new LoongArch architecture support?

LoongArch is a RISC instruction set from China. Currently, Linux-5.19
adds LoongArch CPU support and will support complete EFIStub in version
5.20.

On GRUB, including 2 patch sets:

1. Add the basic support of LoongArch so that GRUB can run on the
LoongArch machine. See
<a class="moz-txt-link-freetext" href="https://github.com/loongarch64/grub/tree/dev/patchwork/base">https://github.com/loongarch64/grub/tree/dev/patchwork/base</a>

2. Add the loader for kernel, but it depends on a series of patch of
Loadfile2. See <a class="moz-txt-link-freetext" href="https://github.com/loongarch64/grub/tree/dev/patchwork/efi">https://github.com/loongarch64/grub/tree/dev/patchwork/efi</a>

These patchs are already available, and tested on CLFS and Archlinux for
LoongArch.

If we plan to support LoongArch in GRUB-2.12, I will update these patchs
and release the 4th version of the patch for review.
</pre>
        </blockquote>
        <pre class="moz-quote-pre" wrap="">
I think it would be great to have LoongArch in GRUB. It should be a hard
requirement that support for the architecture be added for the make
check tests. This will require that QEMU have support for LoongArch. It
looks like the current release of QEMU does not have support for
LoongArch, but there is a patch series[1] which adds it. I presume that
</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">
What is the status of this patch series right now? If it is in or close
by I would ask for at least minimal tests for the LoongArch support in
the GRUB.
</pre>
    </blockquote>
    <p>These patchs can be worked, and I just sent the V4 version of the
      patch to the email list. <br>
    </p>
    <p>About the QEMU, we have maintained a branch[1] to generate
      qemu-system-loongarch64, but there are still some jobs that are
      not completed. The expected result is to add it to QEMU-7.1.<br>
    </p>
    <p>I have added related tests in the patch of the second part[2],
      but because the QEMU work is not completed, it cannot pass the all
      testcase, although it works well on the physical machine.</p>
    [1] <a class="moz-txt-link-freetext" href="https://github.com/loongson/qemu/tree/tcg-full-system">https://github.com/loongson/qemu/tree/tcg-full-system</a><br>
    <p>[2]
<a class="moz-txt-link-freetext" href="https://github.com/loongarch64/grub/commit/fe92204a681d9d550b724bd9fdc31971eebc77e0">https://github.com/loongarch64/grub/commit/fe92204a681d9d550b724bd9fdc31971eebc77e0</a></p>
    <br>
    <blockquote type="cite"
      cite="mid:20220630131213.tsubekvxwcgu2zzh@tomti.i.net-space.pl">
      <pre class="moz-quote-pre" wrap="">
</pre>
      <blockquote type="cite">
        <pre class="moz-quote-pre" wrap="">will get accepted at some point. I'd suggest the tests be made assuming
that (or some other patch LoongArch patch series) will get accepted.
The INSTALL file can be updated to indicate that QEMU &gt; 7 is required,
or something like that. Also, if there's any special build requirements
those should also be noted in the INSTALL file and docs/grub*.texi
should be updated for the new arch. For example, what's the minimum GCC
version needed to compile?
</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">
Yeah, that would be nice if INSTALL file is updated too.

Daniel

_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
    </blockquote>
    <div class="moz-signature">-- <br>
      <b>武校田</b><br>
      <b>通用事业部</b><br>
      <a href="http://www.loongson.cn"><img
          src="cid:part1.B9D1FBB8.781CAF63@loongson.cn"></a><br>
      北京市海淀区中关村环保科技示范园龙芯产业园2号楼 100095<br>
      电话: +86 (10) 62546668-1724<br>
      传真: +86 (10) 62600826<br>
      手机: +86 13120280005<br>
    </div>
  </body>
</html>

--------------686020C8CF244E9E923CE81A
Content-Type: image/png;
 name="ppfkdikghdadkbeh.png"
Content-Transfer-Encoding: base64
Content-ID: <part1.B9D1FBB8.781CAF63@loongson.cn>
Content-Disposition: inline;
 filename="ppfkdikghdadkbeh.png"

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
--------------686020C8CF244E9E923CE81A--

--------------994245831C197AFDD8A90659--


