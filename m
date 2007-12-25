Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J78Cs-0007rq-PE
	for mharc-grub-devel@gnu.org; Tue, 25 Dec 2007 06:44:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J78Cp-0007q1-Pw
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:44:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J78Cl-0007n1-6W
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:44:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J78Ck-0007mO-Pz
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:44:14 -0500
Received: from py-out-1112.google.com ([64.233.166.181])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J78Cj-0008C9-Q6
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:44:14 -0500
Received: by py-out-1112.google.com with SMTP id a73so4223629pye.14
	for <grub-devel@gnu.org>; Tue, 25 Dec 2007 03:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=HW61TrGhBbhbB8md721VltBh6yLKp0lJKLZLQp4W+so=;
	b=rcZPcEBpSafDn5teP3XfRLa4HysyyAOz+TdAvRBeFs7qBq50ReA6UqPMUzQwcs7oAcH3X3QsrqAKqQr56+q1GVE1AfH+v8KGZxm5Ged9gE2ShFcBHmDgWVAlOarQrnlUWwjiF95+gBvIYYApVFgOwxT/IAwnPpHIH6ilhuq0zF8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tDtHwV29drcnA23YeUXmsPLDZaG550OyC9wY3CKx9HkKRSCwh4fRRAGJlqsqa+a+tjUUrduADmwIEc4YJB9qPpCqc1GKC12DOdGkQzTpdfzfeVrov0o/9Sr8kFqhaoz0/+EgM2L0ExF9P3FG47QqjliDHxl7oXUPB2tBedrPm6Y=
Received: by 10.35.103.6 with SMTP id f6mr1505677pym.45.1198582625087;
	Tue, 25 Dec 2007 03:37:05 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Tue, 25 Dec 2007 03:37:04 -0800 (PST)
Message-ID: <ca0f59980712250337x6012cfd1ia451d39f21e69522@mail.gmail.com>
Date: Tue, 25 Dec 2007 19:37:04 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1198581793.6484.30.camel@latsun.main.fg>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1198575687.6484.25.camel@latsun.main.fg>
	<20071225110756.GA22389@thorin>
	<1198581793.6484.30.camel@latsun.main.fg>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Failed to build grub2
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
X-List-Received-Date: Tue, 25 Dec 2007 11:44:21 -0000

On Dec 25, 2007 7:23 PM, Francis Gendreau <francisgendreau@videotron.ca> wrote:
> On Tue, 2007-12-25 at 12:07 +0100, Robert Millan wrote:
> > On Tue, Dec 25, 2007 at 04:41:27AM -0500, Francis Gendreau wrote:
> > >             GNU assembler 2.15 [FreeBSD] 2004-05-23
> > > [...]
> > > gcc -Iboot/i386/pc -I./boot/i386/pc -I. -Iinclude -I./include -Wall -W
> > > -DASM_FILE=1  -nostdinc -fno-builtin -m32 -MD -c -o
> > > lnxboot_img-boot_i386_pc_lnxboot.o boot/i386/pc/lnxboot.S
> > > lnxboot.S: Assembler messages:
> > > lnxboot.S:49: Error: `0x200+data_start - data_next(%ebx,%eax)' is not a
> > > valid 16 bit base/index expression
> > > lnxboot.S:264: Error: `(%esi,%eax)' is not a valid 16 bit base/index
> > > expression
> > > lnxboot.S:265: Error: `(%edi,%eax)' is not a valid 16 bit base/index
> > > expression
> > > gmake: *** [lnxboot_img-boot_i386_pc_lnxboot.o] Error 1
> > >
> > > I hope someone here may have a clue how to fix the problem. I ignore
> > > almost everything about the Assembly language.
> >
> > I don't see anything wrong in the code (`(%esi,%eax)' is indeed not a valid
> > 16 bit base/index, but it AFAICT it isn't meant to be).
> >
> > However, your binutils are a bit old.  Perhaps this is a bug they fixed ?
> >
> > Anyway, maybe this solves the problem for you:
> >
> > +       .code32
> >         leal    0x200 + data_start - data_next(%ebx,%eax), %eax
> > +       .code16
> >
> > (please report if it does)
> >
> Yes it did, thanks!
>
> I continue to upgrade my applications, like bison, it seems to misbehave
> on the normal/parser.y file on '%' character.
>
> Have a happy year! (in advance)
>
> Francis

I use the 32-bit address to save space, maybe your compiler doesn't
support it. anyway, you can try the following transformation:

leal	0x200 + data_start - data_next(%ebx,%eax), %eax

->

addl %ebx, %eax
addl $(0x200 + data_start - data_next), %eax

-----------

leal	(%esi, %eax), %esi
leal	(%edi, %eax), %edi

->

addl %eax, %esi
addl %eax, %edi


-- 
Bean


