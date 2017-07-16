Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dWrFo-0008P5-Ho
	for mharc-grub-devel@gnu.org; Sun, 16 Jul 2017 17:39:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32994)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dWrFl-0008Oz-Gb
	for grub-devel@gnu.org; Sun, 16 Jul 2017 17:39:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dWrFk-00050L-CJ
	for grub-devel@gnu.org; Sun, 16 Jul 2017 17:39:01 -0400
Received: from smtp301.alice.it ([82.57.200.117]:59322)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ingegneriaforense@alice.it>) id 1dWrFj-000504-VZ
	for grub-devel@gnu.org; Sun, 16 Jul 2017 17:39:00 -0400
Received: from feu31-alice (82.57.205.37) by smtp301.alice.it (8.6.060.43)
	id 57DAA60C16AF480F for grub-devel@gnu.org;
	Sun, 16 Jul 2017 23:38:59 +0200
Received: from (185.87.69.18) by webmail31e.pc.tim.it;
	Sun, 16 Jul 2017 23:38:59 +0200
Message-ID: <15d4d5716ad.ingegneriaforense@alice.it>
Date: Sun, 16 Jul 2017 23:38:59 +0200 (CEST)
From: "ingegneriaforense@alice.it" <ingegneriaforense@alice.it>
Reply-To: "ingegneriaforense@alice.it" <ingegneriaforense@alice.it>
To: grub-devel@gnu.org
Subject: CAN GRUB DO WRITING OPERATIONS ON ATTACHED DRIVES ?
Mime-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_18464_3570186.1500241139377"
X-Originating-IP: 185.87.69.18:61096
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
X-List-Received-Date: Sun, 16 Jul 2017 21:39:02 -0000

------=_Part_18464_3570186.1500241139377
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Dear all,

I'm new of this mailing list. I apologize with you for mistakes i can do in my question. Hoever I'll try to be as precise as possible.
         

I work with UBUNTU 16.04. GRUB 2.

         
1- After a PC restart (that is when the BIOS/UEFI has finished to inizialize hardware periferals and give the
 control to the GRUB) i'm interesting to know if GRUB implicitily (that 
is without an explicit command from a user) can write to a drive 
attached to a computer.
         
   For example:
         
   A- the PC is turn off
         
   B- I put an usb stick in the usb port (no matter if usb is bootable or not); you can suppose usb stick is formatted NTFS
         
   C- I turn on the PC
         
   QUESTION: after the BIOS finish its procedure and gives 
the control to the GRUB, the GRUB can do, in some way that i ignore, 
writing operations into the USB drive attached to the usb port.
         

         
The same question is for IDE and SATA drives (for example internal attached Hard Disks different from the first containing the OS).
         

         
2-  Moreover, can you tell me if there are case where the 
GRUB communicates with the USB, IDE and SATA periferal drives during the
 normal user activity. 
For example when a USB stick is attached to a 
running PC is possible that GRUB does writing operations ?
         

In both cases, can you briefly tell me the source files where these writing operations are programmed in the source of GRUB ?
 
Detailed tips are welcome.
         
 
Thanks very much in advance.


Best Regards.

Vincenzo. 


Forensic Consultant
Tribunale di Lecce

Studio: Strada di Garibaldi - Contrada Paradisi
73010 Lequile (LE)

cell: 339.7968555
skype: vincenzo.di_salvo





------=_Part_18464_3570186.1500241139377
Content-Type: text/html;charset="UTF-8"
Content-Transfer-Encoding: 7bit

Dear all,<br><blockquote><br>I'm new of this mailing list. I apologize with you for mistakes i can do in my question. Hoever I'll try to be as precise as possible.
         <br><br>I work with UBUNTU 16.04. GRUB 2.<br>
         <br>1- After a PC restart (that is when the BIOS/UEFI has finished to inizialize hardware periferals and give the
 control to the GRUB) i'm interesting to know if GRUB implicitily (that 
is without an explicit command from a user) can write to a drive 
attached to a computer.
         <br>&nbsp;&nbsp; For example:
         <br>&nbsp;&nbsp; A- the PC is turn off
         <br>&nbsp;&nbsp; B- I put an usb stick in the usb port (no matter if usb is bootable or not); you can suppose usb stick is formatted NTFS
         <br>&nbsp;&nbsp; C- I turn on the PC
         <br>&nbsp;&nbsp; QUESTION: after the BIOS finish its procedure and gives 
the control to the GRUB, the GRUB can do, in some way that i ignore, 
writing operations into the USB drive attached to the usb port.
         <br>
         <br>The same question is for IDE and SATA drives (for example internal attached Hard Disks different from the first containing the OS).
         <br>
         <br>2-&nbsp; Moreover, can you tell me if there are case where the 
GRUB communicates with the USB, IDE and SATA periferal drives during the
 normal user activity. <br>For example when a USB stick is attached to a 
running PC is possible that GRUB does writing operations ?
         <span><br><br>In both cases, can you briefly tell me the source files where these writing operations are programmed in the source of GRUB ?<br>&nbsp;<br></span>Detailed tips are welcome.
         <span><br>&nbsp;<br>Thanks very much in advance.<br><br><br>Best Regards.<br><br>Vincenzo. </span><br><br><br>Forensic Consultant<br>Tribunale di Lecce<br><br>Studio: Strada di Garibaldi - Contrada Paradisi<br>73010 Lequile (LE)<br><br>cell: 339.7968555<br>skype: vincenzo.di_salvo<br><br>
</blockquote><br>

------=_Part_18464_3570186.1500241139377--


