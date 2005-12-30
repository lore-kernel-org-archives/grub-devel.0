Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EsEsh-0002s7-Qb
	for mharc-grub-devel@gnu.org; Fri, 30 Dec 2005 02:40:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EsEse-0002py-HL
	for grub-devel@gnu.org; Fri, 30 Dec 2005 02:40:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EsEsc-0002o6-3a
	for grub-devel@gnu.org; Fri, 30 Dec 2005 02:40:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EsEsY-0002n4-M7
	for grub-devel@gnu.org; Fri, 30 Dec 2005 02:40:46 -0500
Received: from [64.233.182.197] (helo=nproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EsEt2-0007xX-LX
	for grub-devel@gnu.org; Fri, 30 Dec 2005 02:41:16 -0500
Received: by nproxy.gmail.com with SMTP id q29so665929nfc
	for <grub-devel@gnu.org>; Thu, 29 Dec 2005 23:39:17 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=G0pD8JvH5fmhLlrPUbUhu6qtUSusL5Uw1bx4CaAAoyh/u3wiWHVzJo+MXlKXwS2YAdPJHraSgAuDio5oy+wTI1OWyMQzGXDweyvIv/Bof3Q13iqX95hqykzMNKk47ysy0RNaa/fpi95pV1J9ixJHPbElWk/SPlaZpM7fqN6Rm1w=
Received: by 10.48.49.20 with SMTP id w20mr395905nfw;
	Thu, 29 Dec 2005 23:39:17 -0800 (PST)
Received: by 10.49.42.12 with HTTP; Thu, 29 Dec 2005 23:39:17 -0800 (PST)
Message-ID: <83c4b03b0512292339x27061e30i63cbe1be3e182e2@mail.gmail.com>
Date: Fri, 30 Dec 2005 15:39:17 +0800
From: Xun Sun <xun.sun.cn@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Subject: Compilation problem with Yacc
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
X-List-Received-Date: Fri, 30 Dec 2005 07:40:53 -0000

Hi,

Today when I tried to compile grub2 from latest cvs on my Fedora Core
2 system, it errored out with the messages:

gcc -Inormal -I./normal -I. -Iinclude -I./include -Wall -W
-DGRUB_DATADIR=3D\"/usr/local/share/grub/i386-pc\" -g -O2 -DGRUB_UTIL=3D1=
=20
-c -o grub_emu-normal_lexer.o normal/lexer.c normal/lexer.c: In
function `grub_script_yylex':
normal/lexer.c:89: error: called object is not a function
normal/lexer.c:90: error: syntax error before "return"
normal/lexer.c:92: error: called object is not a function
normal/lexer.c:93: error: syntax error before '{' token
normal/lexer.c:84: warning: unused variable `newstate'
normal/lexer.c:85: warning: unused variable `use'
normal/lexer.c:86: warning: unused variable `buffer'
normal/lexer.c:87: warning: unused variable `bp' normal/lexer.c: At
top level: normal/lexer.c:105: error: syntax error before string
constant normal/lexer.c:105: warning: type defaults to `int' in
declaration of `grub_real_dprintf' normal/lexer.c:105: error:
conflicting types for `grub_real_dprintf'
include/grub/misc.h:67: error: previous declaration of
`grub_real_dprintf' normal/lexer.c:105: warning: data definition has
no type or storage class normal/lexer.c:106: error: syntax error
before numeric constant normal/lexer.c:112: warning: type defaults to
`int' in declaration of `newscript'
normal/lexer.c:112: error: conflicting types for `newscript'
normal/lexer.c:55: error: previous declaration of `newscript'
normal/lexer.c:112: warning: data definition has no type or storage class
normal/lexer.c:113: warning: type defaults to `int' in declaration of
`grub_script_lexer_done'
normal/lexer.c:113: error: redefinition of `grub_script_lexer_done'
normal/lexer.c:29: error: `grub_script_lexer_done' previously defined here
normal/lexer.c:113: warning: data definition has no type or storage class
normal/lexer.c:114: error: syntax error before string constant
normal/lexer.c:114: warning: type defaults to `int' in declaration of
`grub_real_dprintf'
normal/lexer.c:114: warning: data definition has no type or storage class
normal/lexer.c:115: error: syntax error before "return"
normal/lexer.c:119: warning: type defaults to `int' in declaration of `news=
tate'

The problem as far as I can tell is that the @YACC@ env identified by
./configure was not ued, and the default YACC program (which is from
byacc-1.9-27) parsed the normal/parser.y wrongly.

The patch bellow resolves the problem for me:

Index: Makefile.in
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/Makefile.in,v
retrieving revision 1.16
diff -u -r1.16 Makefile.in
--- Makefile.in 18 Nov 2005 14:56:55 -0000      1.16
+++ Makefile.in 30 Dec 2005 07:38:35 -0000
@@ -66,6 +66,7 @@
 NM =3D @NM@
 LD =3D @LD@
 RUBY =3D @RUBY@
+YACC =3D @YACC@
 LIBCURSES =3D @LIBCURSES@
 LIBLZO =3D @LIBLZO@

Makes sense?

--
Thanks & regards
Xun Sun


