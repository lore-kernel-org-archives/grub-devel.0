Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sd4Qu-00051g-78
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2012 15:01:16 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52322)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd4Qr-00050s-D7
	for grub-devel@gnu.org; Fri, 08 Jun 2012 15:01:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd4Qp-0002ek-Iv
	for grub-devel@gnu.org; Fri, 08 Jun 2012 15:01:12 -0400
Received: from qmta06.emeryville.ca.mail.comcast.net ([76.96.30.56]:53282)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Sd4Qp-0002eb-9a
	for grub-devel@gnu.org; Fri, 08 Jun 2012 15:01:11 -0400
Received: from omta15.emeryville.ca.mail.comcast.net ([76.96.30.71])
	by qmta06.emeryville.ca.mail.comcast.net with comcast
	id Kuwy1j0031Y3wxoA6v19eG; Fri, 08 Jun 2012 19:01:09 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([75.70.181.10])
	by omta15.emeryville.ca.mail.comcast.net with comcast
	id Kv171j00n0DrjNr8bv18sR; Fri, 08 Jun 2012 19:01:09 +0000
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1278)
Subject: Re: grub-efi with latest mac mini
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <4FD24966.4030202@gmail.com>
Date: Fri, 8 Jun 2012 13:01:07 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <BA8B45CB-512C-427F-869E-3C14F637FCA9@colorremedies.com>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
	<4FD21A3E.7040901@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
	<CAAgMG9zG+WHDHJnyVSh0Ov7E+ZGeP0zCGt1mjRPado2SkS7FEg@mail.gmail.com>
	<2B404D24-6760-4E33-A174-242BEF55C4F2@colorremedies.com>
	<4FD24966.4030202@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1278)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.56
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
X-List-Received-Date: Fri, 08 Jun 2012 19:01:14 -0000


On Jun 8, 2012, at 12:50 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:

> On 08.06.2012 20:34, Chris Murphy wrote:
>=20
>> a.) Mac Mini's EFI implementation can use either MBR or GPT schemes =
for booting.
>>=20
>> b.) If this is a dual boot situation, Mac OS X is EFI only, =
effectively requires GPT and an EFI System partition. Your particular =
Linux distribution support of Apple's unique EFI, which is not UEFI, =
determines whether you will boot Linux or Windows or whatever you're =
booting, either in EFI mode, or CSM (BIOS emulation) mode.
>>=20
>=20
> Wrong. EFI doesn't require GPT or other round.

I never said it did.

> Mac OS X installer will
> refuse to install on GPT but if you force it, Mac OS X will be able to
> boot alright.

As I said, in effect, Mac OS X is EFI only and requires GPT. The number =
of people who will either hack the installer, or convert from GPT to MBR =
or APM is perhaps in the dozens,  or <0.1% of Apple hardware owners.


> Also Mac OS doesn't use EFI system partition other than
> for firmware updates.

Unclear. All Apple computers with Mac OS X running, have an identical =
Firmware.scap file installed to the EFI System partition. The file is =
placed there after system installation, but before software updates, and =
without user permission - unlike firmware updates. I don't know what it =
is used for.

In any event, present usage of this partition type isn't an indicator of =
future usage. At any time Apple could start using it, e.g. with Boot =
Camp to support Windows 8 EFI booting.

> You mix again 2 things: you can boot in BIOS mode (CSM) on pure GPT as
> well. Windows is an exception since Microsoft pretends that possible =
is
> impossible.

False. Apple's CSM will not activate unless the following three things =
are true:

1. MBR is present, with more than one entry.
2. At least one MBR entry must have the active flag set.
3. The first 440 bytes of the MBR can't be zeros. i.e. there needs to be =
something that looks like a boot loader might be present.

If any one of those three things is not true, the CSM will not activate =
on any of the 1/2 dozen hardware models I've tested this on. It appears =
to be by design.


Chris Murphy=

