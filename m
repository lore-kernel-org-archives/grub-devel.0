Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ff2Pb-0003uM-Ts
	for mharc-grub-devel@gnu.org; Sat, 13 May 2006 18:16:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ff2Pa-0003tN-QL
	for grub-devel@gnu.org; Sat, 13 May 2006 18:16:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ff2PZ-0003s6-Aa
	for grub-devel@gnu.org; Sat, 13 May 2006 18:16:34 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ff2PZ-0003s3-3v
	for grub-devel@gnu.org; Sat, 13 May 2006 18:16:33 -0400
Received: from [212.27.42.29] (helo=smtp3-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Ff2Rc-0005lM-6k
	for grub-devel@gnu.org; Sat, 13 May 2006 18:18:40 -0400
Received: from yoda (std93-4-82-229-216-106.fbx.proxad.net [82.229.216.106])
	by smtp3-g19.free.fr (Postfix) with ESMTP id 747AB48755;
	Sun, 14 May 2006 00:16:31 +0200 (CEST)
From: =?iso-8859-1?Q?Eric_Salom=E9?= <esalome@ctx.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Sun, 14 May 2006 00:16:31 +0200
Message-ID: <000001c676da$e3cae1b0$0b00a8c0@yoda>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.2627
Importance: Normal
In-Reply-To: <20060512132007.GA88582@meta.morph.sk>
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.2869
Cc: 
Subject: RE : Debugging GRUB2 with GDB and QEMU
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
X-List-Received-Date: Sat, 13 May 2006 22:16:35 -0000

Hi Lubomir,

I've tested your scripts.
They are great.
So I changed my code in kern/dl.c to reflect your .elf convention and I
have all ready to use=20

With -DGRUB_COMPAT_GDB
You need to recompile gdb with a modified solib-svr4.c file that allows
an  ELF file to be loaded at different non-contigus memory locations,
one for each section.

All is automatic using ld.so interface to gdb and you can set pending
breakpoints waiting for the "shared lib" (the grub module) to be loaded.

(ld.so doesn't complain anymore when the program quits, I've added a
grub_unload_all() before exiting grub-emu for modules loaded with the
"insmod" command)

Without -DGRUB_COMPAT_GDB
Every thing is setup so that before calling grub_dl_mod_init() there is
a call to grub_gdb_load_mod(mod) and mod->elf contains the string=20
Filename.elf -s .text 0x233 -s .rodata 0x236=20
Ready to be feed to a .gdbinit script that generates the add-symbol-file
command to be swallowed by any standard gdb.

I've noticed that the attachment files I've sent with my previous emails
were not received on Grub 2 mailing list, so that I can send you (and to
others) my source code if you wish to your personal email address.

Source code is ok, should work on both 32-bits and 64-bits
architectures, though I don't do too many checks to prevent buffer
overflow in grub-emu.

I hope you might find these source extensions to kern/dl.c useful.
It's a great pleasure to be able to dynamically load modules and do the
debugging task at ease.

Thanks again Lubomir. Your scripts have been a great help to finalize
this GRUB / GDB interface.

PS: the following lines in genmk.rb didn't work too well on my pc
(Ubuntu) :
+#{exec}: #{pre_obj} #{mod_obj}
 	-rm -f $@
 	$(CC) $(#{prefix}_LDFLAGS) $(LDFLAGS) -Wl,-r,-d -o $@ $^

ld (when called by gcc) complains it can't find -lgcc_s, so I changed
back to=20
	$(LD) $(#{prefix}_LDFLAGS) $(LDFLAGS) -r -d -o $@ $^

Best Regards,
_______________________________________
Eric Salom=E9 - Paris, France


> -----Message d'origine-----
> De=A0: grub-devel-bounces+esalome=3Dctx.net@gnu.org =
[mailto:grub-devel-
> bounces+esalome=3Dctx.net@gnu.org] De la part de Lubomir Kundrak
> Envoy=E9=A0: vendredi 12 mai 2006 15:20
> =C0=A0: grub-devel@gnu.org
> Objet=A0: Debugging GRUB2 with GDB and QEMU
>=20
> I wrote some GDB macros that might be helpful for people
> that want to debug GRUB 2 modules with QEMU. [1]
>=20
> [1] http://NetBSD.sk/~lkundrak/misc/grub2-gdb/
>=20
> The file genmk.rb.diff is a patch to makefile-generator
> script, that makes the build system leave output files with
> debugging information. Of course, one has have ruby interpreter
> to regenerate the makefiles and compile GRUB with -g
> afterwards.
>=20
> Second file is .gdbinit, the GDB initialization file.  It is
> commented, so there is no need to describe it here. It basically
> passes the information extracted from list headed by grub_dl_head to
> the perl script, gmodule.pl, and loads its output. It also
> sets a breakpoint whose command list contains macro for loading
> proper symbol file each time a module is loaded. (I know the work
> could be done without the help of a Perl script, but it would
> be far more complicated, I guess)
>=20
> Another note worth mentioning is that you'll probably want
> to add aliases for some functions, so that all gdb facilities
> will work correctly. You will at least want to define the symbol
> 'main' for backtraces to stop at the right place. Some facilities
> also want the function 'malloc' to be defined. So, you'll
> probably have to add something like
>=20
> .globl main
> main =3D codestart
>=20
> to assembly language sources or
>=20
> malloc() __attribute__ ((alias("grub_malloc")));
>=20
> to C files.
>=20
> I hope this will be useful to at least some of you. Best regards!
> Lubo.
>=20
> --
>   o	Lubomir Kundrak
>  *O*	<lkundrak@skosi.org>, http://skosi.org/~lkundrak/
>  (_)	SKOSI -- Slovak OpenSource Initiative
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



