Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sd41S-0007fR-3H
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2012 14:34:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51725)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd41P-0007eY-TI
	for grub-devel@gnu.org; Fri, 08 Jun 2012 14:34:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd41N-0005eJ-Np
	for grub-devel@gnu.org; Fri, 08 Jun 2012 14:34:55 -0400
Received: from qmta11.emeryville.ca.mail.comcast.net ([76.96.27.211]:58550)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd41N-0005eE-Ej
	for grub-devel@gnu.org; Fri, 08 Jun 2012 14:34:53 -0400
Received: from omta10.emeryville.ca.mail.comcast.net ([76.96.30.28])
	by qmta11.emeryville.ca.mail.comcast.net with comcast
	id Ktt01j0020cQ2SLABuapDT; Fri, 08 Jun 2012 18:34:49 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([75.70.181.10])
	by omta10.emeryville.ca.mail.comcast.net with comcast
	id Kuao1j01C0DrjNr8Wuapra; Fri, 08 Jun 2012 18:34:49 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1278)
Subject: Re: grub-efi with latest mac mini
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAAgMG9zG+WHDHJnyVSh0Ov7E+ZGeP0zCGt1mjRPado2SkS7FEg@mail.gmail.com>
Date: Fri, 8 Jun 2012 12:34:48 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <2B404D24-6760-4E33-A174-242BEF55C4F2@colorremedies.com>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
	<4FD21A3E.7040901@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
	<CAAgMG9zG+WHDHJnyVSh0Ov7E+ZGeP0zCGt1mjRPado2SkS7FEg@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1278)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.27.211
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
X-List-Received-Date: Fri, 08 Jun 2012 18:34:57 -0000

a.) Mac Mini's EFI implementation can use either MBR or GPT schemes for =
booting.

b.) If this is a dual boot situation, Mac OS X is EFI only, effectively =
requires GPT and an EFI System partition. Your particular Linux =
distribution support of Apple's unique EFI, which is not UEFI, =
determines whether you will boot Linux or Windows or whatever you're =
booting, either in EFI mode, or CSM (BIOS emulation) mode.

c.) If CSM is required for the foreign OS, and this particular Mac mini, =
then GRUB2 EFI is inapplicable. You'd use GRUB2. And it necessarily =
means the nasty situation of hybrid MBR (disk appears to be MBR to the =
foreign OS, and appears to be GPT to Mac OS).

d.) The only distributions I know that reliably support EFI booting some =
Mac models is Fedora 17 and Ubuntu 12. But it's hit or miss on which =
models will work and which ones won't.


Chris Murphy=

