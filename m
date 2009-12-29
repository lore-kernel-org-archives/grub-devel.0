Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NPe1N-0005xG-Aq
	for mharc-grub-devel@gnu.org; Tue, 29 Dec 2009 10:30:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NPe1L-0005vm-SV
	for grub-devel@gnu.org; Tue, 29 Dec 2009 10:30:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NPe1H-0005r8-1a
	for grub-devel@gnu.org; Tue, 29 Dec 2009 10:30:03 -0500
Received: from [199.232.76.173] (port=57844 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NPe1G-0005qw-OC
	for grub-devel@gnu.org; Tue, 29 Dec 2009 10:29:58 -0500
Received: from smtp4-g21.free.fr ([212.27.42.4]:48618)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1NPe1F-0002rY-Uy
	for grub-devel@gnu.org; Tue, 29 Dec 2009 10:29:58 -0500
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 4A14E4C80A7
	for <grub-devel@gnu.org>; Tue, 29 Dec 2009 16:29:51 +0100 (CET)
Received: from yves.private.network (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 06AAC4C817A
	for <grub-devel@gnu.org>; Tue, 29 Dec 2009 16:29:48 +0100 (CET)
From: Yves Blusseau <blusseau@zetam.org>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2009 16:29:48 +0100
Message-Id: <8F471D00-A4B3-46A2-9DDE-D9A096F8FC9A@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Mime-Version: 1.0 (Apple Message framework v1077)
X-Mailer: Apple Mail (2.1077)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Compilation under MacOSX
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Dec 2009 15:30:04 -0000

Hi all,

here the news:

the main trunk (mainline) can be compile on Mac OSX (snow leopard) but i =
need to add a LDFLAGS=3D"-lintl" so utils like grub-mkimage can link.
I think the _( gettext macro is not expand on linux when grub-mkimage is =
compile under linux because they are no reference of the gettext library =
in the executable.
But in MacOSX i have this error:

gcc-4.2 -o grub-mkimage grub_mkimage-gnulib_progname.o =
grub_mkimage-util_i386_pc_grub_mkimage.o grub_mkimage-util_misc.o =
grub_mkimage-util_resolve.o grub_mkimage-lib_LzmaEnc.o =
grub_mkimage-lib_LzFind.o=20
Undefined symbols:
  "_libintl_gettext", referenced from:
      _compress_kernel in grub_mkimage-util_i386_pc_grub_mkimage.o
      _compress_kernel in grub_mkimage-util_i386_pc_grub_mkimage.o
      _generate_image in grub_mkimage-util_i386_pc_grub_mkimage.o
      _generate_image in grub_mkimage-util_i386_pc_grub_mkimage.o
      _generate_image in grub_mkimage-util_i386_pc_grub_mkimage.o
      _generate_image in grub_mkimage-util_i386_pc_grub_mkimage.o
      _usage in grub_mkimage-util_i386_pc_grub_mkimage.o
      _usage in grub_mkimage-util_i386_pc_grub_mkimage.o
      _main in grub_mkimage-util_i386_pc_grub_mkimage.o
  "_libintl_textdomain", referenced from:
      _main in grub_mkimage-util_i386_pc_grub_mkimage.o
  "_libintl_bindtextdomain", referenced from:
      _main in grub_mkimage-util_i386_pc_grub_mkimage.o
ld: symbol(s) not found

adding the LDFLAGS=3D"-lintl" fix the problem


For the experimental trunk, i have an undefined symbol:

util/grub-mkpasswd-pbkdf2.c:218: warning: implicit declaration of =
function =91getline=92

gcc-4.2 -o grub-mkpasswd-pbkdf2 grub_mkpasswd_pbkdf2-gnulib_progname.o =
grub_mkpasswd_pbkdf2-util_grub_mkpasswd_pbkdf2.o =
grub_mkpasswd_pbkdf2-lib_crypto.o =
grub_mkpasswd_pbkdf2-lib_libgcrypt_grub_cipher_sha512.o =
grub_mkpasswd_pbkdf2-lib_pbkdf2.o grub_mkpasswd_pbkdf2-util_misc.o =
grub_mkpasswd_pbkdf2-kern_err.o -L/opt/local/lib -lintl=20
Undefined symbols:
  "_getline", referenced from:
      _main in grub_mkpasswd_pbkdf2-util_grub_mkpasswd_pbkdf2.o
      _main in grub_mkpasswd_pbkdf2-util_grub_mkpasswd_pbkdf2.o
ld: symbol(s) not found
collect2: ld returned 1 exit status
make: *** [grub-mkpasswd-pbkdf2] Error 1

seems that the getline function is not defined anywhere.

Best regards,
Yves Blusseau=


