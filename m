Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L9fOF-0004fW-Pt
	for mharc-grub-devel@gnu.org; Mon, 08 Dec 2008 07:39:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L9fOD-0004et-EK
	for grub-devel@gnu.org; Mon, 08 Dec 2008 07:39:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L9fOC-0004dI-6V
	for grub-devel@gnu.org; Mon, 08 Dec 2008 07:39:05 -0500
Received: from [199.232.76.173] (port=49911 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L9fOC-0004ct-12
	for grub-devel@gnu.org; Mon, 08 Dec 2008 07:39:04 -0500
Received: from qw-out-1920.google.com ([74.125.92.150]:49839)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jdshewey@gmail.com>) id 1L9fOB-0007mY-M2
	for grub-devel@gnu.org; Mon, 08 Dec 2008 07:39:03 -0500
Received: by qw-out-1920.google.com with SMTP id 4so250147qwk.24
	for <grub-devel@gnu.org>; Mon, 08 Dec 2008 04:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:mime-version:content-class
	:subject:date:importance:x-priority:to:content-type:from:message-id;
	bh=Wjct1aB7yVZwmlsBUcePiRN+Z5YhX6Uph5bwS+roajM=;
	b=Pmt9AqaiZfHZtrucmWqhKEO1QaRxJpsgu6+QaWRXJFdkKdI9WmAM6zULVO5mfXANXa
	vUfFvfKq99jxK+o2UKOS5VNwd1nQAKTbTdEhAv8wDuq1UW6AXkWnmaTQcyz6pFtetF7O
	jdUC2Tn56Lr5+ZenamYfEYKU1nymFdxH4aWfY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:content-class:subject:date:importance:x-priority:to
	:content-type:from:message-id;
	b=jo35EhAb+nyPNNkaz4lAIp9wK8+Gnkqgq4t74gR6qEuCUAZ6UWGbIgZ9fsCWfOm2vp
	jbbfc1J4sH4LSogX7mSszz/X2GLg0qWeUxOVAWQLBOS6WbWwiPcnYtbk1nHHy3/GHLZy
	3uzrw1wftlgcFDw3cS3A0mKIi3VCwIPcyWP/I=
Received: by 10.214.215.3 with SMTP id n3mr2135760qag.243.1228739942510;
	Mon, 08 Dec 2008 04:39:02 -0800 (PST)
Received: from Inbox ([70.4.113.20])
	by mx.google.com with ESMTPS id 4sm5728717yxj.7.2008.12.08.04.38.59
	(version=SSLv3 cipher=RC4-MD5); Mon, 08 Dec 2008 04:39:01 -0800 (PST)
MIME-Version: 1.0
content-class: 
Date: Mon, 8 Dec 2008 07:39:13 -0500
Importance: normal
X-Priority: 3
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative;
	boundary="_0717F11E-A3BE-66ED-1B5B-EEF19E1C9587_"
From: James Shewey <jdshewey@gmail.com>
Message-ID: <493d1565.4403be0a.0a23.ffffefb8@mx.google.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: RE: configure fail for grub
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
X-List-Received-Date: Mon, 08 Dec 2008 12:39:05 -0000

--_0717F11E-A3BE-66ED-1B5B-EEF19E1C9587_
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="iso-8859-1"

Grub will not currently compile on 64 bit distros. Try compiling with a 32 =
bit live cd or a 32 bit VM (you can try virtualbox.org for this) and then c=
opying the requisite files to the 64 bit OS.

-----Original Message-----
From: Alan Zheng <machinecat1666@gmail.com>
Sent: Monday, December 08, 2008 3:50 AM
To: grub-devel@gnu.org
Subject: configure fail for grub

Hello All:

When I configure grub-1.96, I got following error message:

configure: error: neither start nor _start is defined

Could anybody give me some ideas for it?

--=20
Best Regards

Alan Zheng

--_0717F11E-A3BE-66ED-1B5B-EEF19E1C9587_
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset="iso-8859-1"

<HTML><head></head><body><span style=3D"FONT-SIZE: 10pt; FONT-FAMILY: Arial=
; FONT-WEIGHT:Normal;">Grub will not currently compile on 64 bit distros. T=
ry compiling with a 32 bit live cd or a 32 bit VM (you can try virtualbox.o=
rg for this) and then copying the requisite files to the 64 bit OS.</span><=
br><br><hr><span style=3D"font-size:10pt;font-family:Tahoma; font-weight:bo=
ld">From: </span><span style=3D"font-size:10pt;font-family:Tahoma; font-wei=
ght:normal;">Alan Zheng &lt;machinecat1666@gmail.com&gt;</span><br><span st=
yle=3D"font-size:10pt;font-family:Tahoma; font-weight:bold">Sent: </span><s=
pan style=3D"font-size:10pt;font-family:Tahoma; font-weight:normal;">Monday=
, December 08, 2008 3:50 AM</span><br><span style=3D"font-size:10pt;font-fa=
mily:Tahoma; font-weight:bold">To: </span><span style=3D"font-size:10pt;fon=
t-family:Tahoma; font-weight:normal;">grub-devel@gnu.org</span><br><span st=
yle=3D"font-size:10pt;font-family:Tahoma; font-weight:bold">Subject: </span=
><span style=3D"font-size:10pt;font-family:Tahoma; font-weight:normal;">con=
figure fail for grub</span><br><br>Hello All:<br><br>When I configure grub-=
1.96, I got following error message:<br><br><span style=3D"color: rgb(255, =
0, 0);">configure: error: neither start nor _start is defined</span><br><br=
>Could anybody give me some ideas for it?<br clear=3D"all"><br>-- <br>Best =
Regards<br><br>Alan Zheng<br></body></HTML>=

--_0717F11E-A3BE-66ED-1B5B-EEF19E1C9587_--



