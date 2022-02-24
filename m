Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nN9zm-0003rl-Ml
	for mharc-grub-devel@gnu.org; Thu, 24 Feb 2022 04:01:07 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48080)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1nN9zk-0003qI-3H
 for grub-devel@gnu.org; Thu, 24 Feb 2022 04:01:04 -0500
Received: from mail.loongson.cn ([114.242.206.163]:45576 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1nN9zZ-0002GH-Ag
 for grub-devel@gnu.org; Thu, 24 Feb 2022 04:01:03 -0500
Received: from [10.40.24.75] (unknown [192.168.200.1])
 by mail.loongson.cn (Coremail) with SMTP id AQAAf9Dx2Mg_SRdiA1kGAA--.7251S3;
 Thu, 24 Feb 2022 17:00:48 +0800 (CST)
Subject: Re: [PATCH v2 8/8] LoongArch: Add to build system
To: WANG Xuerui <git@xen0n.name>, grub-devel@gnu.org
Cc: Zhou Yang <zhouyang@loongson.cn>
References: <20220223134641.1815-1-wuxiaotian@loongson.cn>
 <20220223134641.1815-9-wuxiaotian@loongson.cn>
 <7bd1c9e0-38f6-fce3-c0d6-eda609f47c14@xen0n.name>
From: =?UTF-8?B?5q2m5qCh55Sw?= <wuxiaotian@loongson.cn>
Message-ID: <057b7b61-4b48-006c-33af-0d6b16b1200c@loongson.cn>
Date: Thu, 24 Feb 2022 17:00:47 +0800
User-Agent: Mozilla/5.0 (X11; Linux mips64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <7bd1c9e0-38f6-fce3-c0d6-eda609f47c14@xen0n.name>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
Content-Language: en-US
X-CM-TRANSID: AQAAf9Dx2Mg_SRdiA1kGAA--.7251S3
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUUUUUU
 =
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAHCF3QvO5kiwABs-
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 24 Feb 2022 09:01:04 -0000


>>
> For grub-mkrescue.c, there is a snippet located above (at around line 
> 544) similar to the hunk here; does that need changing too?
  Yes, I forgot to change the line, thank you.


