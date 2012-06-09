Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SdPzG-0001mm-L3
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2012 14:02:10 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45941)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SdPzE-0001l6-9P
	for grub-devel@gnu.org; Sat, 09 Jun 2012 14:02:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SdPzC-0000eA-JO
	for grub-devel@gnu.org; Sat, 09 Jun 2012 14:02:07 -0400
Received: from qmta12.emeryville.ca.mail.comcast.net ([76.96.27.227]:35041)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SdPzC-0000du-At
	for grub-devel@gnu.org; Sat, 09 Jun 2012 14:02:06 -0400
Received: from omta15.emeryville.ca.mail.comcast.net ([76.96.30.71])
	by qmta12.emeryville.ca.mail.comcast.net with comcast
	id LHqz1j0031Y3wxoACJ23Qc; Sat, 09 Jun 2012 18:02:03 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([75.70.181.10])
	by omta15.emeryville.ca.mail.comcast.net with comcast
	id LJ221j00E0DrjNr8bJ233c; Sat, 09 Jun 2012 18:02:03 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1278)
Subject: Re: grub-efi with latest mac mini
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <4FD33C9D.1000503@oxff.net>
Date: Sat, 9 Jun 2012 12:02:04 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <B26CC082-136F-409F-B094-154E58FC6C03@colorremedies.com>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
	<4FD21A3E.7040901@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
	<CAAgMG9zG+WHDHJnyVSh0Ov7E+ZGeP0zCGt1mjRPado2SkS7FEg@mail.gmail.com>
	<2B404D24-6760-4E33-A174-242BEF55C4F2@colorremedies.com>
	<4FD25A18.1070207@oxff.net>
	<B5D9ABA0-5372-46EB-982C-5991C7E47A59@colorremedies.com>
	<4FD33C9D.1000503@oxff.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1278)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.27.227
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
X-List-Received-Date: Sat, 09 Jun 2012 18:02:09 -0000


On Jun 9, 2012, at 6:07 AM, Georg Wicherski wrote:

> On 06/09/2012 02:58 AM, Chris Murphy wrote:
>> What hardware model? You're absolutely sure it's booting EFI and not =
with the CSM?
>=20
> Yes, I've only installed the grub EFI binary on the EFI FAT boot =
partition.
>=20
>> What happens if you type efibootmgr -v in terminal?
>=20
> Don't have such a binary, what is that supposed to be part of?

That is what sets NVRAM content used for EFI booting. If you don't have =
it, I'm skeptical that this is an EFI installation.

What do you get from:

dmesg | grep -i efi

and/or

ls -l /sys/firmware


Chris Murphy=

