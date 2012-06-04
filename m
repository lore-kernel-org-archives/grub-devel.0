Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SbSPq-0006k6-31
	for mharc-grub-devel@gnu.org; Mon, 04 Jun 2012 04:13:30 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60265)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j-frankish@slb.com>) id 1SbSPh-0006h4-LW
	for grub-devel@gnu.org; Mon, 04 Jun 2012 04:13:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j-frankish@slb.com>) id 1SbSPX-0003oh-TC
	for grub-devel@gnu.org; Mon, 04 Jun 2012 04:13:21 -0400
Received: from sx003.ddc-nl0105.slb.com ([199.6.154.22]:33221
	helo=nl0105mta01.mail.slb.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j-frankish@slb.com>) id 1SbSPX-0003j4-Mt
	for grub-devel@gnu.org; Mon, 04 Jun 2012 04:13:11 -0400
Received: from nl0105mta01.mail.slb.com (localhost.localdomain [127.0.0.1])
	by localhost (Postfix) with SMTP id 7220C5903EB
	for <grub-devel@gnu.org>; Mon,  4 Jun 2012 08:12:47 +0000 (GMT)
Received: from NL0230MBX02N1.DIR.slb.com (nl0230exchub.mail.slb.com
	[199.6.132.7]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by nl0105mta01.mail.slb.com (Postfix) with ESMTPS id 621B159069B
	for <grub-devel@gnu.org>; Mon,  4 Jun 2012 08:12:47 +0000 (GMT)
Received: from NL0230MBX14N2.DIR.slb.com (199.6.133.31) by
	NL0230MBX02N1.DIR.slb.com (199.6.132.7) with Microsoft SMTP Server
	(TLS) id 14.1.270.1; Mon, 4 Jun 2012 10:12:47 +0200
Received: from NL0230MBX08N1.DIR.slb.com ([169.254.1.98]) by
	NL0230MBX14N2.DIR.slb.com ([169.254.2.144]) with mapi id 14.01.0270.001;
	Mon, 4 Jun 2012 10:12:47 +0200
From: John Frankish <j-frankish@slb.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: grub-efi with latest mac mini
Thread-Topic: grub-efi with latest mac mini
Thread-Index: Ac1CJ//BTWXMn7cHSiCTVS1Zbcj+Ew==
Date: Mon, 4 Jun 2012 08:12:46 +0000
Message-ID: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [199.6.133.110]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
X-Received-From: 199.6.154.22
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
X-List-Received-Date: Mon, 04 Jun 2012 08:13:27 -0000

I've been trying to get grub-efi to work with the latest mac mini.

To avoid having no way to boot if I cannot get grub-efi to work, I'm bootin=
g via rEFIt at the moment.

Grub-1.99 is installed to /mnt/sda2/efi/grub, and I can boot grub-efi via t=
he rEFIt menu, but:

1. I do not get any screen display until the linux os (3.0.21) starts to bo=
ot

2. Once booted, neither the usb mouse nor usb keyboard work


Grub-efi was installed with:

$ x86_64-grub-mkimage -O x86_64-efi -d /usr/local/lib/x86_64-grub/x86_64-ef=
i -o grub.efi -p "" part_gpt part_msdos hfsplus fat ext2 normal chain boot =
configfile linux multiboot pci lspci setpci usb_keyboard efi_gop ohci uhci =
usb video

I've use the following for the display in grub.cfg:

insmod font
loadfont /efi/grub/unicode.pf2
insmod gfxterm
set gfxmode=3Dauto
set gfxpayload=3Dkeep
terminal_output gfxterm

..and since I've used the usb module in grub-mkimage, I would have thought =
the usb keyboard/mouse would work

Any pointers would be much appreciated.

Regards
John


