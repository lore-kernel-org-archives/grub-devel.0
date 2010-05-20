Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OF4lr-0004UP-El
	for mharc-grub-devel@gnu.org; Thu, 20 May 2010 08:22:39 -0400
Received: from [140.186.70.92] (port=52709 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OF4ld-0004Kn-Fp
	for grub-devel@gnu.org; Thu, 20 May 2010 08:22:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OF4lQ-0007DX-Di
	for grub-devel@gnu.org; Thu, 20 May 2010 08:22:25 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:40967)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OF4lQ-0007Cm-AT
	for grub-devel@gnu.org; Thu, 20 May 2010 08:22:12 -0400
Received: by vws12 with SMTP id 12so2748836vws.0
	for <grub-devel@gnu.org>; Thu, 20 May 2010 05:22:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type:content-transfer-encoding;
	bh=HeEiAWbJnRQtb7lhAZSmb6W+/6k0TAluc4/+anRizFo=;
	b=Nlmnbk5D9uTHtR87SybivoA/9GlnSgr5onAt1A7oABp9GvM7ThZiY3xCB8tbYB3v0x
	X+6K9rB39o1PHnEDmi4y5nM+VWpLuh1Fhhnfx/o3YjE7nMAiCw1fYmWRagISfP48DeRJ
	QMKrsJk40qbU9AOGAVKdbluwGDCYt1l+izhT8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=XWdvSL7Nf5yHtcrQN4dcLmstK8hCApqXNNAyyVsf8O7oEqhgKWz2Jlozgt1eJnUZPR
	zOYTGnY/g6JJdCAT1TJbHKZ1maNVkItTBWxheeaQYU5cHOpek0e6+CQ4w7PqUtWFUYVH
	OZfjm/wUHcr/j/Tnb26+btTNh75Fao2YFzEdY=
Received: by 10.220.108.20 with SMTP id d20mr5224597vcp.225.1274358130223; 
	Thu, 20 May 2010 05:22:10 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.220.159.148 with HTTP; Thu, 20 May 2010 05:21:49 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Thu, 20 May 2010 17:51:49 +0530
Message-ID: <AANLkTikHI6UxK98DZXWqxu9MK7-2N2TsCNBYewu64UMv@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub2 not compiling - grub_gettext error
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 May 2010 12:22:36 -0000

Compiling grub2 for x86_64-UEFI

./configure --with-platform=3Defi --target=3Dx86_64
--program-transform-name=3Ds,grub,grub2, --enable-efiemu
--enable-mm-debug --enable-grub-fstest --enable-grub-mkfont
--disable-nls --prefix=3D/grub2_efi_x64

and i386-BIOS

./configure --with-platform=3Dpc --enable-efiemu
--program-transform-name=3Ds,grub,grub2, --enable-grub-emu-usb
--enable-mm-debug --enable-grub-fstest --enable-grub-mkfont
--disable-nls --prefix=3D/grub2_BIOS

gives the following errors :-

x86_64-UEFI

In file included from ../loader/efi/chainloader.c:36:0:
../include/grub/i18n.h:52:1: error: =E2=80=98grub_gettext=E2=80=99 redeclar=
ed as
different kind of symbol
../include/grub/i18n.h:25:22: note: previous declaration of
=E2=80=98grub_gettext=E2=80=99 was here
make: *** [chain_mod-loader_efi_chainloader.o] Error 1

i386-BIOS

In file included from ../commands/i386/pc/drivemap.c:29:0:
../include/grub/i18n.h:52:1: error: =E2=80=98grub_gettext=E2=80=99 redeclar=
ed as
different kind of symbol
../include/grub/i18n.h:25:22: note: previous declaration of
=E2=80=98grub_gettext=E2=80=99 was here
make: *** [drivemap_mod-commands_i386_pc_drivemap.o] Error 1

I am not a programmer, but after checking bzr log I guess grub2 bzr
revision 2381 is the culprit.

I also have one more question, can ruby 1.9 and python3 be used to
compile grub2? I read that python3 is incompatible with python2. When
I tried to compile grub2 bzr r2384 with python2 and ruby 1.9, I got
the following errors while using autogen.sh command :

genmk.rb: warning: shadowing outer local variable - util
genmk.rb: warning: shadowing outer local variable - program

lines repeating many times but the configure still continues. With
ruby 1.8 these errors do not occur. I use Archlinux x86_64 (it is a
rolling release distro) and the ruby version currently available is
1.9.1 . Can these errors be ignored or will they affect the compiled
program?

In GRUB2 Manual http://grub.enbug.org/Manual , the grub2 shell help
command is described as "a command that annoyingly scrolls all the
useful commands past your screen size". Any idea of introducing a
pagebreak option like "help -b" that will wait for the user to press
down arrow key or the spacebar or the like to read the entire list of
commands. On the other hand the entire list of commands can be seen by
pressing just <TAB> at grub> prompt, although the list looks awkward.
This "srcolling past screen" behaviour of help command will become a
problem in case of grub rescue shell as tab completion does not exist
in that. So please change it. Thank you.

