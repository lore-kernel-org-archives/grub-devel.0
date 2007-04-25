Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HgiS1-0007Xx-KI
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2007 10:26:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HgiS0-0007Xq-3i
	for grub-devel@gnu.org; Wed, 25 Apr 2007 10:26:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HgiRy-0007Xe-Ia
	for grub-devel@gnu.org; Wed, 25 Apr 2007 10:26:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HgiRy-0007Xb-CO
	for grub-devel@gnu.org; Wed, 25 Apr 2007 10:26:30 -0400
Received: from wr-out-0506.google.com ([64.233.184.230])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HgiMK-0005R7-NZ
	for grub-devel@gnu.org; Wed, 25 Apr 2007 10:20:40 -0400
Received: by wr-out-0506.google.com with SMTP id i23so247221wra
	for <grub-devel@gnu.org>; Wed, 25 Apr 2007 07:20:39 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=o0ZClkc16uITehrdWOEqy30R0KPhtOLOIEGoOYONaNJuJVvCIIwtPmKT3bT8avbz4DgYcxC+MElaEqLmj12MCEIWk6wvIIE/OquaQZE37PilzI/np926tU9j49wiv/Skat4g1gkhDsXw3lrDjFFXQl+ferYLBMsBFUXBDMgBn3Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=HP1GgHCxuq1hAFQZvUGsKJ+khb/rP1YSAfy/o7hHOsedDGLGi+yfxcq7utRo3P+yqBY7eWWXxeIwGPxYophwJpgR3GrYpG9D4r6kZIY61I0vm/eF9UzSOkpi/kIBQTwneFcQbDL/B7+wdrHrgq/ykaFIHnjkviTlnwBu445EAc8=
Received: by 10.78.171.13 with SMTP id t13mr175866hue.1177510828626;
	Wed, 25 Apr 2007 07:20:28 -0700 (PDT)
Received: by 10.78.197.6 with HTTP; Wed, 25 Apr 2007 07:20:28 -0700 (PDT)
Message-ID: <8c0c43de0704250720gae07358ucecec588002feac2@mail.gmail.com>
Date: Wed, 25 Apr 2007 10:20:28 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <871wi86216.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0704210717q3e2cc21wfb2e4c4a23d049be@mail.gmail.com>
	<462E633A.1030802@aon.at>
	<8c0c43de0704242149m4721854bo8f221346aa65111a@mail.gmail.com>
	<871wi86216.fsf@xs4all.nl>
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
X-List-Received-Date: Wed, 25 Apr 2007 14:26:32 -0000

On 25/04/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> "Alex Roman" <alex.roman@gmail.com> writes:
>
> Hi Alex,
>
> Please don't top quote, it is confusing ;-).
GMail is doing it... Sorry :(
>
> > Interesting piece of code... Yet another example of showing how to
> > implement an ATA/IDE controller driver :)
>
> Yeah.
>
> btw, do you know http://www.osdever.net?

The site looks familiar, I think I've been there before sometime... It
looks interesting, thank you for the link!

>
> If you are looking for even more information, I could have a look at
> which books about this subject I can recommend.

IIRC someone was saying that GSoC students will get an O'Reilly Safari
books account. If that's so, hopefully books there will be useful.

>
> > Right now I'm pondering whether it is worth implementing a BIOS calls
> > CDROM boot support, or whether I should just go right ahead and do it
> > all with the ATA controller.
>
> Both are important!  Really...
>
> You should know GRUB 2 is designed to be portable and runs on lots of
> different systems.
>
> When the firmware gives access to the CDROM drive, this is usually a
> nice feature to have.  One thing is that you have support for it, even
> if it is SCSI (which you won't implement) or something else which is
> terribly obscure :-).
>
> Another nice reason you want this is that usually the firmware tells
> you which drive you booted from.  For example, when you boot from a
> CDROM drive it is easy to figure out which drive to load all files
> from.  Think of livecds, etc.
>
> Actually, an IDE driver is a terrible thing to have.  But it is
> required for broken systems like the PC.  Some BIOSes do not have
> CDROM support.  Other don't give you access to the CDROM drive when
> you do not use it for booting.

I see, yes. It makes sense why we would want a BIOS calls driver too

>
> > I'm not sure how IDE controllers work on PPC, since I've unfortunately
> > never used the architecture...
>
> If you make sure you keep endianess in mind, you usually will be doing
> the right thing.  Besides that, on the PPC all IO is memory mapped.
> You can have a look at linux to see how it deals with IO access.

I might need a bit of help as to how I should keep the endianness at
bay... Are there macros or functions currently in GRUB2 that are
architecture dependent and convert a number to the right endianness?
Are there other mechanisms?

>
> > Technically, if the ATA/IDE driver is there, implementing the ATAPI
> > command set to "talk" to the CDROM and interpreting the El-Torito spec
> > shouldn't be that hard.
>
> Yeah :)
>
> > If CD-ROM drives are ATAPI on all platforms (where they use ATA), and
> > the ATA code is there, the ATAPI and El Torito layer should stay
> > cross-platform. The interesting bit will be making it so that
> > "plugging in" a SCSI driver will require the least amount of code
> > change.
>
> El Torito is PC only, no?

From what I've read, it seems like El Torito is just a standard for
the layout of the ISO, it shows how the boot image is stored in the
iso9660 image. Wikipedia knows all :P
http://en.wikipedia.org/wiki/El_Torito_(CD-ROM_standard)

>
> > Anyways, I'm kind of rambling for now... Until the official "code
> > start" day I'll do some more reading and investigating how it would be
> > best to tie the code into GRUB2 to give the most elegant solution.
>
> One good way to start is by just fixing random things in GRUB 2.  Play
> with grub-emu, make a floppy image with GRUB 2 on it and boot it from
> qemu.  Setup a good development environment (talking about this is
> perhaps a smart thing to do, if you lack the experience).

Yes, I need to do that. Setting one up shouldn't be a problem. I've
built GRUB1 before on linux... And besides vim (don't want flame wars,
to each their own!), GNU devel tools (gcc, make, binutils, etc) and a
shell, what else do I need? :-)

>
> For some other summer of code projects (like ffmpeg), the students we
> required to send in patched before they were qualified.  IOW: you
> couldn't be accepted, unless you sent in patches that were good enough
> to make it into SVN.  By doing this they showed they are capable
> enough to work on the project.  But besides that, and that is what I
> am trying to say, is that it usually helps if you poke around a bit
> and play with the code, you don't even have to do something useful.
> And ask lots and lots of questions :-)

I should perhaps add some debugging messages to see how code is
executed, the general flow of the bootloader...

>
> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Alex Roman <alex.roman@gmail.com>


