Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7248-0005Hj-0T
	for mharc-grub-devel@gnu.org; Mon, 13 Sep 2004 21:25:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7245-0005HY-Ac
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:25:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7242-0005Gz-Vj
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:25:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7242-0005Gp-PI
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:24:58 -0400
Received: from [207.217.120.228] (helo=mynah.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C71yG-0005s9-5r
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:19:00 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by mynah.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C71yF-0007bO-LG
	for grub-devel@gnu.org; Mon, 13 Sep 2004 18:18:59 -0700
Mime-Version: 1.0 (Apple Message framework v619)
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <0DAD4FE3-05EC-11D9-8F77-000A95A0560C@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-26-853421464
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 13 Sep 2004 20:18:58 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79f5598342ac5be4fc89501cbdc14210dd350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: [ppc patch] fix grub_ofconsole_cls on Old World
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
X-List-Received-Date: Tue, 14 Sep 2004 01:25:01 -0000


--Apple-Mail-26-853421464
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

Echoing ^L to the console unfortunately doesn't seem to clear the 
screen on my Old World system. This works around that using the "clear 
screen" ANSI code, followed by gotoxy(0,0).

I also needed to correct a bug in grub_ofconsole_gotoxy before that 
would work. ANSI rows/columns are 1-based, so gotoxy(0, 0) should go to 
ANSI row 1 column 1.

2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>

	* term/powerpc/ieee1275/ofconsole.c (grub_ofconsole_gotoxy): y+1 
instead of y-1.
	(grub_ofconsole_cls): instead of ^L, use an ANSI escape sequence and
	grub_gotoxy(0,0) manually.

-Hollis

--Apple-Mail-26-853421464
Content-Transfer-Encoding: quoted-printable
Content-Type: application/octet-stream; x-unix-mode=0644;
	name="06-ppc-ofconsole-cls.diff"
Content-Disposition: attachment;
	filename=06-ppc-ofconsole-cls.diff

Index:=20term/powerpc/ieee1275/ofconsole.c=0A=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0ARCS=20file:=20=
/cvsroot/grub/grub2/term/powerpc/ieee1275/ofconsole.c,v=0Aretrieving=20=
revision=201.2=0Adiff=20-u=20-r1.2=20ofconsole.c=0A---=20=
term/powerpc/ieee1275/ofconsole.c=094=20Apr=202004=2013:46:03=20-0000=09=
1.2=0A+++=20term/powerpc/ieee1275/ofconsole.c=0914=20Sep=202004=20=
00:40:25=20-0000=0A@@=20-214,15=20+214,16=20@@=0A=20=20=20grub_curr_x=20=
=3D=20x;=0A=20=20=20grub_curr_y=20=3D=20y;=0A=20=0A-=20=20grub_sprintf=20=
(s,=20"\e[%d;%dH",=20y=20-=201,=20x=20+=201);=0A+=20=20grub_sprintf=20=
(s,=20"\e[%d;%dH",=20y=20+=201,=20x=20+=201);=0A=20=20=20=
grub_ofconsole_writeesc=20(s);=0A=20}=0A=20=0A=20static=20void=0A=20=
grub_ofconsole_cls=20(void)=0A=20{=0A-=20=20/*=20Clear=20the=20screen.=20=
=20*/=0A-=20=20grub_ofconsole_writeesc=20("=0C");=0A+=20=20/*=20Clear=20=
the=20screen.=20Old=20World=20Power=20Mac=20doesn't=20seem=20to=20=
support=20^L.=20=20*/=0A+=20=20grub_ofconsole_writeesc=20("\e[2J");=0A+=20=
=20grub_gotoxy=20(0,=200);=0A=20}=0A=20=0A=20static=20void=0A=

--Apple-Mail-26-853421464--



