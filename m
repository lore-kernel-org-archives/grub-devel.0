Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o6y5N-0006Dh-8k
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2022 13:36:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55012)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wangrui@loongson.cn>)
 id 1o6wBh-0004Mh-O1
 for grub-devel@gnu.org; Thu, 30 Jun 2022 11:34:37 -0400
Received: from mail.loongson.cn ([114.242.206.163]:42054 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wangrui@loongson.cn>) id 1o6wBf-0000Xn-4a
 for grub-devel@gnu.org; Thu, 30 Jun 2022 11:34:37 -0400
Received: from mail-ej1-f43.google.com (unknown [209.85.218.43])
 by mail.loongson.cn (Coremail) with SMTP id AQAAf9Dxb02Awr1iqqNmAA--.53841S3; 
 Thu, 30 Jun 2022 23:34:26 +0800 (CST)
Received: by mail-ej1-f43.google.com with SMTP id pk21so39802302ejb.2
 for <grub-devel@gnu.org>; Thu, 30 Jun 2022 08:34:26 -0700 (PDT)
X-Gm-Message-State: AJIora/3j7ZlwncsqtsECEtASJuJCwJY+RkvXocaANq4jGTduSTYG4ML
 K/PwpV4fxFe6ll7b3fhxj6xVf36QtSEzhAFypHo97A==
X-Google-Smtp-Source: AGRyM1uI4ZAlPP6tMP/QXGSjnm1mSM2P7XgPdmuM8MLT5fq/NBU5Tvv05Qj8Z8fXBRHnS24sxaL8U9f/cTJq0rpw98s=
X-Received: by 2002:a17:907:62a6:b0:6ef:8118:d3e2 with SMTP id
 nd38-20020a17090762a600b006ef8118d3e2mr9211306ejc.605.1656603263790; Thu, 30
 Jun 2022 08:34:23 -0700 (PDT)
MIME-Version: 1.0
References: <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
 <83EE171B-6B86-4EB7-BB9F-9291F46AA16E@physik.fu-berlin.de>
 <20220630131549.jhbmterfe2ygup7s@tomti.i.net-space.pl>
 <5ad7365b-04c5-b760-b895-8de87ca1623f@physik.fu-berlin.de>
In-Reply-To: <5ad7365b-04c5-b760-b895-8de87ca1623f@physik.fu-berlin.de>
From: Rui Wang <wangrui@loongson.cn>
Date: Thu, 30 Jun 2022 23:34:12 +0800
X-Gmail-Original-Message-ID: <CAHirt9j=y1U8aeOoGE89kFPs7zKP8b=+Nthh3pO_5VkpVCS=jA@mail.gmail.com>
Message-ID: <CAHirt9j=y1U8aeOoGE89kFPs7zKP8b=+Nthh3pO_5VkpVCS=jA@mail.gmail.com>
Subject: Re: GRUB 2.12 release, etc.
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 WANG Xuerui <git@xen0n.name>, Wu Xiaotian <wuxiaotian@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
X-CM-TRANSID: AQAAf9Dxb02Awr1iqqNmAA--.53841S3
X-Coremail-Antispam: 1UD129KBjvJXoW7Jr4kZF1kGrW5Kw15Ar4xWFg_yoW8Jr47pF
 nrJF1akF4DtFWjyFn2vwnIqr40ywn8K3s3X343Kry5W34vga4FvryfAF4aka47Aw4fAF1S
 va1jya47AanxAaDanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUv2b7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
 A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa
 020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
 4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY
 02Avz4vEIxC_XrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxV
 Aqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r12
 6r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6x
 kF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWrZr1j6s0DMIIF0xvEx4A2jsIE
 14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa
 7IUnO_-PUUUUU==
X-CM-SenderInfo: pzdqw2txl6z05rqj20fqof0/
Received-SPF: pass client-ip=114.242.206.163; envelope-from=wangrui@loongson.cn;
 helo=loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 30 Jun 2022 13:36:12 -0400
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
X-List-Received-Date: Thu, 30 Jun 2022 15:34:37 -0000

Hi,

On Thu, Jun 30, 2022 at 10:15 PM John Paul Adrian Glaubitz
<glaubitz@physik.fu-berlin.de> wrote:
>
> Hi!
>
> On 6/30/22 15:15, Daniel Kiper wrote:
> > On Tue, Jun 14, 2022 at 07:01:23PM +0200, John Paul Adrian Glaubitz wrote:
> >> Hello!
> >>
> >>      On Jun 14, 2022, at 11:52 AM, Xiaotian Wu <wuxiaotian@loongson.cn>
> >>      wrote:
> >>
> >>      I would like to ask, can GRUB-2.12 add a new LoongArch architecture
> >>      support?
> >>
> >> It would also be great if the patches that add support for 64-bit MIPS EFI
> >> could be added as well.
> >
> > Did anybody post them on the grub-devel? I do not think so. Any volunteers?
>
> According to the people I talked to at Loongson, these patches were written by
> Rui Wang <wangrui@loongson.cn> (CC'ed).
>
> Rui, do you think you can post them on the grub-devel mailing list?

I would like to do that, but now I've lost everything for testing. Is
there anyone willing to rebase these patches and resend? Thank you~

Best Regards
Rui

>
> >> See: https://github.com/AOSC-Dev/grub-loongson3
> >>
> >> I have hardware available for testing these.
> >
> > Good to now!
>
> Adrian
>
> --
>  .''`.  John Paul Adrian Glaubitz
> : :' :  Debian Developer
> `. `'   Physicist
>   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


