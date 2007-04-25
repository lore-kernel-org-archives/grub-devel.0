Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HgZXI-0004Pc-GI
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2007 00:55:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HgZXF-0004PX-TV
	for grub-devel@gnu.org; Wed, 25 Apr 2007 00:55:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HgZXE-0004PK-EW
	for grub-devel@gnu.org; Wed, 25 Apr 2007 00:55:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HgZXE-0004PH-7T
	for grub-devel@gnu.org; Wed, 25 Apr 2007 00:55:20 -0400
Received: from wr-out-0506.google.com ([64.233.184.239])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HgZRd-00025R-IA
	for grub-devel@gnu.org; Wed, 25 Apr 2007 00:49:33 -0400
Received: by wr-out-0506.google.com with SMTP id i23so101803wra
	for <grub-devel@gnu.org>; Tue, 24 Apr 2007 21:49:32 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=VmmW0M4NencUfu3V69KlHoYR1S0bzed9kmxbWo2OBwH+A6UNm98k7gS6hTiTOq/IgUhBOUPkXDUGlb1wKZwyZR25oITw54zns/ehB/Ajud6H0MWwXNNmv2RXesNq/bHudgvi/ZgatGkuiXd7L/EW+IX4zt6jbkD7RoXa8EGhMes=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=AVNjfcEz+2bPnLK+H7PSo6sUiEY7OEZRgHcZwFQDvN6B7tF/IwvtmpUfQ5dK7/We6Fczs77oRzonHNmo4o3Qnlti+pBzkKS2MsQRJ7AZid+MPdCn6JYNeBiA4b3wfda0YG7SOHRv1J/oAQOs/cuCTB+ElxM0HdBZXLRZ81bftjc=
Received: by 10.78.181.13 with SMTP id d13mr67047huf.1177476571286;
	Tue, 24 Apr 2007 21:49:31 -0700 (PDT)
Received: by 10.78.197.6 with HTTP; Tue, 24 Apr 2007 21:49:31 -0700 (PDT)
Message-ID: <8c0c43de0704242149m4721854bo8f221346aa65111a@mail.gmail.com>
Date: Wed, 25 Apr 2007 00:49:31 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <462E633A.1030802@aon.at>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0704210717q3e2cc21wfb2e4c4a23d049be@mail.gmail.com>
	<462E633A.1030802@aon.at>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: My Summer of Code Project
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
X-List-Received-Date: Wed, 25 Apr 2007 04:55:22 -0000

Interesting piece of code... Yet another example of showing how to
implement an ATA/IDE controller driver :)

Right now I'm pondering whether it is worth implementing a BIOS calls
CDROM boot support, or whether I should just go right ahead and do it
all with the ATA controller.

I'm not sure how IDE controllers work on PPC, since I've unfortunately
never used the architecture...

Technically, if the ATA/IDE driver is there, implementing the ATAPI
command set to "talk" to the CDROM and interpreting the El-Torito spec
shouldn't be that hard.

If CD-ROM drives are ATAPI on all platforms (where they use ATA), and
the ATA code is there, the ATAPI and El Torito layer should stay
cross-platform. The interesting bit will be making it so that
"plugging in" a SCSI driver will require the least amount of code
change.

Anyways, I'm kind of rambling for now... Until the official "code
start" day I'll do some more reading and investigating how it would be
best to tie the code into GRUB2 to give the most elegant solution.


Cheers,
Alex

On 24/04/07, Devils-Hawk <devilshawk@aon.at> wrote:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA512
>
> You should probably have a look at http://www.linuxbios.org/FILO maybe
> you can salvage something. FILO supports booting from ElTorito bootable
> CD media, uses 32-bit mode, and it is free of bios calls. Unfortunately
> its x86 only, although some work has been done to get it running on PPC.
>
> regards DevH
>
> Alex Roman wrote:
> > Hello list,
> >
> > My name is Alex Roman and I have been selected as a Summer of Code
> > student for the GRUB2 project. I thought I'd introduce myself and my
> > project. I am a second year student at the University of Waterloo
> > (just finished 2A, first term of second year). I have experience
> > developing in low-level environments in C and assembly.
> >
> > Now about my project. I will be adding CD-ROM booting functionality to
> > GRUB2. The first stage of the project will attempt to use BIOS calls
> > to achieve this functionality (which is, of course, dependent on the
> > BIOS's capabilities, standards compliance, etc.). The second stage
> > will involve writing a complete ATA/ATAPI driver which would bypass
> > the BIOS completely, thus allowing it to work on virtually any system
> > out there.
> >
> > Unfortunately I only have access to ATAPI CD-ROM drives, so I won't be
> > able to work on SCSI and/or USB, however I will try to separate the
> > system to load the boot image from the driver itself as much as
> > possible so that future driver developments for SCSI and USB will just
> > be sort of drop-in replacements.
> >
> > So, just thought I'd talk a bit about what I'll be doing...
> >
> > Thank you for your attention and time. I'm sure I'll have lots of
> > questions in the months to come. :)
> >
>
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v1.4.6 (GNU/Linux)
>
> iD8DBQFGLmM6CbmO6P7mspMRCkGqAJ9I6u7BlaiHWjJ1T5qBrwuQ3wyy0QCbBE+Q
> QsyJ7MVm3zNEfmA8LuVqcGE=
> =L3H4
> -----END PGP SIGNATURE-----
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Alex Roman <alex.roman@gmail.com>


