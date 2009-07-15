Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRDAp-0003UH-NM
	for mharc-grub-devel@gnu.org; Wed, 15 Jul 2009 18:42:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRDAn-0003TZ-QW
	for grub-devel@gnu.org; Wed, 15 Jul 2009 18:42:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRDAn-0003T8-4C
	for grub-devel@gnu.org; Wed, 15 Jul 2009 18:42:01 -0400
Received: from [199.232.76.173] (port=57550 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRDAm-0003T3-Uv
	for grub-devel@gnu.org; Wed, 15 Jul 2009 18:42:00 -0400
Received: from ey-out-1920.google.com ([74.125.78.149]:38779)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRDAm-0007lA-7x
	for grub-devel@gnu.org; Wed, 15 Jul 2009 18:42:00 -0400
Received: by ey-out-1920.google.com with SMTP id 5so942501eyb.24
	for <grub-devel@gnu.org>; Wed, 15 Jul 2009 15:41:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=RSMFjAqeTaipDfHf2VrPCvlj2oMedjGGZOJyGkxyf3s=;
	b=Xj+SIWMBc3CI1STE+E6Shnn2zqFa0YY9nT3beWdvWmfT1KEyji90aulFep2XfE7mED
	zNpTgQTGixWDTgo859B0yDCFR44z18m45ewSTePWNHLwzg5C7NEdIL88GdE0o3CCP+pL
	Ao+N1mQtuvya6kCoY9XqWtZAsO5bs13XTjBYY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=u6D6PQXsSknJ+HPl0e776NaeCJVv6q+2CzHwY415biOrrzZSjNVxs0SrXa6tt50XTX
	Q/m+smFVVHupwxjha0TX/AyIqEZaHnkrun4Ud5ZGDtsDOu4QucQRGPrP58qVj8JMQTnr
	4GTDKwR6QaNDWH20YPTEaqauC3MHjsS+7EKi8=
MIME-Version: 1.0
Received: by 10.210.69.13 with SMTP id r13mr8803158eba.66.1247697719019; Wed, 
	15 Jul 2009 15:41:59 -0700 (PDT)
In-Reply-To: <1247672002.4177.19.camel@mj>
References: <20090715010017.17865.58915.stgit@mj.roinet.com>
	<20090715010055.17865.4764.stgit@mj.roinet.com>
	<1247672002.4177.19.camel@mj>
Date: Thu, 16 Jul 2009 00:41:59 +0200
Message-ID: <d7ead6de0907151541y29164a99g543ea5bba9c3dc1c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 7/7] RFC: Use correct addresses, eliminate manual 
	relocations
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
X-List-Received-Date: Wed, 15 Jul 2009 22:42:02 -0000

On Wed, Jul 15, 2009 at 5:33 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Tue, 2009-07-14 at 21:00 -0400, Pavel Roskin wrote:
>> ChangeLog:
>>
>> =A0 =A0 =A0 * boot/i386/pc/boot.S: Declare 0x0-0x7c00 as a discardable .=
bss
>> =A0 =A0 =A0 segment. =A0Eliminate ABS, rely on the assembler knowing cor=
rect
>> =A0 =A0 =A0 addresses. =A0Eliminate .bss segment for the kernel, use dir=
ect
>> =A0 =A0 =A0 jump to the kernel address.
>
> I managed to install a Darwin cross-compiler, and it turn out it won't
> accept .bss in assembler files. =A0Using real addresses would be very,
> very nice, but we'll need to find a portable way. =A0Maybe grub-macho2img
> should be taught to cut away sections filled with zeroes.
>
AFAIR during compilation process relocation entries are preserved and
resolved only in the last step. Now thinking it should work even
without .bss. Anyway don't care much about compiling bootsectors under
darwin. Apple's CC generates longer opcodes which breaks bootsectors.
Untill someone finds a fix darwin users will have to use bootsectors
compiled under linux. It's not a huge problem since very few
developpers need to modify boot sector
> So patches 5 and 7 are dropped for now. =A0Patches 1-4 and 6 have been
> applied. =A0Installation on FAT32 is safe now. =A0The "Hard Disk" message
> has been preserved, so it can be shortened later if the real need
> arises.
>
> That said, using direct jump to 0x8000 would save 3 bytes
Unfortunately BIOSes loading at 7c0:0 exist
> and then we
> can save 2 bytes by taking an unconditional jump from the "disk check"
> code and reverting the logic.
I don't understand what part of code you mean but as long if it's just
revertion of a logic to do the same then it's fine with me
>=A0And maybe we could save 1 byte by yanking
> "cli" as writing to %ss disables interrupts until the next instruction.
I pefer to keep cli because alternative i386 implementations may have
bug with it
>
> While testing the patches in qemu, I've seen some error messages and
> found that they should be followed by a new line, as qemu adds its own
> error message.
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


