Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJiuh-0000aj-7h
	for mharc-grub-devel@gnu.org; Fri, 28 Oct 2011 05:39:47 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47387)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RJiue-0000ad-HP
	for grub-devel@gnu.org; Fri, 28 Oct 2011 05:39:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RJiud-0002Zz-CP
	for grub-devel@gnu.org; Fri, 28 Oct 2011 05:39:44 -0400
Received: from mail-qy0-f169.google.com ([209.85.216.169]:59482)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RJiud-0002Zv-9N
	for grub-devel@gnu.org; Fri, 28 Oct 2011 05:39:43 -0400
Received: by qyk29 with SMTP id 29so2031569qyk.0
	for <grub-devel@gnu.org>; Fri, 28 Oct 2011 02:39:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=ABAWKPoviE0C1OXEpTxXmcEh5/Hd45EjTNtbZSKwdJU=;
	b=pALm5O8VCu233Jfuat+Dc6MXGs6u9qe+TiJ16NANSKlzOpJPVCNQzWoNLVJQ6i92kT
	Ji00SpVjFqOxSwiMk0cW2UkQ9Ei929qPCJpBiLr1Rl7H8HOBUrCjXEHcAoqA4zSGHp9A
	KNRseRrey+h3LCz2xfhUuuIJ3Snor2E6+ONrs=
Received: by 10.229.46.143 with SMTP id j15mr451373qcf.106.1319794782306; Fri,
	28 Oct 2011 02:39:42 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.229.51.135 with HTTP; Fri, 28 Oct 2011 02:39:21 -0700 (PDT)
From: Lukas Anzinger <l.anzinger@gmail.com>
Date: Fri, 28 Oct 2011 11:39:21 +0200
Message-ID: <CACB1AeuOUKjaHpp8nxkthp3ugqNE2mZ=BNAU+Pb87qcSuRctbg@mail.gmail.com>
Subject: Can't compile efi-amd64 on x86
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 28 Oct 2011 09:39:45 -0000

Hi,

I branched the latest revision from the Bazaar repository and wanted
to compile it for EFI-amd64:

###
$ ./configure --prefix=/usr --includedir=\${prefix}/include
--mandir=\${prefix}/share/man --infodir=\${prefix}/share/info
--sysconfdir=/etc --localstatedir=/var
--libexecdir=\${prefix}/lib/grub2 --disable-maintainer-mode
--disable-dependency-tracking --enable-grub-mkfont --with-platform=efi
--target=amd64-pe
$ make
[...]
In file included from ./lib/minilzo/lzoconf.h:75:0,
                 from ./lib/minilzo/minilzo.h:60,
                 from fs/btrfs.c:29:
./lib/minilzo/lzodefs.h:849:6: error: #error "this should not happen"
###

The line 849 from lzodefs.h:

###
841 #if (LZO_ARCH_I386)
842 #  if (UINT_MAX != LZO_0xffffL) && defined(__i386_int16__)
843 #    error "this should not happen"
844 #  endif
845 #  if (UINT_MAX != LZO_0xffffffffL) && !defined(__i386_int16__)
846 #    error "this should not happen"
847 #  endif
848 #  if (ULONG_MAX != LZO_0xffffffffL)
849 #    error "this should not happen"
850 #  endif
851 #endif
###

So it looks like LZO_ARCH_I386 is defined although it shouldn't be
since I want to compile an efi-amd64 version. The configure command
works with the latest official release 1.99 (as well as ~rc2):
everything compiles correctly. I think it's due to the change of the
LZO library.

I can also reproduce the problem if I want to compile the file "manually":

###
lukas@vm:~/grub/grub-core# gcc -E -DGRUB_LST_GENERATOR
-Dgrub_fs_register=FS_LIST_MARKER
-Dgrub_video_register=VIDEO_LIST_MARKER
-Dgrub_parttool_register=PARTTOOL_LIST_MARKER
-Dgrub_partition_map_register=PARTMAP_LIST_MARKER
'-Dgrub_term_register_input(...)=INPUT_TERMINAL_LIST_MARKER(__VA_ARGS__)'
'-Dgrub_term_register_output(...)=OUTPUT_TERMINAL_LIST_MARKER(__VA_ARGS__)'
'-Dgrub_register_command(...)=COMMAND_LIST_MARKER(__VA_ARGS__)'
'-Dgrub_register_extcmd(...)=EXTCOMMAND_LIST_MARKER(__VA_ARGS__)'
'-Dgrub_register_command_p1(...)=P1COMMAND_LIST_MARKER(__VA_ARGS__)'
-DHAVE_CONFIG_H -I. -I..  -Wall -W -I../include -I../include
-DGRUB_MACHINE_EFI=1 -DGRUB_MACHINE=X86_64_EFI -nostdinc -isystem
/usr/lib/gcc/i486-linux-gnu/4.6/include -DGRUB_FILE=\"fs/btrfs.c\" -I.
-I. -I.. -I.. -I../include -I../include   -I./lib/posix_wrap
-I./lib/minilzo -DMINILZO_HAVE_CONFIG_H   fs/btrfs.c lib/crc.c
>/dev/null
In file included from ./lib/minilzo/lzoconf.h:75:0,
                 from ./lib/minilzo/minilzo.h:60,
                 from fs/btrfs.c:29:
./lib/minilzo/lzodefs.h:849:6: error: #error "this should not happen"
###

If I add "-m64" to the gcc call, it compiles correctly. This looks
like an error in the build system to me, however, I don't have any
experience with GNU autotools.

Maybe somebody can take a look at it.

Regards,

Lukas

