Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1piEhC-0003lS-Lk
	for mharc-grub-devel@gnu.org; Fri, 31 Mar 2023 09:21:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <i@xen0n.name>) id 1pi9Ex-0000m2-15
 for grub-devel@gnu.org; Fri, 31 Mar 2023 03:32:06 -0400
Received: from mail.xen0n.name ([115.28.160.31] helo=mailbox.box.xen0n.name)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <i@xen0n.name>) id 1pi9Er-0005JU-Ny
 for grub-devel@gnu.org; Fri, 31 Mar 2023 03:32:01 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xen0n.name; s=mail;
 t=1680247903; bh=zskumop3t6JT7gNOZBns6tRywRUImX87hJsgUx04mwM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=YPRnpysFXWAOszXE9GFnnSKub/L0VzC3yo+ZKVN+hwjKqdXIzEJWIKmJG58FVDejB
 YO+jhJ8UFN7VGKEeeZW9xY9oV5GKNQ4XY6XSHeilwzbyR1F+ur6uGaly81Ia0qOA6c
 9FyBExMp9ycgmBfGziGmT0HRID9UJ3epgen2Sy/E=
Received: from [100.100.33.167] (unknown [220.248.53.61])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mailbox.box.xen0n.name (Postfix) with ESMTPSA id 143126015A;
 Fri, 31 Mar 2023 15:31:43 +0800 (CST)
Message-ID: <95a5c9f3-5d32-6ff8-8249-51268b07de48@xen0n.name>
Date: Fri, 31 Mar 2023 15:31:42 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:102.0)
 Gecko/20100101 Thunderbird/102.9.1
Subject: Re: [PATCH v13 0/9] Add LoongArch support
Content-Language: en-US
To: Xiaotian Wu <wuxiaotian@loongson.cn>, grub-devel@gnu.org
Cc: git@xen0n.name, development@efficientek.com, daniel.kiper@oracle.com,
 ardb@kernel.org, chenhuacai@kernel.org, atishp@rivosinc.com
References: <20230331060118.22165-1-wuxiaotian@loongson.cn>
From: WANG Xuerui <i@xen0n.name>
In-Reply-To: <20230331060118.22165-1-wuxiaotian@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=115.28.160.31; envelope-from=i@xen0n.name;
 helo=mailbox.box.xen0n.name
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 31 Mar 2023 09:21:33 -0400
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
X-List-Received-Date: Fri, 31 Mar 2023 07:32:07 -0000

On 2023/3/31 14:01, Xiaotian Wu wrote:
> LoongArch is a new Loongson 3A5000 CPU instruction set, you can read
> documents[1] or visit the development community[2] to get more information.
>
> [1]: https://loongson.github.io/LoongArch-Documentation/README-EN.html
> [2]: https://github.com/loongson
>
> This patch series will add the basic support for Loongarch architecture, it can
> compile on LoongArch and display the GRUB UI.
>
> Please review the patches, thank you.
>
> Xiaotian Wu (9):
>    PE: Add LoongArch definitions
>    Add LoongArch definitions
>    LoongArch: Add setjmp implementation
>    LoongArch: Add early startup code
>    LoongArch: Add awareness for LoongArch relocations
>    LoongArch: Add auxiliary files
>    LoongArch: Add to build system
>    LoongArch: Support new relocation types in v2.00 ABI
>    tests: add support for LoongArch

I've packaged this in Gentoo's loongson-overlay [1] and boot-tested on 
real Loongson 3A5000 hardware (Lemote A2101 board, with latest (beta10) 
new-world firmware [2]). Things work just fine.

[1]: 
https://github.com/xen0n/loongson-overlay/commit/619407b4cf16198fa87c1739dc9348bde19ea8ac
[2]: https://github.com/loongson/Firmware/pull/20

For the whole series:

Tested-by: WANG Xuerui <git@xen0n.name>

Thanks for all your (and your team's) hard work.


