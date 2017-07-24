Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dZZcW-000729-0k
	for mharc-grub-devel@gnu.org; Mon, 24 Jul 2017 05:25:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36418)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dZZcR-00070P-5x
	for grub-devel@gnu.org; Mon, 24 Jul 2017 05:25:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dZZcL-00050m-My
	for grub-devel@gnu.org; Mon, 24 Jul 2017 05:25:39 -0400
Received: from smtp301.alice.it ([82.57.200.117]:24527)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dZZcL-0004zx-5u
	for grub-devel@gnu.org; Mon, 24 Jul 2017 05:25:33 -0400
Received: from feu21-alice (82.57.204.76) by smtp301.alice.it (8.6.060.43)
	id 57DAA60C17834711; Mon, 24 Jul 2017 11:25:31 +0200
Received: from (93.40.197.117) by webmail21b.pc.tim.it;
	Mon, 24 Jul 2017 11:25:31 +0200
Message-ID: <15d73ea68d8.ingegneriaforense@alice.it>
Date: Mon, 24 Jul 2017 11:25:31 +0200 (CEST)
From: "ingegneriaforense@alice.it" <ingegneriaforense@alice.it>
Reply-To: "ingegneriaforense@alice.it" <ingegneriaforense@alice.it>
To: <cjwatson@ubuntu.com>
Subject: R: Re: R: Re: R: Re: CAN BIOS/UEFI DO WRITING OPERATIONS ON
	ATTACHED DRIVES BY MEANS OF INT 13 H INTERRUPT ?
Cc: <grub-devel@gnu.org>
Mime-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_22003_31997858.1500888331419"
X-Originating-IP: 93.40.197.117:21180
X-Priority: 1 (Highest)
Importance: high
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 82.57.200.117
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
X-List-Received-Date: Mon, 24 Jul 2017 09:25:40 -0000

------=_Part_22003_31997858.1500888331419
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Dear Colin,

You has been very clear about the GRUB design.

Please, let me pose another question, because i see you have a solid experience and you are precise.

Do you know if the Ubuntu kernel uses BIOS services, in particular the INT 13H interrupt, or if it is BIOS indipendent ? In this last case in which a way Ubuntu treats the low-level disk services ?

If I well understood Ubuntu should intercept the call and passes it to the operating system's native disk I/O mechanism, bypassing BIOS routines for the low-level disk reading/writing access.

Thanks in advance.

Your tips are welcome.

Best Regards.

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




------=_Part_22003_31997858.1500888331419
Content-Type: text/html;charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear Colin,<br><br>You has been very clear about the GRUB design.<br><br>Pl=
ease, let me pose another question, because i see you have a solid experien=
ce and you are precise.<br><br>Do you know if the Ubuntu kernel uses BIOS s=
ervices, in particular the INT 13H interrupt, or if it is BIOS indipendent =
? In this last case in which a way Ubuntu treats the low-level disk service=
s ?<br><br>If I well understood Ubuntu should intercept the call and passes=
 it to the operating system's native disk I/O mechanism, bypassing BIOS rou=
tines for the low-level disk reading/writing access.<br><br>Thanks in advan=
ce.<br><br>Your tips are welcome.<br><br>Best Regards.<br><br>Vincenzo.<br>=
<br><br>Forensic Consultant<br>Tribunale di Lecce<br><br>Studio: Strada di =
Garibaldi - Contrada Paradisi<br>73010 Lequile (LE)<br><br>cell: 339.796855=
5<br>skype: vincenzo.di_salvo<br><br>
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
m]<br><br></blockquote><br>

------=_Part_22003_31997858.1500888331419--


