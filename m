Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hw0o0-0000RC-6j
	for mharc-grub-devel@gnu.org; Wed, 06 Jun 2007 15:04:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hw0ny-0000Qk-JM
	for grub-devel@gnu.org; Wed, 06 Jun 2007 15:04:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hw0ny-0000QU-3k
	for grub-devel@gnu.org; Wed, 06 Jun 2007 15:04:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hw0nx-0000QN-Tn
	for grub-devel@gnu.org; Wed, 06 Jun 2007 15:04:25 -0400
Received: from 245.red-80-24-127.staticip.rima-tde.net ([80.24.127.245]
	helo=manazas.ensanjose.net) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <adrian15@raulete.net>) id 1Hw0nx-0003cs-29
	for grub-devel@gnu.org; Wed, 06 Jun 2007 15:04:25 -0400
Received: from localhost (manazas.ensanjose.net [127.0.0.1])
	by manazas.ensanjose.net (Postfix) with ESMTP id E49E0D444E
	for <grub-devel@gnu.org>; Wed,  6 Jun 2007 21:04:22 +0200 (CEST)
Received: from manazas.ensanjose.net ([127.0.0.1])
	by localhost (manazas.ensanjose.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 21084-10 for <grub-devel@gnu.org>;
	Wed, 6 Jun 2007 21:04:22 +0200 (CEST)
Received: from [192.168.1.10] (246.Red-83-38-190.dynamicIP.rima-tde.net
	[83.38.190.246])
	by manazas.ensanjose.net (Postfix) with ESMTP id 8C28AD444D
	for <grub-devel@gnu.org>; Wed,  6 Jun 2007 21:04:22 +0200 (CEST)
Message-ID: <4666F724.2050004@raulete.net>
Date: Wed, 06 Jun 2007 20:04:20 +0200
From: adrian15 <adrian15@raulete.net>
User-Agent: Mozilla Thunderbird 1.0.7 (Windows/20050923)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <200706051834.l55IY56F003249@correoredir01.dinaserver.com>
In-Reply-To: <200706051834.l55IY56F003249@correoredir01.dinaserver.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.4-2.6
Subject: Re: test -e patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 06 Jun 2007 19:04:26 -0000

>>> adrian15 <adrian15@raulete.net> writes:
>>>
>>>>> Attached you will find the patch adding test -e support for grub2.
>> Do you mean you also have the '-e' option ?
> 
> I mean I have everything that is possible.  That includes `-e', but
> also all other features.
Ok.
> 
>>>>> +static void
>>>>> +test_file_exists (const char *key)
>>> Why not filename?
>> test_filename_exists
>> or
>> filename
> 
> I mean instead of key.

You are right. It was a not clean copy-paste from search command.

adrian15



