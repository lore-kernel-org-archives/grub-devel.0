Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LwFOf-0005J9-Mk
	for mharc-grub-devel@gnu.org; Tue, 21 Apr 2009 08:48:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LwFOd-0005I8-GA
	for grub-devel@gnu.org; Tue, 21 Apr 2009 08:48:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LwFOY-0005EN-I6
	for grub-devel@gnu.org; Tue, 21 Apr 2009 08:48:18 -0400
Received: from [199.232.76.173] (port=35394 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LwFOY-0005Dy-6C
	for grub-devel@gnu.org; Tue, 21 Apr 2009 08:48:14 -0400
Received: from elasmtp-banded.atl.sa.earthlink.net ([209.86.89.70]:45440)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LwFOX-0004W0-Ry
	for grub-devel@gnu.org; Tue, 21 Apr 2009 08:48:14 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-banded.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LwFOX-0003vg-4y
	for grub-devel@gnu.org; Tue, 21 Apr 2009 08:48:13 -0400
Message-ID: <49EDC0C1.4070906@earthlink.net>
Date: Tue, 21 Apr 2009 08:49:05 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49ECE0BA.9080306@earthlink.net> <1240288365.3750.0.camel@fz.local>
In-Reply-To: <1240288365.3750.0.camel@fz.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd486f9946ea4f6516ad569a9736a848a727790fad917fc14d6b350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: Getting the silent=splash to work?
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
X-List-Received-Date: Tue, 21 Apr 2009 12:48:19 -0000

Felix Zielcke wrote:
> Am Montag, den 20.04.2009, 16:53 -0400 schrieb BandiPat:
>> Ok, grub2 devs, I can't figure this out.  The splash screen that covers 
>> the scrolling text when booting up, no longer works!  I've tried several 
>> different things, but have not run across a solution yet.  What's the 
>> trick?  Another user mentioned I should use linux16 rather than linux, 
>> but that gives me an error when I try it.  Grub2 tells me I need to load 
>> a kernel first.  I am running a 32-bit Linux on a 64-bit machine.  When 
>> I tried to run the memory test, it gave me an error that I had to use 
>> linux16 for it, which indeed did work!
>>
> 
> If you want to use the old linux loader with linux16 then you need to
> use initrd16 too for the initrd.
========
Thanks Felix, this fix does work.  I guess I don't fully understand what 
is going on, but certainly some changes have occurred with the two, 
linux16 & linux.  Will linux work again in the future or is that 
reserved for 64 bit or above?  I mean linux works, but just blocks the 
splash screen.  Is it a matter of the splash screen setup needing a 
change?  See, I think I'm confusing things because I don't understand 
what's going on with all that.

Anyway thanks,
Pat


