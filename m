Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oNcJo-0003rq-MR
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2022 11:47:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35544)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunhaiyong@loongson.cn>)
 id 1oNasV-0005Tt-01
 for grub-devel@gnu.org; Mon, 15 Aug 2022 10:15:39 -0400
Received: from mail.loongson.cn ([114.242.206.163]:43918 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <sunhaiyong@loongson.cn>) id 1oNasM-0002l7-QM
 for grub-devel@gnu.org; Mon, 15 Aug 2022 10:15:38 -0400
Received: from [192.168.1.102] (unknown [180.110.104.153])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8CxYOL6VPpilrIBAA--.9455S3; 
 Mon, 15 Aug 2022 22:15:22 +0800 (CST)
Message-ID: <df6ee1b7-341c-7511-3cba-e265ddee75e8@loongson.cn>
Date: Mon, 15 Aug 2022 22:14:00 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.1.2
Subject: Re: [PATCH v9 03/10] LoongArch: Add setjmp implementation
To: grub-devel@gnu.org, Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: git@xen0n.name, development@efficientek.com, daniel.kiper@oracle.com,
 Zhou Yang <zhouyang@loongson.cn>
References: <20220811122824.615-1-wuxiaotian@loongson.cn>
 <20220811122824.615-4-wuxiaotian@loongson.cn>
From: =?UTF-8?B?5a2Z5rW35YuH?= <sunhaiyong@loongson.cn>
In-Reply-To: <20220811122824.615-4-wuxiaotian@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8CxYOL6VPpilrIBAA--.9455S3
X-Coremail-Antispam: 1UD129KBjvJXoWxGr4xAw45Xry7GF4UKry5XFb_yoWrZw1fpF
 W3uFWfKF4kJ347ArWfJF17Xrn8CFyfuFy2qa9xK3WUCr17Jr18Jrn0qF13KayrXw4a9FWY
 vFn2kF43u3WDXaUanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUvFb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I
 8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
 64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJVW8Jw
 Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzVAYIcxG8wCY
 02Avz4vE14v_Xryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxV
 Aqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r12
 6r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6x
 kF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AK
 xVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvj
 xUqRBTDUUUU
X-CM-SenderInfo: xvxqxtxl1r0wo6or00hjvr0hdfq/
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=sunhaiyong@loongson.cn; helo=loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 15 Aug 2022 11:47:53 -0400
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
X-List-Received-Date: Mon, 15 Aug 2022 14:15:39 -0000

Hi

      I've tested this patch set on a physical machine, the OS 
environment is a CLFS system I made based on LoongArch and they work 
well. It would be great if this patch set could be merged into the 
master branch. That way, I can happily boot my system directly with the 
official code.


在 2022/8/11 20:28, Xiaotian Wu 写道:
> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> Signed-off-by: Zhou Yang <zhouyang@loongson.cn>
> Signed-off-by: Sun Haiyong <sunhaiyong@loongson.cn>
> ---
>   grub-core/lib/loongarch64/setjmp.S | 69 ++++++++++++++++++++++++++++++
>   grub-core/lib/setjmp.S             |  2 +
>   include/grub/loongarch64/setjmp.h  | 27 ++++++++++++
>   3 files changed, 98 insertions(+)
>   create mode 100644 grub-core/lib/loongarch64/setjmp.S
>   create mode 100644 include/grub/loongarch64/setjmp.h
>
> diff --git a/grub-core/lib/loongarch64/setjmp.S b/grub-core/lib/loongarch64/setjmp.S
> new file mode 100644
> index 000000000..41d58f569
> --- /dev/null
> +++ b/grub-core/lib/loongarch64/setjmp.S
> @@ -0,0 +1,69 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2022 Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/dl.h>
> +
> +	.file	"setjmp.S"
> +
> +GRUB_MOD_LICENSE "GPLv3+"
> +
> +	.text
> +
> +/*
> + * int grub_setjmp (jmp_buf env)
> + */
> +FUNCTION(grub_setjmp)
> +	st.d $s0, $a0, 0x0
> +	st.d $s1, $a0, 0x8
> +	st.d $s2, $a0, 0x10
> +	st.d $s3, $a0, 0x18
> +	st.d $s4, $a0, 0x20
> +	st.d $s5, $a0, 0x28
> +	st.d $s6, $a0, 0x30
> +	st.d $s7, $a0, 0x38
> +	st.d $s8, $a0, 0x40
> +	st.d $fp, $a0, 0x48
> +	st.d $sp, $a0, 0x50
> +	st.d $ra, $a0, 0x58
> +
> +	move $a0, $zero
> +	jr   $ra
> +
> +/*
> + * void grub_longjmp (jmp_buf env, int val)
> + */
> +FUNCTION(grub_longjmp)
> +	ld.d $s0, $a0, 0x0
> +	ld.d $s1, $a0, 0x8
> +	ld.d $s2, $a0, 0x10
> +	ld.d $s3, $a0, 0x18
> +	ld.d $s4, $a0, 0x20
> +	ld.d $s5, $a0, 0x28
> +	ld.d $s6, $a0, 0x30
> +	ld.d $s7, $a0, 0x38
> +	ld.d $s8, $a0, 0x40
> +	ld.d $fp, $a0, 0x48
> +	ld.d $sp, $a0, 0x50
> +	ld.d $ra, $a0, 0x58
> +
> +	/* Return 1 if passed 0, otherwise returns the value in place. */
> +	li.w $a0, 1
> +	beqz $a1, 1f
> +	move $a0, $a1
> +1:
> +	jr   $ra
> diff --git a/grub-core/lib/setjmp.S b/grub-core/lib/setjmp.S
> index 9c8721088..cba1d546d 100644
> --- a/grub-core/lib/setjmp.S
> +++ b/grub-core/lib/setjmp.S
> @@ -19,6 +19,8 @@
>   #include "./arm/setjmp.S"
>   #elif defined(__aarch64__)
>   #include "./arm64/setjmp.S"
> +#elif defined(__loongarch64)
> +#include "./loongarch64/setjmp.S"
>   #elif defined(__riscv)
>   #include "./riscv/setjmp.S"
>   #else
> diff --git a/include/grub/loongarch64/setjmp.h b/include/grub/loongarch64/setjmp.h
> new file mode 100644
> index 000000000..cb3e17763
> --- /dev/null
> +++ b/include/grub/loongarch64/setjmp.h
> @@ -0,0 +1,27 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2022 Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#ifndef GRUB_SETJMP_CPU_HEADER
> +#define GRUB_SETJMP_CPU_HEADER	1
> +
> +typedef grub_uint64_t grub_jmp_buf[12];
> +
> +int grub_setjmp (grub_jmp_buf env) RETURNS_TWICE;
> +void grub_longjmp (grub_jmp_buf env, int val) __attribute__ ((noreturn));
> +
> +#endif /* ! GRUB_SETJMP_CPU_HEADER */


