Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J9TaJ-0002cW-BL
	for mharc-grub-devel@gnu.org; Mon, 31 Dec 2007 17:58:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J9TaH-0002cI-ON
	for grub-devel@gnu.org; Mon, 31 Dec 2007 17:58:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J9TaG-0002bu-LI
	for grub-devel@gnu.org; Mon, 31 Dec 2007 17:58:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J9TaG-0002br-FD
	for grub-devel@gnu.org; Mon, 31 Dec 2007 17:58:12 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J9TaG-0001si-6U
	for grub-devel@gnu.org; Mon, 31 Dec 2007 17:58:12 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 31 Dec 2007 17:58:11 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 462DC618FE1
	for <grub-devel@gnu.org>; Mon, 31 Dec 2007 17:58:11 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20071231140439.GC17781@thorin>
References: <20071231031229.1ilqcnpcwkc0oww8@webmail.spamcop.net>
	<20071231140439.GC17781@thorin>
Content-Type: text/plain
Date: Mon, 31 Dec 2007 17:58:10 -0500
Message-Id: <1199141890.7332.20.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 (2.12.2-2.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Testing on PowerMac G4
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
X-List-Received-Date: Mon, 31 Dec 2007 22:58:14 -0000


On Mon, 2007-12-31 at 15:04 +0100, Robert Millan wrote:
> On Mon, Dec 31, 2007 at 03:12:29AM -0500, Pavel Roskin wrote:
> > Hello!
> > 
> > I have tried the current GRUB on a PowerMac G4 running Fedora 8.
> > 
> > If I follow the instructions at  
> > http://grub.enbug.org/TestingOnPowerPC, I cannot load grubof.modules.   
> > If I do it directly from openfirmware, I get "CLAIM failed" message.
> 
> Known problem.  I fixed this for Efika, but for some reason my fix didn't work
> for PowerMac.  Anyway, first of all I'd verify that if you revert to CVS
> version before this commit:
> 
>   2007-02-21  Hollis Blanchard  <hollis@penguinppc.org>
> 
>   (both of them, actually)
> 
> it works again.

Yes, it's working.  If doesn't load grub.cfg by default, but if I load
it with "configfile", I can boot Linux from the menu!

Sorry, I had to switch to a G3 machine in the meantime, and I didn't
have a chance to test the current code on G3 system yet.  "CLAIM failed"
was on G4.

-- 
Regards,
Pavel Roskin


