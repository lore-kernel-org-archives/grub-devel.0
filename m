Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VGbku-0002aR-04
	for mharc-grub-devel@gnu.org; Mon, 02 Sep 2013 17:33:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42970)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VGbki-0002WV-1A
	for grub-devel@gnu.org; Mon, 02 Sep 2013 17:33:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VGbkZ-0004NQ-Fx
	for grub-devel@gnu.org; Mon, 02 Sep 2013 17:33:39 -0400
Received: from smtp.volny.cz ([2001:4de8:71c:62::33]:46505)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VGbkZ-0004N1-6H
	for grub-devel@gnu.org; Mon, 02 Sep 2013 17:33:31 -0400
Received: from [192.168.6.11] (unknown [193.86.90.90])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: starous@volny.cz)
	by smtp.volny.cz (Postfix) with ESMTPSA id 26A11260BEA
	for <grub-devel@gnu.org>; Mon,  2 Sep 2013 23:33:27 +0200 (CEST)
Message-ID: <5225042F.50906@volny.cz>
Date: Mon, 02 Sep 2013 23:33:35 +0200
From: =?windows-1252?Q?Ale=9A_Nesrsta?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130806 Thunderbird/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: USB controller hand-back (original thread: Missing USB devices.)
References: <BBCDB0B9B472124D9EED8CB900AA04CA1420D64F@corpappl747.corp.saab.se>
	<20130807201137.08332daf@opensuse.site>
	<BBCDB0B9B472124D9EED8CB900AA04CA1420D68D@corpappl747.corp.saab.se>
	<520534A0.4030009@volny.cz> <52056C1F.5070003@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C30C@corpappl747.corp.saab.se>
	<521D0A45.5000407@volny.cz> <521D1C4E.3060503@gmail.com>
	<522117AC.4050401@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C568@corpappl747.corp.saab.se>
In-Reply-To: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C568@corpappl747.corp.saab.se>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:4de8:71c:62::33
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Sep 2013 21:33:48 -0000

2.9.2013 09:01, Melki Christian (consultant) wrote:
> Exactly.
> The EHCI handback is provided by the EHCI spec handover state machine. Problem is, most BIOS:es don't implement it, or just screw it up trying.
> The scenario is like this:
> Load grub2 with EHCI usb.
> Grub2 loads windows 7 or something.
> Windows 7 goes b0rk and requests input (diskcheck etc).
> User only has USB-keyboard.
> Eeep, can't enter anything because windows 7 has not loaded usb-stuff yet.

It is surprising for me that Windows does not load USB drivers in such 
case and the above described situation can happen.
I never saw such situation in Linux, but in fact it can probably also 
happen in some (badly) customized kernels/images etc.

> I've played with setting the correct smi-bits and then just flip the OS_OWNED flag. This should make the BIOS take over control again. I did it in the fini-hook and that function gets run when the loader starts running. Patch attach. It is just for toying, not final work or anything. :)
> The patch works for some BIOS:es. Most of the time it does nothing to help. Some BIOS:es screw it up when trying to reclaim ownership however. :(

Interesting. According to results of your experiments it looks like 
really black magic... But maybe it is correct even if we will possibly 
don't like it - see next...

Your patch fits exactly the EHCI specification.
Maybe the patch should include some loop with timeout - waiting for 
finish of "reverse" handover (or, as you say - hand-back).
(And possibly there should be some cosmetic changes related to GRUB 
coding etc., but don't care yet...)

But, anyway, the patch should work in the case when BIOS is correctly 
following EHCI specification "OS Ownership State Machine" in reverse 
direction (OS -> BIOS) together with restarting of legacy USB support. 
So, there is question for the Vladimir, if GRUB will take care about 
"hand-back". If yes, something like that should be implemented also into 
OHCI and UHCI driver.

But, there are at least two questions:
- What happens if BIOS doesn't work correctly during hand-back? Can it 
freeze/crash PC in some way, make it unstable etc.? Can this situation 
prevent ownership handover in driver of booted OS?
- As I don't know details about BIOSes and SMM etc., I am little bit 
afraid of one thing: couldn't happen something wrong with loaded OS 
kernel when BIOS takes ownership of USB controller? I mean e.g. if in 
the case of hand-back cannot happen some memory collision between BIOS 
and loaded/booted kernel/image etc.

Additionally, EHCI specification doesn't say that BIOS (SMM) really must 
implement hand-back and immediately start again legacy support - EHCI 
specifies only handover mechanism. So, in fact, BIOS which does nothing 
in the hand-back case is probably correct - at least according to EHCI 
specification...

If hand-back could be dangerous in some way or could have some 
unexpected/unwanted behavior in some cases, I expect it will be better 
to don't implement it (or implement it only as some very special option 
for experts - but I have no idea in which way...).

What is Vladimir's opinion?

BR,
Ales

