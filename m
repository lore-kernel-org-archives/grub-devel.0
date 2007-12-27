Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J7wcg-0001Tu-GT
	for mharc-grub-devel@gnu.org; Thu, 27 Dec 2007 12:34:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J7wce-0001TM-Iz
	for grub-devel@gnu.org; Thu, 27 Dec 2007 12:34:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J7wcb-0001T4-31
	for grub-devel@gnu.org; Thu, 27 Dec 2007 12:34:19 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J7wcb-0001T1-0J
	for grub-devel@gnu.org; Thu, 27 Dec 2007 12:34:17 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1J7wca-0005fg-Lm
	for grub-devel@gnu.org; Thu, 27 Dec 2007 12:34:16 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1J7wcI-0006o3-PO
	for grub-devel@gnu.org; Thu, 27 Dec 2007 17:33:58 +0000
Received: from adsl-69-234-176-68.dsl.irvnca.pacbell.net ([69.234.176.68])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 27 Dec 2007 17:33:58 +0000
Received: from wa1ter by adsl-69-234-176-68.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 27 Dec 2007 17:33:58 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Thu, 27 Dec 2007 09:33:58 -0800
Organization: none
Message-ID: <fl0nlt$s1j$1@ger.gmane.org>
References: <fkudco$440$1@ger.gmane.org> <20071227100553.GB30225@thorin>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-176-68.dsl.irvnca.pacbell.net
User-Agent: Thunderbird 3.0a1pre (X11/2007122706)
In-Reply-To: <20071227100553.GB30225@thorin>
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Some grub2 problems/questions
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
X-List-Received-Date: Thu, 27 Dec 2007 17:34:20 -0000

Robert Millan wrote:
> On Wed, Dec 26, 2007 at 12:26:03PM -0800, walt wrote:
...
>> The first machine has two ordinary PATA drives on a VIA 8235 controller
>> and grub2 complains that the firmware is tainted.  Grub2 will use (ata1)
>> okay and lists all the partitions,
> 
> Nice.  Is that controller in the PCI bus?  It's strange that you got it
> working on real hardware (i.e. not qemu) because PCI wasn't implemented
> yet.

Yes.  However, I'm saying that grub2 works as of today, not 10-31.

>> The other Athlon machine has one PATA drive on a VIA 8235 controller
>> and one SATA drive on a Promise controller.  This machine makes it
>> through grub_ata_dumpinfo for both disks but then it hangs forever
>> without printing anything else.

> Could you re-run this part with `debug' variable set to `ata'
> ("set debug=ata", then "insmod ata") and see what's the last thing
> printed ?

Ah, I didn't notice before that grub2 only recognizes the PATA drive
and the cd-burner on the PATA controller.  Grub2 stops dumping
info after the cd-burner and never gets to the SATA disk on the
Promise controller.  The Promise controller is built into the mobo
and the BIOS recognizes it and will boot from it, but the ata module
in grub2 will not.  Would this explain why grub2 hangs?

I should mention that I've never installed grub2 because I don't
really want it on my boot record yet.  I build the grub2 image using
./grub-mkimage -d . -o mygrub *.mod (as I read on the wiki) and then
use old grub to load grub2.  I loaded ata.mod by accident because I'm
too lazy to type all of those module names :o)  I certainly don't
mind testing and debugging the ata module, though, if I can be of
any help to you.




