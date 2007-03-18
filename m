Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HSzaM-0003Qg-K9
	for mharc-grub-devel@gnu.org; Sun, 18 Mar 2007 13:54:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HSzaK-0003QQ-Om
	for grub-devel@gnu.org; Sun, 18 Mar 2007 13:54:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HSzaI-0003QE-6F
	for grub-devel@gnu.org; Sun, 18 Mar 2007 13:54:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HSzaI-0003QB-0V
	for grub-devel@gnu.org; Sun, 18 Mar 2007 12:54:22 -0500
Received: from drak.ucw.cz ([212.71.128.78])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ebik@drak.ucw.cz>) id 1HSzYv-0004CR-07
	for grub-devel@gnu.org; Sun, 18 Mar 2007 13:52:57 -0400
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 03FF925
	for <grub-devel@gnu.org>; Sun, 18 Mar 2007 18:52:55 +0100 (CET)
Received: from prg1-v-8-38.static.adsl.vol.cz ([88.146.1.38])
	(SquirrelMail authenticated user ebik) by drak.ucw.cz with HTTP;
	Sun, 18 Mar 2007 18:52:55 +0100 (CET)
Message-ID: <1218.88.146.1.38.1174240375.squirrel@drak.ucw.cz>
In-Reply-To: <1174238837.26780.13.camel@diesel>
References: <5.2.1.1.2.20070307094407.02701008@znyx.com>
	<1173927344.4611.11.camel@diesel>
	<39011.195.113.21.148.1173959343.squirrel@drak.ucw.cz>
	<1174238837.26780.13.camel@diesel>
Date: Sun, 18 Mar 2007 18:52:55 +0100 (CET)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.5.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: Linux 2.6 (newer, 1)
Subject: Re: Native Endianess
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
X-List-Received-Date: Sun, 18 Mar 2007 17:54:24 -0000


>> And on true 64 platforms it will be counterintuitive definition.
>>
>
> I don't know what you mean by this. What is a "true 64 platform", and
> what does that have to do with endianness?

As there was no context in the message, the Daniel's definiton gives
no sense for 64bit data as well as 16bit data.

>
> BTW, the context is that Daniel was looking at the multiboot2 draft,
> which specifies that some data be in "native endianness". I've objected
> that this is too vague.
>
> -Hollis

Looking at the draft - the objection is for CPU's that can use both endia=
ns.
But I thing they cannot use them concurently, but they have to do some
'switch' between the two modes. If not, there are two instruction sets,
and that I found less problematic.

Maybe Daniel mean:
Native endian depends on current CPU mode. If the CPU mode causes endian
mismatch (i.e. reads "the other" magic number) it means that the kernel
cannot be run in this mode. It is up to user or loader to do the mode
switch to run the kernel. I mean, we can have clever loader on such CPU's
that does mode-switch or we can have clever kernel with two multiboot
headers, each for one endian, one of them pointing to endian-switch code.

But I cannot read this in his message.

Btw. I also remember few CPU's with mixed endian. 32-bit read of
0x01 0x02 0x03 0x04 returns: 0x02010403.

--=20
Tomas Ebenlendr
                            http://drak.ucw.cz/ebik



