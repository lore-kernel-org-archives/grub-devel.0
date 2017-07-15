Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dWOX4-0002rA-7f
	for mharc-grub-devel@gnu.org; Sat, 15 Jul 2017 10:58:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59888)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dWOX1-0002r3-Vg
	for grub-devel@gnu.org; Sat, 15 Jul 2017 10:58:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dWOWy-00050m-UT
	for grub-devel@gnu.org; Sat, 15 Jul 2017 10:58:56 -0400
Received: from smtp301.alice.it ([82.57.200.117]:9529)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dWOWy-00050b-HW
	for grub-devel@gnu.org; Sat, 15 Jul 2017 10:58:52 -0400
Received: from feu36-alice (82.57.205.79) by smtp301.alice.it (8.6.060.43)
	id 57DAA60C16915B4B for grub-devel@gnu.org;
	Sat, 15 Jul 2017 16:53:33 +0200
Received: from (93.40.197.117) by webmail36d.pc.tim.it;
	Sat, 15 Jul 2017 16:53:33 +0200
Message-ID: <15d46bd8a2c.ingegneriaforense@alice.it>
Date: Sat, 15 Jul 2017 16:53:33 +0200 (CEST)
From: "ingegneriaforense@alice.it" <ingegneriaforense@alice.it>
Reply-To: "ingegneriaforense@alice.it" <ingegneriaforense@alice.it>
To: grub-devel@gnu.org
Subject: USB, IDE and SATA: GRUB inizialitation
Mime-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_18498_21951518.1500130413106"
X-Originating-IP: 93.40.197.117:25523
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
X-List-Received-Date: Sat, 15 Jul 2017 14:58:56 -0000

------=_Part_18498_21951518.1500130413106
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello everybody, 
i'm new of this mailing list and is the first time i use it.


I apologize in advance with you if i commit some errors doing my questions, because I don't know in details the steps processed by GRUB.

1- After a PC restart and the BIOS/UEFI gives the control to the GRUB, i'm interesting to know if GRUB implicitily (that is without an explicit command from a user) can write to a drive attached to a computer. 
      In other words if, during the boot  loader inizialization phase, the GRUB does, in some way, writing operations into the USB, IDE and SATA 
drives attached to the corresponding port .

2-  Moreover, can you tell me if there are case where the GRUB communicates with the 
USB, IDE and SATA periferal drives during the normal user activity, for examplke when a USB stick is attached to a PC ?

If this happens, can you briefly tell me the source files where these writing operations are programmed in the source of GRUB ?
 


Thanks very much in advance.





Best Regards.



Vincenzo.


Forensic Consultant
Tribunale di Lecce

Studio: Strada di Garibaldi - Contrada Paradisi
73010 Lequile (LE)

cell: 339.7968555
skype: vincenzo.di_salvo





------=_Part_18498_21951518.1500130413106
Content-Type: text/html;charset="UTF-8"
Content-Transfer-Encoding: 7bit

Hello everybody, <br><blockquote>i'm new of this mailing list and is the first time i use it.
<br><br>I apologize in advance with you if i commit some errors doing my questions, because I don't know in details the steps processed by GRUB.<br><br>1- After a PC restart and the BIOS/UEFI gives the control to the GRUB, i'm interesting to know if GRUB implicitily (that is without an explicit command from a user) can write to a drive attached to a computer. <br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; In other words if, during the boot&nbsp; loader inizialization phase, the GRUB does, in some way, writing operations into the USB, IDE and SATA 
drives attached to the corresponding port .<br><br>2-&nbsp; Moreover, can you tell me if there are case where the GRUB communicates with the 
USB, IDE and SATA periferal drives during the normal user activity, for examplke when a USB stick is attached to a PC ?<br><br>If this happens, can you briefly tell me the source files where these writing operations are programmed in the source of GRUB ?<br>&nbsp;<br>
<br>Thanks very much in advance.
<br>
<br>
<br>Best Regards.
<br>
<br>Vincenzo.
<br><br>Forensic Consultant<br>Tribunale di Lecce<br><br>Studio: Strada di Garibaldi - Contrada Paradisi<br>73010 Lequile (LE)<br><br>cell: 339.7968555<br>skype: vincenzo.di_salvo<br><br>
</blockquote><br>

------=_Part_18498_21951518.1500130413106--


