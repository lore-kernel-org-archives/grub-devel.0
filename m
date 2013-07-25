Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V2Mlz-0005Z8-Bj
	for mharc-grub-devel@gnu.org; Thu, 25 Jul 2013 10:44:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41194)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V2Mlt-0005Y0-Pv
	for grub-devel@gnu.org; Thu, 25 Jul 2013 10:44:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V2Mlq-0006Tn-G6
	for grub-devel@gnu.org; Thu, 25 Jul 2013 10:44:01 -0400
Received: from mga14.intel.com ([143.182.124.37]:48153)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V2Mlq-0006TZ-4t
	for grub-devel@gnu.org; Thu, 25 Jul 2013 10:43:58 -0400
Received: from azsmga001.ch.intel.com ([10.2.17.19])
	by azsmga102.ch.intel.com with ESMTP; 25 Jul 2013 07:43:55 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.89,743,1367996400"; d="scan'208";a="336676249"
Received: from irsmsx102.ger.corp.intel.com ([163.33.3.155])
	by azsmga001.ch.intel.com with ESMTP; 25 Jul 2013 07:43:54 -0700
Received: from irsmsx153.ger.corp.intel.com (163.33.192.75) by
	IRSMSX102.ger.corp.intel.com (163.33.3.155) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Thu, 25 Jul 2013 15:43:53 +0100
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.157]) by
	IRSMSX153.ger.corp.intel.com ([169.254.9.218]) with mapi id
	14.03.0123.003; Thu, 25 Jul 2013 15:43:53 +0100
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: Some questions about GRUB
Thread-Topic: Some questions about GRUB
Thread-Index: Ac6IdaCw1mFaPENdTAWTgWtwKxAl2wAC73sAAC/9/7A=
Date: Thu, 25 Jul 2013 14:43:53 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B0D4F6A@IRSMSX104.ger.corp.intel.com>
References: <67BFA875989E5748A862DFF55409F2A21B0D4B5C@IRSMSX104.ger.corp.intel.com>
	<51EFFEDE.60202@gmail.com>
In-Reply-To: <51EFFEDE.60202@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [163.33.239.180]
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
X-List-Received-Date: Thu, 25 Jul 2013 14:44:05 -0000

Dobrii denj/Hello Vladimir,

Your advices definitely move me forward, but I was not able still to boot t=
o grub. The good thing, I see that postcodes changed. It was hanging to 0x0=
0F8, now it is hanging at 0x00EE! Definitely, some progress.

I changed my /etc/default/grub file to the following:
GRUB_SERIAL_COMMAND=3D"serial --unit=3D0 --speed=3D115200"
GRUB_TERMINAL_INPUT=3D"usb_keyboard"
GRUB_TERMINAL_OUTPUT=3D"serial vga_text"

I use grub_2.00 from tarball I found on grub.org . I tried to adopt your le=
ngthy command, and here is what I have got:

pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O i386-=
coreboot -o ~/projects/payload.elf --modules=3D'ahci ehci usbms part_msdos =
ext2 fat at_keyboard part_gpt'

It does not recognize modules: usbserial, usbdebug and cbfs
It does not recognize command: --install-modules=3D'...
It does not recognize commands: --fonts=3D --themes=3D --locales

It built for me payload.elf appr. 1.7M size. Good sign. I guess, it is misc=
onfiguration which keeps me off the guard.

Do you have your command used/implemented maybe for latest grub (version 2.=
17??)? How I can get the latest released tarball (I see only 2.00). Can I u=
se git clone command from your repo to clone latest grub source code snapsh=
ot?

Commands from http://www.gnu.org/software/grub/grub-download.html I do not =
understand, and they don't work for me.

Thank you,
Zoran
_______
Most of The Time you should be "intel inside" to be capable to think "out o=
f the box".


-----Original Message-----
From: grub-devel-bounces+zoran.stojsavljevic=3Dintel.com@gnu.org [mailto:gr=
ub-devel-bounces+zoran.stojsavljevic=3Dintel.com@gnu.org] On Behalf Of Vlad=
imir 'f-coder/phcoder' Serbinenko
Sent: Wednesday, July 24, 2013 6:21 PM
To: The development of GNU GRUB
Subject: Re: Some questions about GRUB

On 24.07.2013 15:56, Stojsavljevic, Zoran wrote:
> Spasibo/Thank you, Andrey,
>
> I understand. I am not able to set VGA mode somehow on Coreboot. I got th=
e file core.elf after doing grub-install command (in /boot/grub/i386-corebo=
ot/ directory), so I am using this file as a payload to Coreboot (have no i=
dea if this is the correct approach)!?
>
You shouldn't use grub-install with coreboot. Here is my command:
pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O i386-=
coreboot -o ~/x201coreboot/coreboot/payload.elf --modules=3D'ahci ehci usbm=
s part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs' --insta=
ll-modules=3D'ls linux search configfile normal cbtime cbls memrw iorw mini=
cmd lsmmap lspci halt reboot hexdump pcidump setpci lsacpi boottime chain' =
--fonts=3D --themes=3D --locales=3D -d grub-core/ boot/grub/grub.cfg

To be run from your compile directory. You may need ohci/uhci modules, pata=
 or appropriate filesystems.
> What I have on my /etc/default/grub file is the following:
> GRUB_SERIAL_COMMAND=3D"serial --unit=3D0 --speed=3D115200"
> GRUB_TERMINAL_INPUT=3D"console serial"
> GRUB_TERMINAL_OUTPUT=3D"console serial vga_text"
>
There is no "console" on coreboot. Only vga_text for output and at_keyboard=
/usb_keyboard for input. Most likely you don't have appropriate modules in =
core.img for your install (I'm not sure it adds *hci/pata modules on corebo=
ot the way it should)
> Still not able to bring it to grub> prompt... Neither on serial =

> console. :(
>
> I have yet another question to all of you: Have anybody of you tried boot=
ing Win7 or Win8 using Coreboot or U-Boot?

You need to use either SeaBIOS or EFI for this. I launch seabios from GRUB.=
 In my GRUB menu I have a choice between loading Linux or FreeBSD directly =
or go through SeaBIOS which allows i.a. go to windows (7 or 8 would both wo=
rk this way).
I have also other entries like OFW but their usefulness is limited.

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel
Intel GmbH
Dornacher Strasse 1
85622 Feldkirchen/Muenchen, Deutschland
Sitz der Gesellschaft: Feldkirchen bei Muenchen
Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk
Registergericht: Muenchen HRB 47456
Ust.-IdNr./VAT Registration No.: DE129385895
Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052


