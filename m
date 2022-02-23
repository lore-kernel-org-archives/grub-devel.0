Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nMsAz-0007kl-CN
	for mharc-grub-devel@gnu.org; Wed, 23 Feb 2022 08:59:29 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43666)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1nMsAx-0007gv-UI
 for grub-devel@gnu.org; Wed, 23 Feb 2022 08:59:27 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:34557)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1nMsAv-0006pJ-Pw
 for grub-devel@gnu.org; Wed, 23 Feb 2022 08:59:27 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1nMsAZ-002E3C-QT; Wed, 23 Feb 2022 14:59:03 +0100
Received: from dynamic-077-011-063-135.77.11.pool.telefonica.de
 ([77.11.63.135] helo=[192.168.1.9])
 by inpost2.zedat.fu-berlin.de (Exim 4.94) with esmtpsa (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1nMsAZ-000g4k-KH; Wed, 23 Feb 2022 14:59:03 +0100
Message-ID: <75160ab3-463d-0762-a436-4bba710a99bc@physik.fu-berlin.de>
Date: Wed, 23 Feb 2022 14:59:03 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.6.1
Subject: Re: [PATCH v2 0/8] Add support for LoongArch
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: git@xen0n.name
References: <20220223134641.1815-1-wuxiaotian@loongson.cn>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
In-Reply-To: <20220223134641.1815-1-wuxiaotian@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 77.11.63.135
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Wed, 23 Feb 2022 13:59:28 -0000

Hello!

On 2/23/22 14:46, Xiaotian Wu wrote:
> LoongArch is a new Loongson 3A5000 CPU instruction set, you can read
> documents[1] or visit the development community[2] to get more information.

Is there any chance the support for mips64el EFI [1] could be upstreamed as well?

There is a repository available with a branch rebased against grub master [2].

Currently, GRUB EFI on mips64el is stuck at version 2.02 which is rather old.

Adrian

> [1] https://github.com/loongson-community/grub
> [2] https://github.com/AOSC-Dev/grub-loongson3

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


