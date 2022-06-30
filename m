Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o6uxC-0007BG-MO
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2022 10:15:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33282)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1o6uxA-00079x-MV
 for grub-devel@gnu.org; Thu, 30 Jun 2022 10:15:33 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:48981)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1o6ux8-0004Y5-1H
 for grub-devel@gnu.org; Thu, 30 Jun 2022 10:15:32 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1o6uwl-00098p-PJ; Thu, 30 Jun 2022 16:15:07 +0200
Received: from p57bd9477.dip0.t-ipconnect.de ([87.189.148.119]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1o6uwl-000YGF-J5; Thu, 30 Jun 2022 16:15:07 +0200
Message-ID: <5ad7365b-04c5-b760-b895-8de87ca1623f@physik.fu-berlin.de>
Date: Thu, 30 Jun 2022 16:15:07 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.10.0
Subject: Re: GRUB 2.12 release, etc.
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: WANG Xuerui <git@xen0n.name>, Rui Wang <wangrui@loongson.cn>
References: <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
 <83EE171B-6B86-4EB7-BB9F-9291F46AA16E@physik.fu-berlin.de>
 <20220630131549.jhbmterfe2ygup7s@tomti.i.net-space.pl>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
In-Reply-To: <20220630131549.jhbmterfe2ygup7s@tomti.i.net-space.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.148.119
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
X-List-Received-Date: Thu, 30 Jun 2022 14:15:33 -0000

Hi!

On 6/30/22 15:15, Daniel Kiper wrote:
> On Tue, Jun 14, 2022 at 07:01:23PM +0200, John Paul Adrian Glaubitz wrote:
>> Hello!
>>
>>      On Jun 14, 2022, at 11:52 AM, Xiaotian Wu <wuxiaotian@loongson.cn>
>>      wrote:
>>
>>      I would like to ask, can GRUB-2.12 add a new LoongArch architecture
>>      support?
>>
>> It would also be great if the patches that add support for 64-bit MIPS EFI
>> could be added as well.
> 
> Did anybody post them on the grub-devel? I do not think so. Any volunteers?

According to the people I talked to at Loongson, these patches were written by
Rui Wang <wangrui@loongson.cn> (CC'ed).

Rui, do you think you can post them on the grub-devel mailing list?

>> See: https://github.com/AOSC-Dev/grub-loongson3
>>
>> I have hardware available for testing these.
> 
> Good to now!

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


