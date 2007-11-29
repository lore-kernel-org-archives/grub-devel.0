Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ixn2x-0000YP-OR
	for mharc-grub-devel@gnu.org; Thu, 29 Nov 2007 12:19:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ixn2w-0000Xu-DF
	for grub-devel@gnu.org; Thu, 29 Nov 2007 12:19:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ixn2u-0000Wx-L7
	for grub-devel@gnu.org; Thu, 29 Nov 2007 12:19:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ixn2u-0000Wn-G4
	for grub-devel@gnu.org; Thu, 29 Nov 2007 12:19:28 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <computerpro@cfl.rr.com>) id 1Ixn2u-0006kd-4P
	for grub-devel@gnu.org; Thu, 29 Nov 2007 12:19:28 -0500
Received: from localhost.localdomain ([70.121.142.58])
	by cdptpa-omta06.mail.rr.com with ESMTP id
	<20071129171927.OAGQ507.cdptpa-omta06.mail.rr.com@localhost.localdomain>
	for <grub-devel@gnu.org>; Thu, 29 Nov 2007 17:19:27 +0000
Message-ID: <474EF4CB.1000103@cfl.rr.com>
Date: Thu, 29 Nov 2007 12:20:11 -0500
From: Vince Radice <computerpro@cfl.rr.com>
User-Agent: Thunderbird 2.0.0.9 (X11/20071115)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <6a7f6h$3j0124@cdptpa-mxlb.mail.rr.com>
In-Reply-To: <6a7f6h$3j0124@cdptpa-mxlb.mail.rr.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Guidance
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
X-List-Received-Date: Thu, 29 Nov 2007 17:19:30 -0000

Hello,

The card is a PCI card which I had to use to access a new hdd. The 
system bios would not access the drive. Yes, I can boot off of it. I 
have 2 hds attached to it. After I get the OS up, both drives are 
available. This was not the case when I first installed the card. I 
opened a trouble ticket with Fedora as Fedora would not recognize the 
slave drive - only the master. The card has an ITE IT8212 controller 
chip. I don't understand your questions about bios disk number or the 
play nice with the BIOS boot spec. How do I find the answers to these 
questions?

The Fedora Bugzilla bug number is 344231 in case you would like to read 
about my original problem.

Thank you for the quick response.

Vince Radice
> Message: 2
> Date: Wed, 28 Nov 2007 11:38:08 -0600
> From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
> Subject: Re: Guidance
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Message-ID: <CC0F3A65-A206-4458-83E4-EEC4A03E75E5@gmail.com>
> Content-Type: text/plain; charset=KOI8-R; delsp=yes; format=flowed
>
> My understanding, as a user of GRUB, was that GRUB relied on the  
> system BIOS to perform any disk I/O, thunk to RM to invoke INT 0x13  
> for all disk accesses.
>
> Is the disk controller visible for the system BIOS? Can you boot off  
> of it? Is there a bios disk number assigned to it? Does it  play nice  
> with the BIOS Boot Specification or does hook INT 19?
>
> 28.11.2007, × 11:25, Vince Radice ÐÉÓÁÌ(Á):
>
>   
>> I am having a problem with GRUB 1 and 2.  It seems that neither  
>> version correctly works with my IDE controller.  I have 2 hdds but  
>> grub (both versions) only recognize the first.  From what I can  
>> determine, I am unique in having this problem and the only way to  
>> get it fixed is to do it myself.  So, here is my request - can  
>> someone point me to the module that would determine the type of IDE  
>> controller installed where I would have to insert some code to have  
>> the controller report the correct number of hdds attached?  I have  
>> downloaded the source code for grub2.
>>
>> Any guidance would be greatly appreciated.
>>
>> Thank you,
>> Vince Radice
>>     



