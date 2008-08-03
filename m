Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KPbTd-0002br-Sj
	for mharc-grub-devel@gnu.org; Sun, 03 Aug 2008 07:10:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KPbTc-0002Z4-Bm
	for grub-devel@gnu.org; Sun, 03 Aug 2008 07:10:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KPbTa-0002WU-H9
	for grub-devel@gnu.org; Sun, 03 Aug 2008 07:10:15 -0400
Received: from [199.232.76.173] (port=47131 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KPbTa-0002WC-6s
	for grub-devel@gnu.org; Sun, 03 Aug 2008 07:10:14 -0400
Received: from mta31.charter.net ([216.33.127.82]:45502)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KPbTZ-0004Dl-UV
	for grub-devel@gnu.org; Sun, 03 Aug 2008 07:10:14 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080803110959.NJBW15793.mta31.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Sun, 3 Aug 2008 07:09:59 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080803110959.ZSEX7436.aarprv04.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Sun, 3 Aug 2008 07:09:59 -0400
Message-ID: <489591FF.3070601@isaac.cedarswampstudios.org>
Date: Sun, 03 Aug 2008 07:09:51 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.16 (X11/20080724)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080722095021.p15u40gtyc88csco-cebfxv@webmail.spamcop.net>	<3FA357AE49694559941A663191155DE2@fz>	<5A50C2D990914B3F8A73A02D520E8DED@fz>	<1216918145.22586.14.camel@dv>
	<20080725210840.GA19505@thorin>	<1217022420.3957.3.camel@dv>
	<20080725221050.GA31179@thorin>	<1217034532.6376.13.camel@dv>
	<20080727121914.GA11242@thorin>	<1217176183.4029.20.camel@ct>
	<20080727183737.GB16393@thorin>
In-Reply-To: <20080727183737.GB16393@thorin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [PATCH] use UUIDs for cross-disk installs (Re: Issue with boot
 != root and chainloading)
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
X-List-Received-Date: Sun, 03 Aug 2008 11:10:16 -0000

Robert Millan wrote:
> Perhaps we are over-engineering a bit here.  In the long run, maybe it makes
> more sense to always use UUIDs and drop the make_install_device() complexity.

>> I'm also concerned that UUID may not be unique.  For instance, a disk
>> was cloned, and a filesystem of the clone was modified without changing
>> the UUID.
> 
> I think in the long term the solution to that is that cloning software
> becomes UUID-aware and picks the right option between generating or copying
> the UUIDs (of course, the right option could just be what the user says!
> but this is outside of our scope ;-)).

Is using UUIDs alone resilient 
against this situation:
An attacker finds out the 
UUIDs on your hard-disk.  S/he 
makes a USB drive or CD (that 
preferably looks innocuous 
when plugged into a running 
system), but has a UUID on it 
equal to that of the GRUB boot 
partition (which might not be 
mounted on a running system). 
  Anyway, when the system 
(core.img) boots, can it tell 
the difference well enough to 
prefer the GRUB that's on the 
disk that it was originally 
installed to?  (Equally well, 
you could have a GRUB core.img 
and /boot on a CD or 
unwriteable USB drive that 
you're trying to boot when you 
don't entirely trust the 
computer's hard disk.) 
Furthermore, perhaps all the 
modules that the attacker 
provided are the same as the 
genuine ones; only grub.cfg 
differs... only the most 
paranoid of us would try to 
put a hash in core.img that 
complains whenever grub.cfg 
has changed from the original 
state?

To try to answer my own 
questions: If it's BIOS-based 
and a same-drive install (and 
if we trust the BIOS, and it's 
not too buggy...), and the 
BIOS has started booting from 
our drive, then we should be 
able to check the same drive 
first?  But if we don't 
understand anything about how 
the boot-process selected us 
to boot, or if it's a 
cross-drive install, then 
there's no way for us to tell 
the difference between "our 
disk" and a malicious 
duplication of the disk with a 
few modifications?  Maybe by 
interface type (e.g. we 
expected it to be on an ATA 
not a USB drive)??

I'm sure I might be way off 
track, but I worry about the 
predictability of my bootloader..

-Isaac


