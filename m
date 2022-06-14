Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o1FAk-00018l-3D
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 18:38:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38538)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eugene@bright.gdn>) id 1o1DEI-0001UO-B5
 for grub-devel@gnu.org; Tue, 14 Jun 2022 16:33:38 -0400
Received: from eugene2.servers.bright.gdn ([95.216.136.5]:52140)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eugene@bright.gdn>) id 1o1DEF-0002Uh-Ap
 for grub-devel@gnu.org; Tue, 14 Jun 2022 16:33:38 -0400
Received: from [192.168.88.238] (unknown [188.163.22.14])
 by eugene2.servers.bright.gdn (Postfix) with ESMTPSA id 8DB6952D3E6
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 22:17:07 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.10.3 eugene2.servers.bright.gdn 8DB6952D3E6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bright.gdn; s=mail;
 t=1655234227; bh=riy/SAehIwu9DRccn7RIII688LI64a0P7mDYjug3Mz8=;
 h=Date:From:Subject:To:From;
 b=BE08UZJftc4YR2ph86h0nwlFhU8O2AC/QRHa4O223cvfZQFY+mpr/o3LqV8Z1tg87
 Qb2+CP6DydEBuX6zh5tN8PXMIto5NS5+gtNWB3tVPhNlvOeyDklbZEaEKp1tjgoj2x
 pnMUGkUK5mPfyNxj2LLOVIMidx4CSsjSVnZFhdB3OyX7QJcWu9S847wr+4g4KfPGpG
 NsdJx0bmHce1M79d2SpvhddHSiWLISGZgU3QFLmsEp3kA2x+sHHIlKJAMr1hHaVLIh
 f4ANSnkyxSHwmy5RSreBdy98trJ3LsQanBcnEBTnIT7q8+VXdaKK5V8DeaDgEkA+9J
 vrL9Zh2wYlu+cHSP8h8Q5me2aTciR/mNpQRA+2OaxKpZ80THaIiuxKANtvgpmL7o/L
 o610znstLdfXt6EjLGtw3OMSnfe5jxSPncDKSlyknFWAO5/09JY/S0KLwx0l7ciG1q
 l28ELE65wxmwNlTKRadSjiP7FIe0KBwekcTjYKL69N81zQlGaW0cfcVq/qnJU5fagu
 FKs31XEvAX2bEgl8RQbwobpAyeC56dpLoR0njeQJ/kip+rRmCV4fj8WiWcgCSnrDy2
 gQE4G3eNX8wo2cN7dJaw9QPwFgPHaaKspc690G598OvM6l6Itl3D3Ree2bKR1CLZ5v
 XlU3y/k+SymqrfM3/UAwXFGg=
Message-ID: <6ca8ea13-4fd7-9887-1310-644464dda433@bright.gdn>
Date: Tue, 14 Jun 2022 22:17:07 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.6.1
Content-Language: en-US
From: Eugene Bright <eugene@bright.gdn>
Subject: grub-mkimage ignores compression option
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=95.216.136.5; envelope-from=eugene@bright.gdn;
 helo=eugene2.servers.bright.gdn
X-Spam_score_int: 24
X-Spam_score: 2.4
X-Spam_bar: ++
X-Spam_report: (2.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FROM_SUSPICIOUS_NTLD=0.499,
 FROM_SUSPICIOUS_NTLD_FP=1.997, PDS_OTHER_BAD_TLD=1.997, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 14 Jun 2022 18:38:02 -0400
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
X-List-Received-Date: Tue, 14 Jun 2022 20:33:38 -0000

Option --compression doesn't affect the core image size.
Does it work at all?

Running it without compression `none`
 > # grub-mkimage -v -O i386-pc -p /boot btrfs -C none | wc -c
 > grub-mkimage: info: the total module size is 0x1a380.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.
 > grub-mkimage: info: locating the section .text at 0x0.
 > grub-mkimage: info: locating the section .rodata at 0x5d14.
 > grub-mkimage: info: locating the section .data at 0x6f40.
 > grub-mkimage: info: locating the section .module_license at 0x77c0.
 > grub-mkimage: info: locating the section .bss at 0x77e0.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.
 > grub-mkimage: info: kernel_img=0x7f5fb6bc1010, kernel_size=0x77cf.
 > grub-mkimage: info: the core size is 0x10092.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzma_decompress.img.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.
 > grub-mkimage: info: writing 0x200 bytes.
 > grub-mkimage: info: writing 0x10ba2 bytes.
 > grub-mkimage: error: cannot sync `stdout': Invalid argument.
 > 69026

Running it without compression `xz`
 > # grub-mkimage -v -O i386-pc -p /boot btrfs -C xz | wc -c
 > grub-mkimage: info: the total module size is 0x1a380.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.
 > grub-mkimage: info: locating the section .text at 0x0.
 > grub-mkimage: info: locating the section .rodata at 0x5d14.
 > grub-mkimage: info: locating the section .data at 0x6f40.
 > grub-mkimage: info: locating the section .module_license at 0x77c0.
 > grub-mkimage: info: locating the section .bss at 0x77e0.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.
 > grub-mkimage: info: kernel_img=0x7f42a5b1d010, kernel_size=0x77cf.
 > grub-mkimage: info: the core size is 0x10092.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzma_decompress.img.
 > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.
 > grub-mkimage: info: writing 0x200 bytes.
 > grub-mkimage: info: writing 0x10ba2 bytes.
 > grub-mkimage: error: cannot sync `stdout': Invalid argument.
 > 69026

Is it a problem or am I missing something?

Compression could alleviate `core.img is unusually large.  It
won't fit in the embedding area.` issue.

https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00057.html

-- 
Eugene Bright
Tel.: +380635426132


