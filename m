Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SoNRS-0004v1-Ff
	for mharc-grub-devel@gnu.org; Mon, 09 Jul 2012 19:32:34 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42765)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SoNRP-0004uZ-BK
	for grub-devel@gnu.org; Mon, 09 Jul 2012 19:32:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SoNRN-0005pF-MS
	for grub-devel@gnu.org; Mon, 09 Jul 2012 19:32:30 -0400
Received: from qmta03.emeryville.ca.mail.comcast.net ([76.96.30.32]:53717)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SoNRN-0005p7-DP
	for grub-devel@gnu.org; Mon, 09 Jul 2012 19:32:29 -0400
Received: from omta22.emeryville.ca.mail.comcast.net ([76.96.30.89])
	by qmta03.emeryville.ca.mail.comcast.net with comcast
	id YGeP1j0071vN32cA3PYREm; Mon, 09 Jul 2012 23:32:25 +0000
Received: from [192.168.1.145] ([75.70.181.10])
	by omta22.emeryville.ca.mail.comcast.net with comcast
	id YPYP1j00k0DrjNr8iPYQCh; Mon, 09 Jul 2012 23:32:24 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1278)
Subject: Re: Secure Boot. Why don't you take the wind out of their sails?
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <1341873508.37363.YahooMailNeo@web171405.mail.ir2.yahoo.com>
Date: Mon, 9 Jul 2012 17:32:23 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <B7C5D0B8-DBC5-4E86-8042-B580BF50E9B7@colorremedies.com>
References: <1341873508.37363.YahooMailNeo@web171405.mail.ir2.yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Graham Cunnington <geecee4u5@yahoo.co.uk>
X-Mailer: Apple Mail (2.1278)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.32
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
X-List-Received-Date: Mon, 09 Jul 2012 23:32:32 -0000


On Jul 9, 2012, at 4:38 PM, Graham Cunnington wrote:

>=20
> "You can password-protect Grub.  This will secure it against malware =
and anybody taking over your computer."

Because it's an untrue statement.

It is not the same thing as key-signing a boot loader. While GRUB2's =
UI's can be protected, I can easily cause grub.efi to be replaced with =
some other bootloader which happens to be malware, or replace the kernel =
a password protected GRUB2 is set to load with a kernel that contains =
malware.

> e then we already have Secure Boot and the administrators of companies =
and home computers will have protected their computers and the Microsoft =
initiative becomes unnecessary, at least for Secure Boot (Secure Bios is =
another matter and another battle).

There is no meaning to secure BIOS. And what you're describing GRUB2 do =
in lieu of Secure Boot doesn't prevent any of the problems/concerns =
Secure Boot is supposed to solve. That there are significant negative =
concerns for how OEM's are going to implement Secure Boot, this is not a =
compelling argument against Secure Boot or against the real threat of =
pre-boot malware.

Your complaint is with OEMs way more than Microsoft, and way more than =
GNU GRUB2.


Chris Murphy=

