Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SdA0q-00074Z-NM
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2012 20:58:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45714)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SdA0n-00074N-BG
	for grub-devel@gnu.org; Fri, 08 Jun 2012 20:58:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SdA0l-0004jB-P6
	for grub-devel@gnu.org; Fri, 08 Jun 2012 20:58:40 -0400
Received: from qmta01.emeryville.ca.mail.comcast.net ([76.96.30.16]:52029)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SdA0l-0004hG-Ig
	for grub-devel@gnu.org; Fri, 08 Jun 2012 20:58:39 -0400
Received: from omta18.emeryville.ca.mail.comcast.net ([76.96.30.74])
	by qmta01.emeryville.ca.mail.comcast.net with comcast
	id L0Xu1j0021bwxycA10ydoW; Sat, 09 Jun 2012 00:58:37 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([75.70.181.10])
	by omta18.emeryville.ca.mail.comcast.net with comcast
	id L0yc1j00E0DrjNr8e0ycT1; Sat, 09 Jun 2012 00:58:37 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1278)
Subject: Re: grub-efi with latest mac mini
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <4FD25A18.1070207@oxff.net>
Date: Fri, 8 Jun 2012 18:58:35 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <B5D9ABA0-5372-46EB-982C-5991C7E47A59@colorremedies.com>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
	<4FD21A3E.7040901@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
	<CAAgMG9zG+WHDHJnyVSh0Ov7E+ZGeP0zCGt1mjRPado2SkS7FEg@mail.gmail.com>
	<2B404D24-6760-4E33-A174-242BEF55C4F2@colorremedies.com>
	<4FD25A18.1070207@oxff.net>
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
X-List-Received-Date: Sat, 09 Jun 2012 00:58:43 -0000


On Jun 8, 2012, at 2:01 PM, Georg Wicherski wrote:

> On 06/08/2012 08:34 PM, Chris Murphy wrote:
>> d.) The only distributions I know that reliably support EFI booting =
some Mac models is Fedora 17 and Ubuntu 12. But it's hit or miss on =
which models will work and which ones won't.
>=20
> After doing grub manually myself, Debian wheezy works like a charm.

What hardware model? You're absolutely sure it's booting EFI and not =
with the CSM? What happens if you type efibootmgr -v in terminal?

Chris Murphy=

