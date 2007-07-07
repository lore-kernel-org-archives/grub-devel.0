Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I7FRV-0004vZ-DX
	for mharc-grub-devel@gnu.org; Sat, 07 Jul 2007 14:55:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I7FRT-0004v1-Lk
	for grub-devel@gnu.org; Sat, 07 Jul 2007 14:55:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I7FRR-0004up-7H
	for grub-devel@gnu.org; Sat, 07 Jul 2007 14:55:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I7FRR-0004um-44
	for grub-devel@gnu.org; Sat, 07 Jul 2007 14:55:37 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I7FRQ-0006fy-Mu
	for grub-devel@gnu.org; Sat, 07 Jul 2007 14:55:36 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I7FRN-00066o-6Q
	for grub-devel@gnu.org; Sat, 07 Jul 2007 20:55:35 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I7FT2-0004o6-0E
	for grub-devel@gnu.org; Sat, 07 Jul 2007 20:57:16 +0200
Date: Sat, 7 Jul 2007 20:57:15 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070707185715.GA18381@aragorn>
References: <8c0c43de0706261836j84bdc88q59d166036741e3f5@mail.gmail.com>
	<8c0c43de0706280704v2481f636kcec12debeafbbf55@mail.gmail.com>
	<8c0c43de0707032014k645ccb3ftfe9ab40637798481@mail.gmail.com>
	<20070704194752.GP17746@greenwood>
	<8c0c43de0707041314s55512959r99a6d1c0dcbe3776@mail.gmail.com>
	<8c0c43de0707041710i1096d438k4a75dd7613d0b0f8@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8c0c43de0707041710i1096d438k4a75dd7613d0b0f8@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: CD-ROM booting staus update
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
X-List-Received-Date: Sat, 07 Jul 2007 18:55:39 -0000

On Wed, Jul 04, 2007 at 08:10:29PM -0400, Alex Roman wrote:
> On 04/07/07, Alex Roman <alex.roman@gmail.com> wrote:
> >On 04/07/07, Uwe Hermann <uwe@hermann-uwe.de> wrote:
> >> On Tue, Jul 03, 2007 at 11:14:40PM -0400, Alex Roman wrote:
> >That will be the second stage of my Summer of Code project... Provided
> >people have no objections against my patch, and all is well, I will
> >soon start working on an ATA driver that will allow directly reading
> >from a CD-ROM drive.
> 
> Bear in mind, though, that current CD-ROM boot sectors (e.g. ISOLINUX)
> rely on Int 13h calls to continue the boot process. This means that,
> even though writing an ATA driver will allow GRUB to boot a CD on a
> platform which doesn't provide legacy interrupts, the loaded boot
> sector won't work properly after being booted.
> 
> A possible solution to this is to write a rudimentary Int 13h handler
> which will make use of the ATA driver...

Since we're on free software, we can do better.  Instead of sticking to an
obsolete interface, we can define our own in both sides.  E.g. define how
a CD layout has to be to be bootable by BIOS-less GRUB.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


