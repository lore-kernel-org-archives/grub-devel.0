Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RYlbd-0004fw-3l
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2011 16:34:17 -0500
Received: from eggs.gnu.org ([140.186.70.92]:35767)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <IBarker@acmepacket.com>) id 1RYgLl-0001O7-Vz
	for grub-devel@gnu.org; Thu, 08 Dec 2011 10:57:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <IBarker@acmepacket.com>) id 1RYgLk-00017S-HM
	for grub-devel@gnu.org; Thu, 08 Dec 2011 10:57:33 -0500
Received: from etmail.acmepacket.com ([216.41.24.6]:8195)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <IBarker@acmepacket.com>)
	id 1RYgLh-00016q-7O; Thu, 08 Dec 2011 10:57:32 -0500
Received: from MAIL1.acmepacket.com (10.0.0.21) by etmail.acmepacket.com
	(216.41.24.6) with Microsoft SMTP Server (TLS) id 8.2.254.0;
	Thu, 8 Dec 2011 10:36:58 -0500
Received: from MAIL2.acmepacket.com ([169.254.2.175]) by Mail1.acmepacket.com
	([169.254.1.150]) with mapi id 14.01.0270.001;
	Thu, 8 Dec 2011 10:36:58 -0500
From: Iain Barker <IBarker@acmepacket.com>
To: "bug-grub@gnu.org" <bug-grub@gnu.org>
Subject: HP root-caues analysis for GRUB "Red screen of death" on
	DL120/DL360 G7 servers
Thread-Topic: HP root-caues analysis for GRUB "Red screen of death" on
	DL120/DL360 G7 servers
Thread-Index: Acy1vs2foTFMJmEjRdWDrAJTs4MKWw==
Date: Thu, 8 Dec 2011 15:36:58 +0000
Message-ID: <6F28EE1C9AAED6468989841A3FB66CB44980AA48@Mail2.acmepacket.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.0.0.30]
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Brightmail-Tracker: AAAAAQAAAWE=
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
X-Received-From: 216.41.24.6
X-Mailman-Approved-At: Thu, 08 Dec 2011 16:34:15 -0500
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 08 Dec 2011 15:57:35 -0000

I am posting the following information with permission from HP support, in =
the hope that it may be useful for future GRUB developer reference.
Please note that I do not subscribe to the GRUB mailing list, so cc: me dir=
ectly if any reply is required.

Summary:
When using GRUB to chain-load from one device to another device, the HP BIO=
S used in currently DL120/DL360 (G7) servers reports "Illegal Opcode" and a=
 red crashdump screen.  This failure did not occur on previous G6 generatio=
n servers of the same models, which used AMI/Phoenix BIOS.

References:
HP support case 4635415916, opened for additional clarification in referenc=
e to HP customer advisory number c02695572

http://bizsupport1.austin.hp.com/bizsupport/TechSupport/Document.jsp?object=
ID=3Dc02695572&lang=3Den&cc=3Dus&taskId=3D101&prodSeriesId=3D4091408&prodTy=
peId=3D15351

Root cause analysis:
HP level3 engineering identified the root cause as follows:

_start_quoted_text_

HP Level-3 engineering have found that the HP BIOS on the DL120 G7 is not c=
ausing the red screen.   GRUB loads its own INT13 handler in the interrupt =
vector table, so it will now intercept all int13 calls.  Some time after it=
 does that, GRUB does some type of memory copy operation which overrides th=
e data at the address where Grub stores the INT13 handler code.   As a resu=
lt, on the next Int13 call in grub, the interrupt handler is no longer ther=
e so the processor just starts to execute whatever data overwrote where the=
 int13 handler code was. =20
=20
Here is how the red screen happens: When the processor executes an illegal =
instruction (like when it tries to execute whatever is in the overwritten i=
nt13 handler), the processor causes and interrupt which the BIOS then handl=
es by printing the red screen with the register dump and the message.  So o=
ur BIOS just prints out the red screen, but the cause of the red screen is =
Grub. =20
=20
The specific scenario which leads to this is identified as follows:

1) Grub installs its own INT13 handler
2) Near the end of the chain loading process, Grub loads an image of the Li=
nux kernel into memory which wipes out their Int13 handler.
3) Right before grub transfers control to the kernel to boot, grub makes a =
call to a function to turn off the floppy drive.
4) The call to the floppy code then makes an Int13 call to the handler whic=
h has been overwritten by the kernel and thereby results in the red screen.
=A0
The problem seems to be that Grub made assumptions about the memory layout =
in our system which is not accurate.=A0 HP systems that use HP developed BI=
OSes instead of outsourced (AMI) BIOSes use more of a memory area called EB=
DA than a typical system does.=A0=A0 As a result, Grub assumes there's memo=
ry that it could safely use instead of properly calculating an area of safe=
 memory to use. That's probably why Grub worked=A0 on the other systems and=
 fails on G7.=A0=20

_end quoted text_

Regards,
Iain Barker - Platform Engineering, Acme Packet.
yoshac@member.fsf.org



