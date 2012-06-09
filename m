Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sd9zH-0006hM-EO
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2012 20:57:07 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45277)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd9zE-0006gp-Vy
	for grub-devel@gnu.org; Fri, 08 Jun 2012 20:57:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd9zD-0004QG-BG
	for grub-devel@gnu.org; Fri, 08 Jun 2012 20:57:04 -0400
Received: from qmta02.emeryville.ca.mail.comcast.net ([76.96.30.24]:43953)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd9zD-0004Q5-1d
	for grub-devel@gnu.org; Fri, 08 Jun 2012 20:57:03 -0400
Received: from omta03.emeryville.ca.mail.comcast.net ([76.96.30.27])
	by qmta02.emeryville.ca.mail.comcast.net with comcast
	id L0wM1j0050b6N64A20x0rz; Sat, 09 Jun 2012 00:57:00 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([75.70.181.10])
	by omta03.emeryville.ca.mail.comcast.net with comcast
	id L0wz1j0040DrjNr8P0wzEs; Sat, 09 Jun 2012 00:57:00 +0000
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1278)
Subject: Re: grub-efi with latest mac mini
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <4FD24FFB.6060304@gmail.com>
Date: Fri, 8 Jun 2012 18:56:58 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <73F628D3-A138-48BF-ADDF-7F30CFB553C9@colorremedies.com>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
	<4FD21A3E.7040901@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
	<CAAgMG9zG+WHDHJnyVSh0Ov7E+ZGeP0zCGt1mjRPado2SkS7FEg@mail.gmail.com>
	<2B404D24-6760-4E33-A174-242BEF55C4F2@colorremedies.com>
	<4FD24966.4030202@gmail.com>
	<BA8B45CB-512C-427F-869E-3C14F637FCA9@colorremedies.com>
	<4FD24FFB.6060304@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1278)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.24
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
X-List-Received-Date: Sat, 09 Jun 2012 00:57:06 -0000


On Jun 8, 2012, at 1:18 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:

> It doesn't mean that it's forced, more of unpopular.

It's forced if you want firmware updates.


>=20
>>=20
>>> Also Mac OS doesn't use EFI system partition other than
>>> for firmware updates.
>>=20
>> Unclear. All Apple computers with Mac OS X running, have an identical =
Firmware.scap file installed to the EFI System partition.
>=20
> Ok, idk what this file is for.

I'm thinking it's CSM related because it contains references to BIOS.


>=20
>>> You mix again 2 things: you can boot in BIOS mode (CSM) on pure GPT =
as
>>> well. Windows is an exception since Microsoft pretends that possible =
is
>>> impossible.
>>=20
>> False. Apple's CSM will not activate unless the following three =
things are true:
>=20
> Have you tried to forcibly activate it with appleloader GRUB command?

You mean from GRUB2-EFI? No. If you mean GRUB2 (for BIOS), I get nowhere =
near GRUB if any of those three things are not true. Apple's EFI simply =
fails to see the disk as valid for anything other than Mac OS X, or =
totally invalid if there is no Mac OS X.

It seems the sequence is Apple's EFI scans the disk for those three =
things, and only then activates the CSM, which then executes the first =
440 bytes of the MBR. I don't know if the CSM has a dependency on an =
active flag or not, or if it just blindly executes those 440 bytes.

Chris Murphy=

