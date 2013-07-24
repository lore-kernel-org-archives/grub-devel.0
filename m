Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V1zZ4-0000Gs-Gb
	for mharc-grub-devel@gnu.org; Wed, 24 Jul 2013 09:57:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36194)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V1zYw-0000Et-09
	for grub-devel@gnu.org; Wed, 24 Jul 2013 09:57:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V1zYo-0008Do-D5
	for grub-devel@gnu.org; Wed, 24 Jul 2013 09:57:05 -0400
Received: from mga14.intel.com ([143.182.124.37]:31058)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V1zYo-0008DM-56
	for grub-devel@gnu.org; Wed, 24 Jul 2013 09:56:58 -0400
Received: from azsmga002.ch.intel.com ([10.2.17.35])
	by azsmga102.ch.intel.com with ESMTP; 24 Jul 2013 06:56:56 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.89,735,1367996400"; d="scan'208";a="272572426"
Received: from irsmsx101.ger.corp.intel.com ([163.33.3.153])
	by AZSMGA002.ch.intel.com with ESMTP; 24 Jul 2013 06:56:55 -0700
Received: from irsmsx151.ger.corp.intel.com (163.33.192.59) by
	IRSMSX101.ger.corp.intel.com (163.33.3.153) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Wed, 24 Jul 2013 14:56:54 +0100
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.157]) by
	IRSMSX151.ger.corp.intel.com ([169.254.4.10]) with mapi id
	14.03.0123.003; Wed, 24 Jul 2013 14:56:54 +0100
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Some questions about GRUB
Thread-Topic: Some questions about GRUB
Thread-Index: Ac6IdaCw1mFaPENdTAWTgWtwKxAl2w==
Date: Wed, 24 Jul 2013 13:56:54 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B0D4B5C@IRSMSX104.ger.corp.intel.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [163.33.239.182]
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.182.124.37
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
X-List-Received-Date: Wed, 24 Jul 2013 13:57:13 -0000

Spasibo/Thank you, Andrey,

I understand. I am not able to set VGA mode somehow on Coreboot. I got the =
file core.elf after doing grub-install command (in /boot/grub/i386-coreboot=
/ directory), so I am using this file as a payload to Coreboot (have no ide=
a if this is the correct approach)!?

What I have on my /etc/default/grub file is the following:
GRUB_SERIAL_COMMAND=3D"serial --unit=3D0 --speed=3D115200"
GRUB_TERMINAL_INPUT=3D"console serial"
GRUB_TERMINAL_OUTPUT=3D"console serial vga_text"

Still not able to bring it to grub> prompt... Neither on serial console. :(

I have yet another question to all of you: Have anybody of you tried bootin=
g Win7 or Win8 using Coreboot or U-Boot? I guess, this is NOT possible, sin=
ce there must be compatible UEFI BIOS, which will boot to Win7/Win8 loader,=
 or to UEFI compatible GRUB.

Any thoughts about last question?

Thank you,
Zoran
_______
Most of The Time you should be "intel inside" to be capable to think "out o=
f the box".

Intel GmbH
Dornacher Strasse 1
85622 Feldkirchen/Muenchen, Deutschland
Sitz der Gesellschaft: Feldkirchen bei Muenchen
Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk
Registergericht: Muenchen HRB 47456
Ust.-IdNr./VAT Registration No.: DE129385895
Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052


