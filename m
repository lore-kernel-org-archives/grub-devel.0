Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8bRZ-0002os-Rs
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2023 02:54:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@xen0n.name>) id 1q8bRX-0002od-0z
 for grub-devel@gnu.org; Mon, 12 Jun 2023 02:54:23 -0400
Received: from mail.xen0n.name ([115.28.160.31] helo=mailbox.box.xen0n.name)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@xen0n.name>) id 1q8bRT-0006XI-Nh
 for grub-devel@gnu.org; Mon, 12 Jun 2023 02:54:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xen0n.name; s=mail;
 t=1686552849; bh=1pR8CkYZA9tCthdmpahhU/XkqlYdvPuZLy5EN29CJY0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=cv198bHmfZfPOgPtiJ8FB9wLaGvFhEY5tNg43SVkVVQVnIzW+nSrgf+aFR+itrhF5
 ydZaDSYFbDu6njR+XKlPDipbRSCNyvy5qv7+FixSVuo/u+qJ8JWPMrf8965sPA0JW+
 1JFGGC0jLU50UJUo+2awbq6GaIWk5jgNpXAlG2p0=
Received: from [192.168.9.172] (unknown [101.228.138.124])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mailbox.box.xen0n.name (Postfix) with ESMTPSA id A699260112;
 Mon, 12 Jun 2023 14:54:09 +0800 (CST)
Message-ID: <757c7640-e39d-112e-526b-0630458587b2@xen0n.name>
Date: Mon, 12 Jun 2023 14:54:08 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.11.2
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
Content-Language: en-US
To: Xiaotian Wu <wuxiaotian@loongson.cn>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Xi Ruoyao <xry111@xry111.site>, git@xen0n.name, chenhuacai@kernel.org
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
 <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
 <9a692f9e93330fa23be636dc2f4bb625367ba91b.camel@loongson.cn>
From: WANG Xuerui <git@xen0n.name>
In-Reply-To: <9a692f9e93330fa23be636dc2f4bb625367ba91b.camel@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=115.28.160.31; envelope-from=git@xen0n.name;
 helo=mailbox.box.xen0n.name
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.093,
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
X-List-Received-Date: Mon, 12 Jun 2023 06:54:23 -0000


On 6/12/23 11:09, Xiaotian Wu wrote:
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
> Yes, it's easy to pass -mno-relax, but binutils-2.40 doesn't support
> this option.
Then maybe probe it in grub's configure and add it to CFLAGS when it's 
supported? IIUC every toolchain with support for relaxation should 
provide this toggle, and we already probe several LoongArch-specific 
flags right now so the infra is already there.
>
>> Consider a new relaxation pattern is added after we release GRUB
>> 2.12.
>> Then if we simply pass -mno-relax, GRUB 2.12 will continue to work.
>> But
>> if we try to "support" relaxation this way, every distro will have to
>> patch GRUB 2.12 when the toolchain is updated.
>>
> GRUB 2.12 has not been released yet. If this patch can be merged before
> the release of grub 2.12, every distribution does not need to be
> patched. Moreover, both binutils-2.40 and future binutils 2.41+ will be
> able to compile normally.
>
Consider a possible scenario where more relaxation patterns are 
implemented by future toolchains; I don't think grub should care, or get 
changed every single time when that happens.

