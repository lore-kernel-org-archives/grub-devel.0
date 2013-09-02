Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VGOIb-00020K-La
	for mharc-grub-devel@gnu.org; Mon, 02 Sep 2013 03:11:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55405)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGOIS-000206-JF
	for grub-devel@gnu.org; Mon, 02 Sep 2013 03:11:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGOIL-00082O-5W
	for grub-devel@gnu.org; Mon, 02 Sep 2013 03:11:36 -0400
Received: from weald.air.saab.se ([136.163.212.3]:54873)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGOIK-000829-RS
	for grub-devel@gnu.org; Mon, 02 Sep 2013 03:11:29 -0400
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r827BRYp008460
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 2 Sep 2013 09:11:27 +0200
Received: from corpappl742.corp.saab.se ([136.163.101.17])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id r827BIBF001975
	for <grub-devel@gnu.org>; Mon, 2 Sep 2013 09:11:18 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.137]) by
	corpappl742.corp.saab.se ([136.163.101.17]) with mapi id 14.03.0158.001;
	Mon, 2 Sep 2013 09:11:18 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: USB 1.0/1.1 devices on modern machines with only EHCI/XHCI.
Thread-Topic: USB 1.0/1.1 devices on modern machines with only EHCI/XHCI.
Thread-Index: Ac6khhy+4ZMkjubhSL6AzAk+3ww5eQBQC2eAAHkM1CA=
Date: Mon, 2 Sep 2013 07:11:18 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C583@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C424@corpappl747.corp.saab.se>
	<522127F7.3050903@volny.cz>
In-Reply-To: <522127F7.3050903@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r827BIBF001975
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.293, required 5, BAYES_00 -0.50,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1378710679.24085@U/G57jDggQGNjqB7Ot93Rw
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Mon, 02 Sep 2013 09:11:27 +0200 (CEST)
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
X-List-Received-Date: Mon, 02 Sep 2013 07:11:43 -0000

> Hi,
> what do you mean exactly by "GRUB does not detect this device"?
> 1) Do you mean it is not listed by "usb" command?
> 2) Or do you mean it is not listed by "ls" command as disk?
>=20
> In the case 2) it is most probably caused by this: Such device is not mas=
s
> storage class device. I.e., it probably needs some additional special dri=
ver.
> You can check this by lsusb -v
> Mass storage device should have something like this (important are values=
 in
> last three rows):
> ...
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        0
>        bAlternateSetting       0
>        bNumEndpoints           2
>        bInterfaceClass         8 Mass Storage
>        bInterfaceSubClass      6 SCSI
>        bInterfaceProtocol     80 Bulk-Only
> ...
>=20
> I have Dell Latitude E6500 - there is also smart card reader (connected d=
irectly
> to UHCI controller) and its interface descriptor unfortunately looks like=
 this:
> ...
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        0
>        bAlternateSetting       0
>        bNumEndpoints           3
>        bInterfaceClass       254 Application Specific Interface
>        bInterfaceSubClass      0
>        bInterfaceProtocol      0
> ...
>=20
> Additionally - this smart card reader device is (AFAIK) also usually not
> recognized by BIOS (it is not possible to boot from this device - at leas=
t on my
> notebook).
>=20
>=20
> BR,
> Ales

Ok. :) Maybe I should explain better. :)
I am not using the Smart Card reader to boot. Just to read cards. :)
I have and am using several Smart Card Readers (not SD card. :)) in GRUB.
They are all USB 2.0.
The Broadcom 5880 that you and I have in our Dell laptops have two interfac=
es. One proprietary and one standard Smart card.
The Broadcom 5880 is USB 1.0/1.1.
I used to have Dell with a UHCI companion controller and this Broadcom devi=
ce worked just fine, just like any other smart card reader.
Now I have another Dell (E6430, core i7), _NO_ UHCI companion controller. J=
ust EHCI/XHCI. Most modern machines are like this.
The Broadcom card reader in this machine is still USB 1.0/1.1 is attached t=
hrough some translating hub.
On this machine, I can not see the Broadcom device in GRUB any more. That's=
 my problem. :)
=20
=20
> Dne 29.8.2013 09:10, Melki Christian (consultant) napsal(a):
> > Hi,
> >
> > Is there a known problem with these devices in GRUB?
> >
> > I have a core i7 based Dell Latitude 6430 with an integrated broadcom
> > smart card reader. The devices looks like it is a USB 1.0/1.1 device,
> > probably sitting behind some hub to the EHCI-controller.
> >
> > As far as I can tell, this machine does not have a companion UHCI
> > controller at all.
> >
> > GRUB does not detect this device. I had a older machine with the same
> > broadcom smart card reader but sitting on a companion controller UHCI.
> > That worked just fine.
> >
> > Regards,
> >
> > Christian
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

