Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hl8b2-0008DL-GC
	for mharc-grub-devel@gnu.org; Mon, 07 May 2007 15:10:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hl8b0-00087N-7d
	for grub-devel@gnu.org; Mon, 07 May 2007 15:10:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hl8ax-0007xn-DD
	for grub-devel@gnu.org; Mon, 07 May 2007 15:10:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hl8ax-0007x3-1n
	for grub-devel@gnu.org; Mon, 07 May 2007 15:10:03 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hl8Tw-0001eI-D5
	for grub-devel@gnu.org; Mon, 07 May 2007 15:02:48 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Hl8Tu-0000JV-9j
	for grub-devel@gnu.org; Mon, 07 May 2007 21:02:47 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Hl8V6-0006a9-R2
	for grub-devel@gnu.org; Mon, 07 May 2007 21:04:00 +0200
Date: Mon, 7 May 2007 21:04:00 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070507190400.GA23505@aragorn>
References: <200705061558.l46Fw22b030347@correoredir01.dinaserver.com>
	<46859.193.144.12.226.1178548798.squirrel@correo.ensanjose.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <46859.193.144.12.226.1178548798.squirrel@correo.ensanjose.net>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: pretty colors in gfxterm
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
X-List-Received-Date: Mon, 07 May 2007 19:10:06 -0000

On Mon, May 07, 2007 at 04:39:58PM +0200, adrian15 wrote:
> >
> >CDROM support. Not really important since Debian isn't using GRUB for CD
> >boot atm, but it might be an interesting option for lenny.
> >
> >    * 64-bit detection on x86: needed for multi-arch DVDs.
> 
>   In my opinnion Grub2 should be also used for cd boot. To boot from cd I
> mean. This will make Grub2 the live cd standard boot loader and would
> led us to find more bugs that only the ones that appear when you boot
> from a hard disk.
> 
>   As long as I know Grub2 boot from a cd is not being developed yet (see
> http://lists.gnu.org/archive/html/grub-devel/2007-04/msg00053.html )
> 
>   We will have to wait for it or code it. :)

A simpler solution that would be very useful for Debian is to support
building floppy images (seems to be broken atm).  Even if we can't access
the CD, floppy images can be used with El Torito emulation to provide rescue
CD images that give you a grub shell.

Do you have an idea on how to build these floppy images?  The instructions
about concatenating boot.img with core.img don't work here.

Btw, with grub legacy it was possible to generate these images without need
for root privileges.  We need that for grub2 too.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


