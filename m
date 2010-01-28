Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NabA7-000356-Jk
	for mharc-grub-devel@gnu.org; Thu, 28 Jan 2010 15:40:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NabA5-00034Q-3V
	for grub-devel@gnu.org; Thu, 28 Jan 2010 15:40:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Nab9x-00031t-4Q
	for grub-devel@gnu.org; Thu, 28 Jan 2010 15:40:18 -0500
Received: from [199.232.76.173] (port=34599 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nab9w-00031k-Rl
	for grub-devel@gnu.org; Thu, 28 Jan 2010 15:40:12 -0500
Received: from smtp.domeneshop.no ([194.63.248.54]:58161)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <christian@auby.no>) id 1Nab9w-0002BK-Gt
	for grub-devel@gnu.org; Thu, 28 Jan 2010 15:40:12 -0500
Received: from hybellovas250.grm.hia.no ([128.39.61.250] helo=[192.168.1.5])
	by smtp.domeneshop.no with esmtpsa (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <christian@auby.no>) id 1Nab9u-0000CG-Ka
	for grub-devel@gnu.org; Thu, 28 Jan 2010 21:40:10 +0100
Message-ID: <4B61F61F.6050308@auby.no>
Date: Thu, 28 Jan 2010 21:39:59 +0100
From: Christian Auby <christian@auby.no>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 6.1; en-US;
	rv:1.9.1.7) Gecko/20100111 Thunderbird/3.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <33C38D96CF554E46AFD88D0352173498@who8>
In-Reply-To: <33C38D96CF554E46AFD88D0352173498@who8>
X-Enigmail-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: PlayStation 3 liberated
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Jan 2010 20:40:21 -0000

Running Linux on PS3 was easy already at launch, as the central CPU is a
standard PowerPC and "other OS" was officially supported. The Cell part
is not needed for operation, nor is it that useful for general purpose
computing. (Read up on SPEs if interested.)

At that time Linux had to obey the hyper visor's every whim, including
no GPU access.

The exploit is available here (linked earlier in thread):
http://geohotps3.blogspot.com/

In fact this exploit runs from Linux on the PS3.

I have not tested it as I have no PS3. It also requires hardware-poking.
(literally)

There's more info available on this wiki:

http://wiki.ps2dev.org/

The issue isn't as much as getting Grub to work, but finding an exploit
that works without hardware interaction.

Christian

On 1/28/2010 9:25 PM, Gregg C Levine wrote:
> Hello!
> Not quite correct.
> The PS3 runs the Cell processor, who is a descendant of the PowerPC.
> Currently, (as far as I know) the PS3 is the only commercial system to be
> using it. IBM may be using it on their systems that get sold under one of
> their many trade names.
> 
> Anyway the way he did the supposed liberation has been called into doubt by
> people claiming to be familiar with this event.
> 
> Robert where did you find this bit of news? I came across it on the nearly
> recent entries into the Hack A Day site, http://hackaday.com the decidedly
> rude and probably not correct in most cases are doing that.
> --
> Gregg C Levine hansolofalcon@worldnet.att.net
> "The Force will be with you always." Obi-Wan Kenobi
>   
> 
> 
>> -----Original Message-----
>> From: grub-devel-bounces+hansolofalcon=worldnet.att.net@gnu.org
> [mailto:grub-devel-
>> bounces+hansolofalcon=worldnet.att.net@gnu.org] On Behalf Of Robert Millan
>> Sent: Thursday, January 28, 2010 9:45 AM
>> To: grub-devel@gnu.org
>> Subject: PlayStation 3 liberated
>>
>>
>> Maybe you heard the recent news that the handcuffware in Sony PS3 has been
>> recently broken:
>>
>>   http://geohotps3.blogspot.com/2010/01/heres-your-silver-platter.html
>>
>> This is somewhat relevant to GRUB:  It is now possible to port free
> operating
>> systems to the PS3, but they will need a bootloader.  And GRUB already has
>> two key pieces:
>>
>>   - PowerPC support on other platforms
>>
>>   - Operation mode that starts GRUB as a userland process (grub-emu)
>>
>> With the PS3 exploit, it is possible to get full access to physical
> memory.  My
>> understanding of PowerPC architecture is very limited, but I believe this
> would
>> allow grub-emu to:
>>
>>   - Rise privilege level
>>
>>   - Disable interrupts
>>
>>   - Setup 1:1 MMU map
>>
>> Thereby obtaining full control of the hardware.
>>
>> I think it would be feasible to make a GSoC project for this, or at least
> the
>> beginning of it.  Let me know if you'd like to be a mentor this summer.
>>
>> --
>> Robert Millan
>>
>>   "Be the change you want to see in the world" -- Gandhi
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> 


