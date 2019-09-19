Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAtZZ-00038I-Al
	for mharc-grub-devel@gnu.org; Thu, 19 Sep 2019 06:22:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51786)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <agraf@csgraf.de>) id 1iAtZT-0002zm-Ma
 for grub-devel@gnu.org; Thu, 19 Sep 2019 06:21:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <agraf@csgraf.de>) id 1iAtZS-0007QP-9D
 for grub-devel@gnu.org; Thu, 19 Sep 2019 06:21:55 -0400
Received: from mail.csgraf.de ([188.138.100.120]:57494
 helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <agraf@csgraf.de>) id 1iAtZS-0007PD-2E
 for grub-devel@gnu.org; Thu, 19 Sep 2019 06:21:54 -0400
Received: from 38f9d3867b82.ant.amazon.com
 (ec2-3-122-114-9.eu-central-1.compute.amazonaws.com [3.122.114.9])
 by csgraf.de (Postfix) with ESMTPSA id B02A53900397;
 Thu, 19 Sep 2019 12:21:51 +0200 (CEST)
Subject: Re: [PATCH] grub-install: Define default platform for RISC-V
To: Daniel Kiper <dkiper@net-space.pl>, Andreas Schwab <schwab@suse.de>
Cc: grub-devel@gnu.org
References: <mvmh86iwka6.fsf@suse.de>
 <20190919100620.jrndwrq6mglv6pof@tomti.i.net-space.pl>
From: Alexander Graf <agraf@csgraf.de>
Message-ID: <cb8b94d7-6478-4b83-8729-536d3bfb4a0b@csgraf.de>
Date: Thu, 19 Sep 2019 12:21:50 +0200
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
 Gecko/20100101 Thunderbird/60.9.0
MIME-Version: 1.0
In-Reply-To: <20190919100620.jrndwrq6mglv6pof@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.138.100.120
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
X-List-Received-Date: Thu, 19 Sep 2019 10:21:58 -0000

I guess that one must have slipped through the cracks :)

Reviewed-by: Alexander Graf <agraf@csgraf.de>


Alex

On 19.09.19 12:06, Daniel Kiper wrote:
> Adding Alex...
>
> In general "Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>"
> but I would to hear Alex's opinion here too...
>
> Daniel
>
> On Thu, Aug 15, 2019 at 04:55:13PM +0200, Andreas Schwab wrote:
>> Signed-off-by: Andreas Schwab <schwab@suse.de>
>> ---
>>   util/grub-install.c | 8 ++++++++
>>   1 file changed, 8 insertions(+)
>>
>> diff --git a/util/grub-install.c b/util/grub-install.c
>> index 8a55ad4b8..8970b73aa 100644
>> --- a/util/grub-install.c
>> +++ b/util/grub-install.c
>> @@ -324,6 +324,14 @@ get_default_platform (void)
>>      return "arm64-efi";
>>   #elif defined (__amd64__) || defined (__x86_64__) || defined (__i386__)
>>      return grub_install_get_default_x86_platform ();
>> +#elif defined (__riscv)
>> +#if __riscv_xlen == 32
>> +   return "riscv32-efi";
>> +#elif __riscv_xlen == 64
>> +   return "riscv64-efi";
>> +#else
>> +   return NULL;
>> +#endif
>>   #else
>>      return NULL;
>>   #endif
>> --
>> 2.22.1
>>
>> --
>> Andreas Schwab, SUSE Labs, schwab@suse.de
>> GPG Key fingerprint = 0196 BAD8 1CE9 1970 F4BE  1748 E4D4 88E3 0EEA B9D7
>> "And now for something completely different."
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel

