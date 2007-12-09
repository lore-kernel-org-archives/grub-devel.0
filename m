Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J1KEO-0001wv-KF
	for mharc-grub-devel@gnu.org; Sun, 09 Dec 2007 06:21:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J1KEM-0001vw-RE
	for grub-devel@gnu.org; Sun, 09 Dec 2007 06:21:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J1KEL-0001tP-75
	for grub-devel@gnu.org; Sun, 09 Dec 2007 06:21:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J1KEL-0001tF-4X
	for grub-devel@gnu.org; Sun, 09 Dec 2007 06:21:53 -0500
Received: from bigbox.boeglin.org ([88.191.20.48])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@boeglin.org>) id 1J1KEK-0001qr-UJ
	for grub-devel@gnu.org; Sun, 09 Dec 2007 06:21:53 -0500
Received: by bigbox.boeglin.org (Postfix, from userid 1000)
	id F13699407B; Sun,  9 Dec 2007 12:21:50 +0100 (CET)
Date: Sun, 9 Dec 2007 12:21:50 +0100
From: Alexandre Boeglin <alex@boeglin.org>
To: grub-devel@gnu.org
Message-ID: <20071209112150.GB30336@boeglin.org>
References: <2ed765c35bb7a3e57d19e67c0ee96cce@boeglin.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <2ed765c35bb7a3e57d19e67c0ee96cce@boeglin.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Additional EFI definitions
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
X-List-Received-Date: Sun, 09 Dec 2007 11:21:55 -0000

Le Sat, Dec 01, 2007 at 03:33:46PM +0100, Alexandre Boeglin a =E9crit :
> Then, chainloading to a legacy bios bootloader should be as easy as cal=
ling
> the legacy_boot function form the legacy bios protocol. This is what I'=
ll
> try now ...

Well, the good news is that I can now boot a legacy bootloader from grub2=
-efi.

The not so good news are:
- I still cannot choose which device I boot from :-/ (I think I'll have t=
o
  modify the BBS table priorities to do so, though the CSM specification =
isn't
  very clear about this, but it seems that it's what the BootCamp applica=
tion
  does)
- the disk controller is still put back in IDE mode (whereas it's in AHCI=
 mode
  when the machine boots, and stays in AHCI mode when booting a EFI OS, s=
o I
  guesss one of the CSM drivers is responsible for it)


Alex


