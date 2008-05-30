Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K277m-0001Pl-Ho
	for mharc-grub-devel@gnu.org; Fri, 30 May 2008 12:06:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K277k-0001Ou-LO
	for grub-devel@gnu.org; Fri, 30 May 2008 12:06:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K277j-0001OT-Rj
	for grub-devel@gnu.org; Fri, 30 May 2008 12:06:36 -0400
Received: from [199.232.76.173] (port=42559 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K277j-0001OK-HS
	for grub-devel@gnu.org; Fri, 30 May 2008 12:06:35 -0400
Received: from mta11.charter.net ([216.33.127.80]:39156)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K277j-0002As-6S
	for grub-devel@gnu.org; Fri, 30 May 2008 12:06:35 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta11.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080530160624.ZTHI5653.mta11.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Fri, 30 May 2008 12:06:24 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080530160624.KYNC4495.aarprv04.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Fri, 30 May 2008 12:06:24 -0400
Message-ID: <48402600.8090805@isaac.cedarswampstudios.org>
Date: Fri, 30 May 2008 12:06:24 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4840123A.5020003@isaac.cedarswampstudios.org>
	<20080530151837.GA7529@thorin>
In-Reply-To: <20080530151837.GA7529@thorin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: macbook EFI experiences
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
X-List-Received-Date: Fri, 30 May 2008 16:06:37 -0000

Robert Millan wrote:
> On Fri, May 30, 2008 at 10:42:02AM -0400, Isaac Dupree wrote:
>> okay, I just tried a few days ago's grub2 CVS without patches for i386 
>> efi, because presumably if that doesn't work for me then nothing else 
>> will either (though it's possible that a working x86-64 would work 
>> better for this particular EFI firmware, I suppose)
> 
> Actually, I think it's better supported via grub-pc.  In BIOS we have a
> workaround for the keyboard bug.  Was there any other kind of trouble?

No it's not.  I can't use the keyboard on BIOS here, except sometimes 
for one single keystroke or more if I get lucky (true for linux CD 
booting, not just grub2); but the keyboard works fine on EFI and always 
has.  (Or was that workaround you mentioned in grub2 introduced sometime 
in the last year, in which case I should upgrade my grub2-bios 
installation?)

In any case I want to help debug grub2 efi to at least specify what 
still doesn't work, (if anything), even if the keyboard issue is fixed 
for bios.  Then the question becomes whether Ubuntu can survive being 
booted without the BIOS CSM enabled -- which I have yet to see, because 
I couldn't get elilo to work for me either.  But that's not the 
bootloader's problem, right? (although ideally it would be able to find 
a way to -- optionally -- enable the CSM, but I don't think a way has 
been found yet to enable it at all?)

> 
>> The other thing I noticed is, while running grub2-efi, the fan goes on 
>> to max speed/noisyness.  (But grub2 isn't intended to be a huge fancy OS 
>> so there may be nothing reasonable to do about this.)
> 
> Sounds like a firmware bug (busy polling for keyboard input).  Does this
> device have an AT keyboard?  Our keyboard driver has the same bug, too, but
> at least we can fix it ;-)

I have no idea what kind of keyboard it is... I know there's a built-in 
keyboard that I'm typing on, but I can't find it with `sudo lshw`, I 
can't think of anywhere more thorough to look, and Apple's specs don't 
seem to say <http://www.apple.com/macbook/specs.html>.  Plugging in an 
Apple USB keyboard was no better than the built-in one.

P.S. the bios-bootloader-keyboard failure is a well known Apple firmware 
bug that they claim to have fixed but it didn't seem fixed to me after I 
installed their firmware update


-Isaac



