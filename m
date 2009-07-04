Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MN6VF-0007l1-Bt
	for mharc-grub-devel@gnu.org; Sat, 04 Jul 2009 10:46:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MN6VD-0007kS-Cb
	for grub-devel@gnu.org; Sat, 04 Jul 2009 10:46:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MN6V7-0007ib-Up
	for grub-devel@gnu.org; Sat, 04 Jul 2009 10:46:06 -0400
Received: from [199.232.76.173] (port=43793 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MN6V7-0007iY-OW
	for grub-devel@gnu.org; Sat, 04 Jul 2009 10:46:01 -0400
Received: from mail-px0-f200.google.com ([209.85.216.200]:40894)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MN6V6-0003dH-Va
	for grub-devel@gnu.org; Sat, 04 Jul 2009 10:46:01 -0400
Received: by pxi38 with SMTP id 38so1810050pxi.14
	for <grub-devel@gnu.org>; Sat, 04 Jul 2009 07:46:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=gT6/80l0OV5cAvrcyrzCQ3lUPD6vFWwvlNRyt89Ng+Y=;
	b=D2B9SRFqzIRpvRWei16pZE/dugKBiy0L4lTnEtSVd8QWFQMi4HEPYMJ8GbPTH9Yquv
	AQz/0C0RpYZOyYDrDPUyasmVOWkshA1svbCJkU9GRe6hLQWr0Resv8XMD9YGe/Dmbhji
	LLG0+kAs2crJkj70u/bp2aIycg91riXxc3uhw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=O+gc7VrRy1IWXI+VPWFiAXT9DGEymIrU2/urKSIsetPi2trBkiht31oq0N5VfT5M1x
	BFxpC+K2rVJeQTGQKizX585yUhnml+eBGDEVCGKm7HyjgKPB318TUtppY1Yxhw/XN/s5
	pnC0asQpPCHRNhfXuSMeMEMJEq4A5IG59yv40=
MIME-Version: 1.0
Received: by 10.114.58.12 with SMTP id g12mr4032770waa.102.1246718760164; Sat, 
	04 Jul 2009 07:46:00 -0700 (PDT)
In-Reply-To: <20090704102717.npiut2ishkw4skcw-cebfxv@webmail.spamcop.net>
References: <ca0f59980907031848w249e1f4o3c790c13648c3216@mail.gmail.com>
	<1246681603.2544.15.camel@mj>
	<ca0f59980907040004i2f31b201g4d932672c87a8f34@mail.gmail.com>
	<20090704102717.npiut2ishkw4skcw-cebfxv@webmail.spamcop.net>
Date: Sat, 4 Jul 2009 22:46:00 +0800
Message-ID: <ca0f59980907040746n14bc3aeerd3fe538223f31ab7@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: idea: library support for grub2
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
X-List-Received-Date: Sat, 04 Jul 2009 14:46:07 -0000

On Sat, Jul 4, 2009 at 10:27 PM, Pavel Roskin<proski@gnu.org> wrote:
> Quoting Bean <bean123ch@gmail.com>:
>
>> The biggest part is kern/misc.c, all are library function, many
>> function in startup can also be moved to library.
>
> It doesn't matter by itself. =A0If the modules linked into the the kernel
> image use most functions in that library, there will be little of no savi=
ng.
>

Many string and char function are rarely used, and the unicode
function is used only by some fs.

>> And with library,
>> symlist.c is not needed as well, which saves another 3k.
>
> Perhaps I misunderstand something in your proposal. =A0I don't see how
> introducing a library would eliminate symlist.c.
>
> We'll need a list of symbols for modules to use, whether those symbols ar=
e
> in the kernel or in the library. =A0In fact, we'll need two lists instead=
 of
> one - one for the kernel and one for the library.
>
> We could use hashes instead of symbol names to make the symlist shorter (=
but
> hashes won't compress as well, so it's not a sure win). =A0We can enumera=
te
> the symbols - that would compress better. =A0Or we can resolve all kernel
> symbols in the modules and eliminate the symlist. =A0But it's a completel=
y
> separate issue.

The reason for symlist is to export function from kernel, but we can
move the kernel to a module as well, therefore eliminating symlist
altogether. With library, we can walk the module list (including
kernel), and linked the unresolved function when generating core.img.

--=20
Bean


