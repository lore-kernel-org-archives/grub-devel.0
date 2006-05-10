Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FdvKn-0001aw-4A
	for mharc-grub-devel@gnu.org; Wed, 10 May 2006 16:31:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FdvKl-0001ar-Sa
	for grub-devel@gnu.org; Wed, 10 May 2006 16:30:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FdvKj-0001aI-2j
	for grub-devel@gnu.org; Wed, 10 May 2006 16:30:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FdvKi-0001aD-VR
	for grub-devel@gnu.org; Wed, 10 May 2006 16:30:56 -0400
Received: from [212.27.42.35] (helo=smtp5-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FdvM4-0005eO-Ko
	for grub-devel@gnu.org; Wed, 10 May 2006 16:32:20 -0400
Received: from yoda (std93-4-82-229-216-106.fbx.proxad.net [82.229.216.106])
	by smtp5-g19.free.fr (Postfix) with ESMTP id 83106251D0
	for <grub-devel@gnu.org>; Wed, 10 May 2006 22:30:53 +0200 (CEST)
From: =?utf-8?Q?Eric_Salom=C3=A9?= <esalome@ctx.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Wed, 10 May 2006 22:30:52 +0200
Message-ID: <000a01c67470$a2c4bf40$0b00a8c0@yoda>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.2627
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.2869
In-Reply-To: <3469.213.192.3.1.1146734633.squirrel@drak.ucw.cz>
Importance: Normal
Subject: RE : RE : grub-emu state of the art : GDB interface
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
X-List-Received-Date: Wed, 10 May 2006 20:31:00 -0000


> -----Message d'origine-----
> De : grub-devel-bounces+esalome=3Dctx.net@gnu.org [mailto:grub-devel-
> bounces+esalome=3Dctx.net@gnu.org] De la part de Tom=C3=A1=C5=A1 =
Ebenlendr
> Envoy=C3=A9 : jeudi 4 mai 2006 11:24
> =C3=80 : The development of GRUB 2
> Objet : Re: RE : grub-emu state of the art
>=20
>=20
> > - let gdb know about dynamically loaded modules ;-), but I guess it
> > won't be the easy part.
>=20
> That depends how modules are loaded in grub-emu. With standard libdl =
it
> couldn't be problem.

Of course, they are loaded with kern/dl.c in grub-emu, to comply with =
what is done in grub2 images.
I thought we could add code compiled only with GRUB_UTIL to supply load =
maps the way libdl does, during the grub_load_segments(), etc. process =
and merely call _dl_debug_state() for gdb to know about newly loaded =
symbols before the call to mod->init(mod) is done.
But that's a lot to do and I was wondering if someone reading us just =
didn't do that yet in another lifetime.


> But I remember a situation when we run gdb on UML(user mode linux) =
kernel.
> When we loaded a kernel module there (using kernel dynamic loader), =
gdb
> was able to print adress where it is loaded, and also it was able to =
load
> symbol table with given memory offset. But we had to read the address
> by our eyes and type the offset (exactly same number) to gdb by hand.
> Later we used expect script to do this.
>=20
That's about just what I am doing right now.
There is a difference of importance : grub's modules are relocated ELF =
file, not shared ELF file (.so) and my gdb just *don't* load symbol =
table from relocated ELF file (why has it to be so dummy, that still =
question me, anyway shared ELF files contains more info for gdb to use =
apparently, including source lines references).
So believe it or not, this ended up to this for now (in case someone =
would be interested) :
- I have added debug lines in the code (set debug=3Dsymbols to activate) =
to read the address of loaded segments.=20
- I relink modules I debug with the -shared option instead of the -r =
option of ld to produce module.mod + "same" module.so files.
- I command gdb to read symbols from .so files at startup =
(add-symbol-file commands with the correct addresses for .text, .rodata, =
.data and .bss segments) and that's it, ready to go.

Next step would be to automate the all process.

You can then loads modules and debug them without the need to change =
Makefiles to include modules in the main kernel.

Eric Salom=C3=A9 - Paris, France



