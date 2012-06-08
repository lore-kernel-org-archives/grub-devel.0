Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sd4WB-0005bh-Uf
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2012 15:06:43 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40419)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd4W9-0005b8-1J
	for grub-devel@gnu.org; Fri, 08 Jun 2012 15:06:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd4W7-0003tp-CS
	for grub-devel@gnu.org; Fri, 08 Jun 2012 15:06:40 -0400
Received: from qmta01.emeryville.ca.mail.comcast.net ([76.96.30.16]:38981)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd4W7-0003ta-21
	for grub-devel@gnu.org; Fri, 08 Jun 2012 15:06:39 -0400
Received: from omta15.emeryville.ca.mail.comcast.net ([76.96.30.71])
	by qmta01.emeryville.ca.mail.comcast.net with comcast
	id Kuyf1j0051Y3wxoA1v6cgh; Fri, 08 Jun 2012 19:06:36 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([75.70.181.10])
	by omta15.emeryville.ca.mail.comcast.net with comcast
	id Kv6b1j0010DrjNr8bv6bAq; Fri, 08 Jun 2012 19:06:36 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1278)
Subject: Re: grub-efi with latest mac mini
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <alpine.GSO.2.00.1206081156590.2466@oretfbsg>
Date: Fri, 8 Jun 2012 13:06:34 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <CB536B6B-400A-4582-92C5-893C9483A696@colorremedies.com>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
	<4FD21A3E.7040901@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
	<CAAgMG9zG+WHDHJnyVSh0Ov7E+ZGeP0zCGt1mjRPado2SkS7FEg@mail.gmail.com>
	<2B404D24-6760-4E33-A174-242BEF55C4F2@colorremedies.com>
	<4FD24966.4030202@gmail.com>
	<alpine.GSO.2.00.1206081156590.2466@oretfbsg>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1278)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.16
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
X-List-Received-Date: Fri, 08 Jun 2012 19:06:42 -0000


On Jun 8, 2012, at 12:57 PM, Seth Goldberg wrote:

>=20
>> You mix again 2 things: you can boot in BIOS mode (CSM) on pure GPT =
as
>> well. Windows is an exception since Microsoft pretends that possible =
is
>> impossible.
>=20
>  Unless you have a stupid BIOS that doesn't boot from the disk if your =
DOS partition table has no entries (i.e. the GPT PMBR) marked active.

If the MBR contains two entries, and the PMBR is the entry with active =
flag set, Apple's CSM will not activate.

Only MBR entries 2, 3 or 4 can be activated to cause the CSM to =
activate.


Chris Murphy=

