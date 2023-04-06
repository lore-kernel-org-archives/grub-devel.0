Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pkLmS-0007SR-Cf
	for mharc-grub-devel@gnu.org; Thu, 06 Apr 2023 05:19:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@xen0n.name>) id 1pkLmO-0007SH-Gf
 for grub-devel@gnu.org; Thu, 06 Apr 2023 05:19:40 -0400
Received: from mail.xen0n.name ([115.28.160.31] helo=mailbox.box.xen0n.name)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@xen0n.name>) id 1pkLmL-0006lx-Qq
 for grub-devel@gnu.org; Thu, 06 Apr 2023 05:19:40 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xen0n.name; s=mail;
 t=1680772764; bh=7MPfWa7uqV9qXYn+xxHOSPwjZN1jWRRnOqJ5rzXT5ok=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=i612IuPzpvuYvY1jjWOHJTxXerTP6KjmylvRf6u/Cw+cwESL4CCtX0UhNm1AOKxR3
 b0u4XvZGS3AdFNMJwzCDKNPEjL87mRpK4OpQI67Ss3W/1//18GkxFnlmrNYm7sbMIJ
 nRYP8DBiScSp6UxdRNni51M588TCLIyfp/T1DtrA=
Received: from [100.100.33.167] (unknown [220.248.53.61])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mailbox.box.xen0n.name (Postfix) with ESMTPSA id 7FC2E60106;
 Thu,  6 Apr 2023 17:19:24 +0800 (CST)
Message-ID: <8fb17968-961d-9ae6-798c-8ef35e8f949e@xen0n.name>
Date: Thu, 6 Apr 2023 17:19:24 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:102.0)
 Gecko/20100101 Thunderbird/102.9.1
Subject: Re: [PATCH v13 7/9] LoongArch: Add to build system
Content-Language: en-US
To: Xiaotian Wu <wuxiaotian@loongson.cn>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: git@xen0n.name, development@efficientek.com, daniel.kiper@oracle.com,
 ardb@kernel.org, chenhuacai@kernel.org, atishp@rivosinc.com,
 Zhou Yang <zhouyang@loongson.cn>
References: <20230331061737.22659-1-wuxiaotian@loongson.cn>
 <20230405170328.joamlwsjp6tirbya@tomti.i.net-space.pl>
 <9990cb68fdb76e12f2e508f0b5e8c8153f3eebd7.camel@loongson.cn>
From: WANG Xuerui <git@xen0n.name>
In-Reply-To: <9990cb68fdb76e12f2e508f0b5e8c8153f3eebd7.camel@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=115.28.160.31; envelope-from=git@xen0n.name;
 helo=mailbox.box.xen0n.name
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-1.355,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 06 Apr 2023 09:19:41 -0000

Hi,

On 2023/4/6 16:36, Xiaotian Wu wrote:
> I used "git send-email" to send patches #0 to #9, but after #6 patch
> was sent, the mail server told me: "too many commands", so I sent it
> again, the error remained.
>
> In the end, I sent #7 #8 #9 patches with "git send-email", so they are
> outside the thread.
>
> So, what should I do now? Try resending or just reply to the current
> email?
As you're expected to add some commit messages before Daniel can start 
to review anyway, I think you may as well do that and send v14 as a new 
series afterwards. No need to resend v13 again.

