Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHIAL-0006Nu-MS
	for mharc-grub-devel@gnu.org; Wed, 25 Mar 2020 22:22:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54244)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tianjia.zhang@linux.alibaba.com>) id 1jHIAH-0006Nl-VK
 for grub-devel@gnu.org; Wed, 25 Mar 2020 22:22:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <tianjia.zhang@linux.alibaba.com>) id 1jHIAB-00027v-J1
 for grub-devel@gnu.org; Wed, 25 Mar 2020 22:22:32 -0400
Received: from out30-57.freemail.mail.aliyun.com ([115.124.30.57]:35090)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <tianjia.zhang@linux.alibaba.com>)
 id 1jHIAB-00025a-8T
 for grub-devel@gnu.org; Wed, 25 Mar 2020 22:22:31 -0400
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R191e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=e01e01358;
 MF=tianjia.zhang@linux.alibaba.com; NM=1; PH=DS; RN=2; SR=0;
 TI=SMTPD_---0Tte5oSv_1585189334; 
Received: from 30.27.116.198(mailfrom:tianjia.zhang@linux.alibaba.com
 fp:SMTPD_---0Tte5oSv_1585189334) by smtp.aliyun-inc.com(127.0.0.1);
 Thu, 26 Mar 2020 10:22:15 +0800
Subject: Re: [PATCH] grub.d: Use linuxefi and initrdefi commands if platform
 is efi
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
References: <20200323115315.5941-1-tianjia.zhang@linux.alibaba.com>
 <20200325173854.epmdabeb7lo2uayt@tomti.i.net-space.pl>
From: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Message-ID: <25cd2b3d-8f47-ce9d-0e33-3ffd16d184cb@linux.alibaba.com>
Date: Thu, 26 Mar 2020 10:22:14 +0800
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200325173854.epmdabeb7lo2uayt@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 115.124.30.57
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Mar 2020 02:22:40 -0000

I got it, Thanks for review.

Tianjia

On 2020/3/26 1:38, Daniel Kiper wrote:
> On Mon, Mar 23, 2020 at 07:53:15PM +0800, Tianjia Zhang wrote:
>> When the platform is EFI platform, use 'linuxefi' and 'initrdefi'
>> commands instead of 'linux' and 'initrd'.
>>
>> Signed-off-by: Jia Zhang <zhang.jia@linux.alibaba.com>
>> Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
> 
> Sorry, NAK! We do not want more "linuxefi" kinda commands in the GRUB upstream.
> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 

