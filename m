Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F64r1-0001Pd-Uz
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2006 06:48:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F64mH-0008FY-6L
	for grub-devel@gnu.org; Mon, 06 Feb 2006 06:43:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F64kD-0007kY-Tm
	for grub-devel@gnu.org; Mon, 06 Feb 2006 06:41:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F64jl-0007df-1V
	for grub-devel@gnu.org; Mon, 06 Feb 2006 06:40:53 -0500
Received: from [147.175.55.175] (helo=meta.morph.sk)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F64jI-00010O-Kx
	for grub-devel@gnu.org; Mon, 06 Feb 2006 06:40:24 -0500
Received: from mail.morph.sk (meta.morph.sk [147.175.55.175])
	by meta.morph.sk (Postfix) with ESMTP id 448113AC
	for <grub-devel@gnu.org>; Mon,  6 Feb 2006 12:34:41 +0100 (CET)
Received: from 213.81.186.66 (SquirrelMail authenticated user lkundrak)
	by mail.morph.sk with HTTP; Mon, 6 Feb 2006 12:34:41 +0100 (CET)
Message-ID: <1113.213.81.186.66.1139225681.squirrel@mail.morph.sk>
In-Reply-To: <8764nve1ic.fsf@xs4all.nl>
References: <jbm.20060203130656.5c42a492@eps33-13> <8764nve1ic.fsf@xs4all.nl>
Date: Mon, 6 Feb 2006 12:34:41 +0100 (CET)
From: "Lubomir Kundrak" <lkundrak@skosi.org>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: booting grub, loading kernels and unloading kernels question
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
X-List-Received-Date: Mon, 06 Feb 2006 11:48:20 -0000

> "adrian15" <adrian15@raulete.net> writes:
>
>> Can we boot grub
>> and boot linux
>> so that
>> linux don't write on grub reserved memory (let's say first 640k)
>> And then make an special halt command
>> that halts linux and boots again grub? (without rebooting)

When we discussed thhis on IRC i expressed an idea of having grub in linu=
x
kernel format. Then we could use kexec facility to return to grub. But it
would also need patching linux so that it doesnt't clobber BIOS memory.
NetBSD takes care not to do so afaik, so if kloader worked on i386 thhis
could be another option.

>
> GRUB depends on the BIOS to function.  I think linux changes the
> hardware state too much.  So even if you can return to GRUB, I don't
> think the hardware state is reliable enough for GRUB or the BIOS to
> function reliably and properly, if it is possible at all.

Hardware state? What hardware is in question, except disks?

>> Currently I want an easy way of showing an image with a lot of colours
>> in
>> grub without having to code vesa and all of that. (Talking about grub
>> legacy, as always ;) )
>
> No.
>
>> If this works... I will need to know how to patch the kernel and how t=
o
>> strip gnu/linux distro to have only the display command or equivalent =
to
>> show images in framebuffer or equivalent.
>
> Sorry, but I don't think it works like you hoped it would.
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


-------------------------------------------------------------------------=
--
  o        Lubomir Kundrak
 =B0O=B0        <lkundrak@skosi.org>, http://skosi.org/~lkundrak/
 (_)        SKOSI -- Slovak OpenSource Initiative
-------------------------------------------------------------------------=
--



