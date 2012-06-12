Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SeG3z-0006MT-MQ
	for mharc-grub-devel@gnu.org; Mon, 11 Jun 2012 21:38:31 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35097)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j-frankish@slb.com>) id 1SeG3x-0006MJ-1V
	for grub-devel@gnu.org; Mon, 11 Jun 2012 21:38:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j-frankish@slb.com>) id 1SeG3v-0005Ly-Ab
	for grub-devel@gnu.org; Mon, 11 Jun 2012 21:38:28 -0400
Received: from sx004.ddc-nl0105.slb.com ([199.6.154.23]:53138
	helo=nl0105mta02.mail.slb.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j-frankish@slb.com>) id 1SeG3v-0005Kz-4o
	for grub-devel@gnu.org; Mon, 11 Jun 2012 21:38:27 -0400
Received: from nl0105mta02.mail.slb.com (localhost.localdomain [127.0.0.1])
	by localhost (Postfix) with SMTP id 90F76364D5F
	for <grub-devel@gnu.org>; Tue, 12 Jun 2012 01:38:07 +0000 (GMT)
Received: from NL0230MBX02N1.DIR.slb.com (nl0230exchub.mail.slb.com
	[199.6.132.7]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by nl0105mta02.mail.slb.com (Postfix) with ESMTPS id 8291C36440A
	for <grub-devel@gnu.org>; Tue, 12 Jun 2012 01:38:07 +0000 (GMT)
Received: from NL0230MBX11N1.DIR.slb.com (199.6.132.25) by
	NL0230MBX02N1.DIR.slb.com (199.6.132.7) with Microsoft SMTP Server
	(TLS) id 14.1.270.1; Tue, 12 Jun 2012 03:38:23 +0200
Received: from NL0230MBX08N1.DIR.slb.com ([169.254.1.98]) by
	NL0230MBX11N1.DIR.slb.com ([169.254.1.188]) with mapi id 14.01.0270.001;
	Tue, 12 Jun 2012 03:38:23 +0200
From: John Frankish <j-frankish@slb.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Boot dell in uefi mode from usb stick
Thread-Topic: Boot dell in uefi mode from usb stick
Thread-Index: Ac1IOsWS255Yr0TuSX+vHWPaDK6nEQ==
Date: Tue, 12 Jun 2012 01:38:22 +0000
Message-ID: <654DF80AD31A344E93DBCC6280BD6DEF4ADA8783@NL0230MBX08N1.DIR.slb.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [199.6.155.15]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
X-Received-From: 199.6.154.23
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
X-List-Received-Date: Tue, 12 Jun 2012 01:38:30 -0000

I'm not sure if this is possible, but I've been trying to boot a dell lapto=
p (latitude e6220) in uefi mode from a usb stick without success.

Using:

$ sudo grub-install --target=3Dx86_64-efi --boot-directory=3D/mnt/sdc1/efi =
--removable
Installation finished. No error reported.

..but on booting the dell in uefi mode, no bootable device is found. Needle=
ss to say, it will boot from a usb stick in legacy bios mode.

Does anybody know if the above is possible?


