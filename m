Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J2BkE-00013C-5l
	for mharc-grub-devel@gnu.org; Tue, 11 Dec 2007 15:30:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J2BkC-00012j-95
	for grub-devel@gnu.org; Tue, 11 Dec 2007 15:30:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J2BkB-00012W-QI
	for grub-devel@gnu.org; Tue, 11 Dec 2007 15:30:19 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J2BkB-00012T-LF
	for grub-devel@gnu.org; Tue, 11 Dec 2007 15:30:19 -0500
Received: from bigbox.boeglin.org ([88.191.20.48])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@boeglin.org>) id 1J2BkB-0008Q6-Dj
	for grub-devel@gnu.org; Tue, 11 Dec 2007 15:30:19 -0500
Received: by bigbox.boeglin.org (Postfix, from userid 1000)
	id 7B1D09407B; Tue, 11 Dec 2007 21:30:15 +0100 (CET)
Date: Tue, 11 Dec 2007 21:30:15 +0100
From: Alexandre Boeglin <alex@boeglin.org>
To: grub-devel@gnu.org
Message-ID: <20071211203015.GB28991@boeglin.org>
References: <2ed765c35bb7a3e57d19e67c0ee96cce@boeglin.org>
	<20071209112150.GB30336@boeglin.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20071209112150.GB30336@boeglin.org>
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
X-List-Received-Date: Tue, 11 Dec 2007 20:30:20 -0000

Le Sun, Dec 09, 2007 at 12:21:50PM +0100, Alexandre Boeglin a =E9crit :
> - the disk controller is still put back in IDE mode (whereas it's in AH=
CI mode
>   when the machine boots, and stays in AHCI mode when booting a EFI OS,=
 so I
>   guesss one of the CSM drivers is responsible for it)

Actually, this sounds logical: to be able to boot, the legacy bios needs =
a
option rom that registers itself in the bios boot specification or hooks =
some
interrupts ...

And the Apple firmwares do not contain such option roms.

I wonder how (in)acceptable it is to get those option roms from a bois up=
date
of a motherboard using the same chipset (not redistributing them, of cour=
se).

Do you think it is worth asking Intel about it ? As peole who might be
interrested in this already own the hardware, and the EFI software, I don=
't
really see how it could be bad for them to give us the BIOS software. But
maybe I'm just being too naive ...

And this doesn't even add new features, as the Linux driver, for instance=
,
currently switches the controller back to AHCI mode when initializing its=
elf.
And to get the same in Windows, I just used grub-legacy and modified it t=
o
write to the PCI config register before chainloading. It would just be a =
lot
nicer to have everything done in a single EFI loader.


Alex


