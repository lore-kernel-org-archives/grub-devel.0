Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qPcEr-0002wo-Rv
	for mharc-grub-devel@gnu.org; Sat, 29 Jul 2023 01:11:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qPcEp-0002we-67
 for grub-devel@gnu.org; Sat, 29 Jul 2023 01:11:35 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qPcEn-0006zL-60
 for grub-devel@gnu.org; Sat, 29 Jul 2023 01:11:34 -0400
Received: from [192.168.0.185] (ip5f5ae835.dynamic.kabel-deutschland.de
 [95.90.232.53])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 1BD2161E5FE01
 for <grub-devel@gnu.org>; Sat, 29 Jul 2023 07:11:18 +0200 (CEST)
Message-ID: <ba3b2ceb-7fc7-a3f8-a4be-33d433332114@molgen.mpg.de>
Date: Sat, 29 Jul 2023 07:11:17 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.13.1
Content-Language: en-US
To: grub-devel@gnu.org
From: Paul Menzel <pmenzel@molgen.mpg.de>
Subject: x86: Apply microcode updates in GRUB?
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx3.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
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
X-List-Received-Date: Sat, 29 Jul 2023 05:11:35 -0000

Dear GRUB folks,


On x86 microcode updates often are recommended to be applied to fix 
bugs. Just recently new microcode updates where published for AMD Zen 2 
processors to fix “Zenbleed” [1].

Currently, these updates are shipped and applied by the firmware, and – 
mainly due to the proprietary and closed source x86 firmware ecosystem 
is slow to ship these updates and firmware updates are cumbersome to 
apply in this ecosystem – the operating systems like the Linux kernel 
[2] (but I believe also Microsoft Windows) also support to apply these 
updates.

Should boot loaders be able to apply these updates, so these can be 
applied on systems for operating systems without such a feature?


Kind regards,

Paul


[1]: https://lock.cmpxchg8b.com/zenbleed.html
[2]: https://docs.kernel.org/arch/x86/microcode.html

