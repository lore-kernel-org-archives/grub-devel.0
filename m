Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DwsFP-0006Yg-7y
	for mharc-grub-devel@gnu.org; Sun, 24 Jul 2005 21:59:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DwsFI-0006Us-0A
	for grub-devel@gnu.org; Sun, 24 Jul 2005 21:59:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DwsF8-0006QD-D7
	for grub-devel@gnu.org; Sun, 24 Jul 2005 21:59:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DwsF8-0006ML-AU
	for grub-devel@gnu.org; Sun, 24 Jul 2005 21:58:58 -0400
Received: from [64.78.83.245] (helo=smtp5.suscom.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DwsNH-0000S5-1J
	for grub-devel@gnu.org; Sun, 24 Jul 2005 22:07:23 -0400
Received: from localhost (unknown [127.0.0.1])
	by smtp5.suscom.net (Postfix) with ESMTP id 630B651021F
	for <grub-devel@gnu.org>; Sun, 24 Jul 2005 21:56:31 -0400 (EDT)
Received: from smtp5.suscom.net ([127.0.0.1])
	by localhost (smtp5 [127.0.0.1]) (amavisd-new, port 10024) with LMTP
	id 23238-01-63 for <grub-devel@gnu.org>;
	Sun, 24 Jul 2005 21:56:21 -0400 (EDT)
Received: from [10.0.1.4] (ip13.194.susc.suscom.net [216.45.194.13])
	by smtp5.suscom.net (Postfix) with SMTP id 71B62510245
	for <grub-devel@gnu.org>; Sun, 24 Jul 2005 21:56:21 -0400 (EDT)
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <200507192129.13778.okuji@enbug.org>
References: <20050718223524.314614BEAD@ws1-1.us4.outblaze.com>
	<200507192129.13778.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <4acdd01f4c592e6e63ecb24e09119361@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 24 Jul 2005 21:56:26 -0400
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-Virus-Scanned: by amavisd-new .250  at suscom.net
Subject: Re: 4Gb memory limit and ELF64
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
X-List-Received-Date: Mon, 25 Jul 2005 01:59:11 -0000

On Jul 19, 2005, at 3:29 PM, Yoshinori K. Okuji wrote:
>
>> ChangeLog:
>>
>> Added support for X86_64 ELF64:
>>
>> 1. Using ELF64 headers when ELF class is 64-bit.
>>
>> 2. Algorigthm is the same as for ELF32 + several validating:
>>
>> - separate code for validating ELF64 header
>>
>> - checking that entry_point is less than 0xffffffff
>>
>> and so on
>>
>> 3. If ELF class isn't ELF64 then using code for ELF32
>>
>> That's all.
>
> This does not conform to the standard. Please follow the GNU Coding 
> Standards.

It may encourage more casual development if the people who care about 
changelog formatting simply reformat submissions to their 
satisfaction...

-Hollis



