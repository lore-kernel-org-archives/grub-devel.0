Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5BgL-0003dj-LK
	for mharc-grub-devel@gnu.org; Sat, 07 Jun 2008 23:35:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5BgJ-0003cT-Rc
	for grub-devel@gnu.org; Sat, 07 Jun 2008 23:34:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5BgG-0003ZY-1R
	for grub-devel@gnu.org; Sat, 07 Jun 2008 23:34:57 -0400
Received: from [199.232.76.173] (port=57502 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5BgF-0003ZG-OW
	for grub-devel@gnu.org; Sat, 07 Jun 2008 23:34:55 -0400
Received: from c60.cesmail.net ([216.154.195.49]:7253)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K5Bg2-0001Vs-UD
	for grub-devel@gnu.org; Sat, 07 Jun 2008 23:34:55 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 07 Jun 2008 23:34:41 -0400
Received: from [192.168.1.46] (pool-71-185-129-251.phlapa.east.verizon.net
	[71.185.129.251])
	by relay.cesmail.net (Postfix) with ESMTP id 92050619058
	for <grub-devel@gnu.org>; Sat,  7 Jun 2008 23:34:41 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1470.88.146.1.38.1212817466.squirrel@drak.ucw.cz>
References: <ca0f59980805301327w7a5aa4c3n2b15777a15ef9032@mail.gmail.com>
	<20080531101042.GF6619@thorin>
	<ca0f59980805310354m4d40cd0rc0ea248cb13babb9@mail.gmail.com>
	<20080531113901.GA20946@thorin>
	<ca0f59980805310509r1c066583ra5c6e71c795e8f58@mail.gmail.com>
	<ca0f59980805310809p45b3b99fy5d4b6bd585287c83@mail.gmail.com>
	<20080603210925.GA10712@thorin>
	<ca0f59980806032049i6ae386c0p33d82f793626d147@mail.gmail.com>
	<20080606164300.GA14910@thorin>
	<ca0f59980806061022s336d0b90ie4a4643c3cb66dc0@mail.gmail.com>
	<20080606233131.GA7956@thorin>
	<1470.88.146.1.38.1212817466.squirrel@drak.ucw.cz>
Content-Type: text/plain; charset=iso-8859-2
Date: Sat, 07 Jun 2008 23:34:39 -0400
Message-Id: <1212896079.3071.45.camel@rd>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] ntfs UUIDs (Re: UUID-based boot (Re: [PATCH] 
	Environment block support for grub2))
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
X-List-Received-Date: Sun, 08 Jun 2008 03:35:00 -0000

On Sat, 2008-06-07 at 07:44 +0200, Tomá¹ Ebenlendr wrote:
> Dne 7 Èerven 2008, 01:31, Robert Millan napsal(a):
> > This patch adds the 64-bit serial number as UUID.  But I'm not sure what
> > is the "standard" method to stringify this number.  Apparently, Windows
> > only prints half of it in the dir command.
> 
> That seems to me as some backward (pronounce: awkward) compatibility of
> M$ Volume ID. Volume ID in M$ windows is (as you say) 'xxxx-xxxx' two
> 16 bit hexadecimal numbers. And all programs I tested report the number
> this way. So if we want user to enter these numbers manually we should
> ignore the remaining four bits. Alternatively we can provide utility that
> prints out whole serial number.

I suggest that you check udev sources:
http://www.us.kernel.org/pub/linux/utils/kernel/hotplug/

It calculates UUID for many filesystems (see extras/lib/volime_id/lib).
It would be nice to stay compatible with udev.

-- 
Regards,
Pavel Roskin


