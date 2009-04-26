Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LyAVN-0002hg-Ax
	for mharc-grub-devel@gnu.org; Sun, 26 Apr 2009 15:59:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LyAVM-0002h8-EF
	for grub-devel@gnu.org; Sun, 26 Apr 2009 15:59:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LyAVH-0002dd-2O
	for grub-devel@gnu.org; Sun, 26 Apr 2009 15:59:11 -0400
Received: from [199.232.76.173] (port=41004 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LyAVG-0002da-S3
	for grub-devel@gnu.org; Sun, 26 Apr 2009 15:59:06 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:59026)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <support@highend-digital.biz>) id 1LyAVG-0005FZ-54
	for grub-devel@gnu.org; Sun, 26 Apr 2009 15:59:06 -0400
Received: from [192.168.2.81] (dslc-082-082-062-138.pools.arcor-ip.net
	[82.82.62.138])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0MKuxg-1LyAVC1EOX-0001C1; Sun, 26 Apr 2009 21:59:02 +0200
Message-ID: <49F4BD05.1080908@highend-digital.biz>
Date: Sun, 26 Apr 2009 21:59:01 +0200
From: Highend-Digital Support <support@highend-digital.biz>
User-Agent: Icedove 1.5.0.14eol (X11/20090105)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="------------060902080601000204050807"
X-Provags-ID: V01U2FsdGVkX19u4tK2l52s/4BUXdmEyAPDSyBo7mCKTzkrGBG
	GqW3oANZ6ebk+dZI56+WC1OHBBiPeza/pxaNUz/HDHtHlzCO50
	eAIi4k9akEmSw7pRi6eoA==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: conditional boot and others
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
X-List-Received-Date: Sun, 26 Apr 2009 19:59:12 -0000

This is a multi-part message in MIME format.
--------------060902080601000204050807
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

we have booting problems which we hope to overcome using grub2.
Before we dig deeper into grub2-documentation, can we get some very
brief answers to the following questions:

1) Is it possible to configure a conditional boot as described below:

if (specific-usb-device is present)
  boot specific-usb-device
else
  boot some-default-device

If yes, than 2)
In what developing state is grub2 ?
Can it already be used for a 'normal PC'?
(one known hardware only)

Last not least there is question 3:
Is there a compatibility mode to process menu.lst files from the
currently used version?

THNX, Roger

--------------060902080601000204050807
Content-Type: text/x-vcard; charset=utf-8;
 name="support.vcf"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="support.vcf"

begin:vcard
fn;quoted-printable:Highend-Digital: Digitale Empfangstechnik und Zubeh=C3=B6r
n;quoted-printable:Digitale Empfangstechnik und Zubeh=C3=B6r;Highend-Digital:
email;internet:post@highend-digital.biz
title:Dr. Roger Zimmermann
tel;work:040 66976561
tel;fax:040 6684810
note;quoted-printable:=3D=3D=3D Unsere neue Beratungsfunktion ermittelt =3D=3D=3D=0D=0A=
	* eine Anlage zugeschnitten nach Ihren Anforderungen.=0D=0A=
	* das CA-Modul f=C3=BCr den Empfang von Bezahlsendern.=0D=0A=
	* eine flexible Antennenl=C3=B6sung nach Ihrem Bedarf.=0D=0A=
	* Receiver mit Ihrer Wunschausstattung!=0D=0A=
	=3D=3D=3D http://www.highend-digital.de/advice.php =3D=3D=3D=0D=0A=
	
x-mozilla-html:FALSE
url:http://www.highend-digital.biz
version:2.1
end:vcard


--------------060902080601000204050807--


