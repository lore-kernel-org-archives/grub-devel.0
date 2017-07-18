Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dXR1V-0001oV-D1
	for mharc-grub-devel@gnu.org; Tue, 18 Jul 2017 07:50:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43679)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dXR1S-0001mQ-CK
	for grub-devel@gnu.org; Tue, 18 Jul 2017 07:50:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dXR1P-0000oB-8e
	for grub-devel@gnu.org; Tue, 18 Jul 2017 07:50:38 -0400
Received: from smtp302.alice.it ([82.57.200.118]:60622)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dXR1O-0000mh-Rv
	for grub-devel@gnu.org; Tue, 18 Jul 2017 07:50:35 -0400
Received: from feu36-alice (82.57.205.79) by smtp302.alice.it (8.6.060.43)
	id 59695E530036F001; Tue, 18 Jul 2017 13:50:32 +0200
Received: from (93.40.197.117) by webmail36b.pc.tim.it;
	Tue, 18 Jul 2017 13:50:32 +0200
Message-ID: <15d55891006.ingegneriaforense@alice.it>
Date: Tue, 18 Jul 2017 13:50:32 +0200 (CEST)
From: "ingegneriaforense@alice.it" <ingegneriaforense@alice.it>
Reply-To: "ingegneriaforense@alice.it" <ingegneriaforense@alice.it>
To: cjwatson@ubuntu.com
Subject: R: Re: R: Re: R: Re: CAN GRUB DO WRITING OPERATIONS ON ATTACHED
	DRIVES ?
Cc: <grub-devel@gnu.org>
Mime-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_30533_20716567.1500378632206"
X-Originating-IP: 93.40.197.117:5498
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 82.57.200.118
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 18 Jul 2017 11:50:39 -0000

------=_Part_30533_20716567.1500378632206
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Thanks very much, Colin.

Vincenzo.

Forensic Consultant
Tribunale di Lecce

Studio: Strada di Garibaldi - Contrada Paradisi
73010 Lequile (LE)

cell: 339.7968555
skype: vincenzo.di_salvo





----Messaggio originale----
Da: cjwatson@ubuntu.com
Data: 18-lug-2017 13.28
A: "ingegneriaforense@alice.it"<ingegneriaforense@alice.it>
Cc: <grub-devel@gnu.org>
Ogg: Re: R: Re: R: Re: CAN GRUB DO WRITING OPERATIONS ON ATTACHED DRIVES ?

On Tue, Jul 18, 2017 at 12:38:33PM +0200, ingegneriaforense@alice.it wrote:
> I've read with interest your reply and i gave a look at the grub code.
> 
> You wrote an important assertion: "GRUB intentionally has no filesystem writing support".
> 
> So, the writing operations that grub can do, only be sent to a pre-allocated memory regions of the disk different in any case from that allocated by the OS for the filesystem, where the user data are stored.
> 
> This means that grub never can corrupt the user data.
> 
> Please, can you confirm if this my conclusion is right ?   Because is this the crucial question i need to solve.

I would never want to rule out the possibility of strange bugs, but that
is certainly the design.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel




------=_Part_30533_20716567.1500378632206
Content-Type: text/html;charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks very much, Colin.<br><br>Vincenzo.<br><br>Forensic Consultant<br>Tri=
bunale di Lecce<br><br>Studio: Strada di Garibaldi - Contrada Paradisi<br>7=
3010 Lequile (LE)<br><br>cell: 339.7968555<br>skype: vincenzo.di_salvo<br><=
br>
<br>
<blockquote>
----Messaggio originale----<br>Da: cjwatson@ubuntu.com<br>Data: 18-lug-2017=
 13.28<br>A: "ingegneriaforense@alice.it"&lt;ingegneriaforense@alice.it&gt;=
<br>Cc: &lt;grub-devel@gnu.org&gt;<br>Ogg: Re: R: Re: R: Re: CAN GRUB DO WR=
ITING OPERATIONS ON ATTACHED DRIVES ?<br><br>On Tue, Jul 18, 2017 at 12:38:=
33PM +0200, ingegneriaforense@alice.it wrote:<br>&gt; I've read with intere=
st your reply and i gave a look at the grub code.<br>&gt; <br>&gt; You wrot=
e an important assertion: "GRUB intentionally has no filesystem writing sup=
port".<br>&gt; <br>&gt; So, the writing operations that grub can do, only b=
e sent to a pre-allocated memory regions of the disk different in any case =
from that allocated by the OS for the filesystem, where the user data are s=
tored.<br>&gt; <br>&gt; This means that grub never can corrupt the user dat=
a.<br>&gt; <br>&gt; Please, can you confirm if this my conclusion is right =
?&nbsp;&nbsp; Because is this the crucial question i need to solve.<br><br>=
I would never want to rule out the possibility of strange bugs, but that<br=
>is certainly the design.<br><br>-- <br>Colin Watson&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; [cjwatson@ubuntu.co=
m]<br><br>_______________________________________________<br>Grub-devel mai=
ling list<br>Grub-devel@gnu.org<br>https://lists.gnu.org/mailman/listinfo/g=
rub-devel<br><br></blockquote><br>

------=_Part_30533_20716567.1500378632206--


