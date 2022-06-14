Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o13AO-0007Vu-Kj
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 05:48:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50672)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1o13AM-0007Sx-4M
 for grub-devel@gnu.org; Tue, 14 Jun 2022 05:48:54 -0400
Received: from mail.loongson.cn ([114.242.206.163]:46006 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1o13AF-0001dT-MC
 for grub-devel@gnu.org; Tue, 14 Jun 2022 05:48:53 -0400
Received: from [10.40.24.75] (unknown [192.168.200.1])
 by mail.loongson.cn (Coremail) with SMTP id AQAAf9Cxr+Z4WahiA+5AAA--.2742S3;
 Tue, 14 Jun 2022 17:48:40 +0800 (CST)
Subject: Re: GRUB 2.12 release, etc.
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
References: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
From: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: WANG Xuerui <git@xen0n.name>
Message-ID: <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
Date: Tue, 14 Jun 2022 17:48:39 +0800
User-Agent: Mozilla/5.0 (X11; Linux mips64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
Content-Language: en-US
X-CM-TRANSID: AQAAf9Cxr+Z4WahiA+5AAA--.2742S3
X-Coremail-Antispam: 1UD129KBjvJXoWxJryxAw1UJry8Jr18tw13urg_yoW8XFy5pa
 1fuF4agrZrJr4DX3Wqkay7WF4FvryxGrW7Jw1rKry7ArWDXF1UJryrJ3WY9FW7Aw1fWr12
 qw1UW345WayDZFJanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQARCF3QvPli8gAAsA
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 14 Jun 2022 09:48:54 -0000

Hi Daniel.

Thank you for your release plan.

I would like to ask, can GRUB-2.12 add a new LoongArch architecture support?

LoongArch is a RISC instruction set from China. Currently, Linux-5.19 
adds LoongArch CPU support and will support complete EFIStub in version 
5.20.

On GRUB, including 2 patch sets:

1. Add the basic support of LoongArch so that GRUB can run on the 
LoongArch machine. See 
https://github.com/loongarch64/grub/tree/dev/patchwork/base

2. Add the loader for kernel, but it depends on a series of patch of 
Loadfile2. See https://github.com/loongarch64/grub/tree/dev/patchwork/efi

These patchs are already available, and tested on CLFS and Archlinux for 
LoongArch.

If we plan to support LoongArch in GRUB-2.12, I will update these patchs 
and release the 4th version of the patch for review.

Thanks

在 2022/6/11 上午1:20, Daniel Kiper 写道:
> Hi,
>
> I am going to release GRUB 2.12 around October 2022. I will publish
> exact dates closer to the release and at least month before freeze date.
> If you think some features and fixes should land in the GRUB 2.12 please
> replay to this email.
>
> I am not going to release any of earlier released versions with recent
> security fixes on top of them. Though if somebody wants to step up and
> prepare them I am happy to create relevant branch in the GRUB git repository.
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


