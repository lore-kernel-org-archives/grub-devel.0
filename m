Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVd3X-0003J6-A2
	for mharc-grub-devel@gnu.org; Mon, 14 Oct 2013 03:59:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37596)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VVd3M-0003HP-GZ
	for grub-devel@gnu.org; Mon, 14 Oct 2013 03:59:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VVd3D-0001Ol-TN
	for grub-devel@gnu.org; Mon, 14 Oct 2013 03:59:00 -0400
Received: from weald.air.saab.se ([136.163.212.3]:36365)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VVd3D-0001NG-J4
	for grub-devel@gnu.org; Mon, 14 Oct 2013 03:58:51 -0400
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r9E7wc4E008804
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 14 Oct 2013 09:58:38 +0200
Received: from corpappl743.corp.saab.se ([136.163.101.18])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id r9E7wTHe007453
	for <grub-devel@gnu.org>; Mon, 14 Oct 2013 09:58:29 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.152]) by
	corpappl743.corp.saab.se ([136.163.101.18]) with mapi id 14.03.0158.001;
	Mon, 14 Oct 2013 09:58:28 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: EHCI handoff & AMI BIOS EHCI Handoff support.
Thread-Topic: EHCI handoff & AMI BIOS EHCI Handoff support.
Thread-Index: Ac7IsXlpSNHNZD30RN2tf4lo7t9zOw==
Date: Mon, 14 Oct 2013 07:58:28 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F92A97B@corpappl747.corp.saab.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r9E7wTHe007453
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.293, required 5, BAYES_00 -0.50,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1382342309.3013@a/ooCYQZghDkLncakAiBVA
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Mon, 14 Oct 2013 09:58:38 +0200 (CEST)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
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
X-List-Received-Date: Mon, 14 Oct 2013 07:59:09 -0000

Hi.

Im having trouble on one machine which has an AMI-BIOS with a function call=
ed "EHCI Handoff support". Sometimes the machine hangs in usb controller in=
it.
Technically I think the function is meant to support OS without proper hand=
off support (windows xp pre sp2 or something). The problem is that I dont k=
now how they do it.
USB Legacy support is meant to be disabled once OS gets EHCI control otherw=
ise all hell will break loose with two drivers managing one EHCI controller=
.
This function (I think) makes BIOS set OS_OWNED bit and release the control=
 once it thinks someone is trying to manage the controller besides BIOS.
The problem (again, I think) is that GRUB does not do anything if the OS_OW=
NED flag is set thereby sending no signal at all, relying on BIOS getting i=
t right to stop playing with the controller.
A solution would be in EHCI initialization instead of doing:

if (usblegsup & GRUB_EHCI_BIOS_OWNED)

it should be:

if (usblegsup & (GRUB_EHCI_BIOS_OWNED || GRUB_EHCI_OS_OWNED))

because technically, GRUB is running and nothing really should matter.
We could even do:

if (usblegsup) { ...}

Because all cases are the same. We need to send a signal, no matter the sta=
te of the current settings.
The relevant part is to test the settings once the signal has been sent, it=
 should contain GRUB_EHCI_OS_OWNED only.
But I think we cannot ignore to write the register even if it's already set=
 because of the above specified function.

regards,
Christian

