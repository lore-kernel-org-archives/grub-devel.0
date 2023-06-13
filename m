Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8v86-0008Rs-9Y
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2023 23:55:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@xen0n.name>) id 1q8v84-0008Rf-Ks
 for grub-devel@gnu.org; Mon, 12 Jun 2023 23:55:36 -0400
Received: from mail.xen0n.name ([115.28.160.31] helo=mailbox.box.xen0n.name)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@xen0n.name>) id 1q8v81-0004KK-NC
 for grub-devel@gnu.org; Mon, 12 Jun 2023 23:55:36 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xen0n.name; s=mail;
 t=1686628526; bh=YG8Ivn8HIIMcpKfoQlauAnnaSPhDy64znugujb5yuBU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=EZ8ecOLtCw+0W3Yo5vdLmMHGv7N7V95WSW9qd63PIW+b7LeHHzbYN393ZPigVSYOo
 v/atXJ+fZJ5N9r7Yd+C8R0lEOKRyL+bT7SHjsj1COPjlIJNipRu5UfaiAxvOkqROKP
 XbGGVNpaGpaDRlIlLDl7eJWw30lE7aIpiEUPKm3Q=
Received: from [192.168.9.172] (unknown [101.228.138.124])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mailbox.box.xen0n.name (Postfix) with ESMTPSA id 27B226011B;
 Tue, 13 Jun 2023 11:55:26 +0800 (CST)
Message-ID: <5ddd941f-0e74-30a4-a6ad-5cb1f890b664@xen0n.name>
Date: Tue, 13 Jun 2023 11:55:25 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.11.2
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
Content-Language: en-US
To: mengqinggang <mengqinggang@loongson.cn>,
 Xiaotian Wu <wuxiaotian@loongson.cn>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Xi Ruoyao <xry111@xry111.site>, git@xen0n.name, chenhuacai@kernel.org
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
 <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
 <6650c6225566779ddba3478dc9ebcd21876544e8.camel@loongson.cn>
 <859388cf-d741-efbd-2cfe-2b856f075e7d@loongson.cn>
From: WANG Xuerui <git@xen0n.name>
In-Reply-To: <859388cf-d741-efbd-2cfe-2b856f075e7d@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=115.28.160.31; envelope-from=git@xen0n.name;
 helo=mailbox.box.xen0n.name
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.096,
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
X-List-Received-Date: Tue, 13 Jun 2023 03:55:36 -0000

On 6/13/23 11:25, mengqinggang wrote:
> Is this  patch used to check if ld supports --no-relax option?
>
> It need to pass -mno-relax option to as or gcc to disable binutils
> generate relaxation relocations.
>
It shouldn't be necessary to disable relaxation that early, because code 
before relaxation should behave the same, only bigger.

