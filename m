Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zo6Of-0003vX-5S
	for mharc-grub-devel@gnu.org; Mon, 19 Oct 2015 05:06:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59170)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart.Weaver@datapath.co.uk>) id 1Zo6OQ-0003t5-59
	for grub-devel@gnu.org; Mon, 19 Oct 2015 05:06:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Stuart.Weaver@datapath.co.uk>) id 1Zo6OJ-0004v0-OR
	for grub-devel@gnu.org; Mon, 19 Oct 2015 05:06:10 -0400
Received: from mail1.bemta3.messagelabs.com ([195.245.230.167]:62188)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart.Weaver@datapath.co.uk>) id 1Zo6OJ-0004uY-Eb
	for grub-devel@gnu.org; Mon, 19 Oct 2015 05:06:03 -0400
Received: from [85.158.137.19] by server-7.bemta-3.messagelabs.com id
	08/D4-16965-972B4265; Mon, 19 Oct 2015 09:06:01 +0000
X-Env-Sender: Stuart.Weaver@datapath.co.uk
X-Msg-Ref: server-13.tower-39.messagelabs.com!1445245548!374777!1
X-Originating-IP: [77.107.122.35]
X-StarScan-Received: 
X-StarScan-Version: 7.19.2; banners=datapath.co.uk,-,-
X-VirusChecked: Checked
Received: (qmail 11159 invoked from network); 19 Oct 2015 09:05:48 -0000
Received: from unknown (HELO LEICESTER.internal.datapath.co.uk) (77.107.122.35)
	by server-13.tower-39.messagelabs.com with AES128-SHA256 encrypted SMTP;
	19 Oct 2015 09:05:48 -0000
Received: from LEICESTER.internal.datapath.co.uk ([::1]) by
	LEICESTER.internal.datapath.co.uk ([::1]) with mapi id 14.03.0248.002;
	Mon, 19 Oct 2015 10:05:48 +0100
From: Stuart Weaver <Stuart.Weaver@datapath.co.uk>
To: "abranches@gmail.com" <abranches@gmail.com>
Subject: RE: Grub-devel Digest, Vol 140, Issue 25
Thread-Topic: Grub-devel Digest, Vol 140, Issue 25
Thread-Index: AQHRCPT82f1+2nAOR06dxZNtLsUQGp5yfoDg
Date: Mon, 19 Oct 2015 09:05:47 +0000
Message-ID: <2DCC166D4F5C8443941662E1E67FD5C178724F92@LEICESTER.internal.datapath.co.uk>
References: <mailman.61.1445097638.27006.grub-devel@gnu.org>
In-Reply-To: <mailman.61.1445097638.27006.grub-devel@gnu.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.20.0.187]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 195.245.230.167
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
X-List-Received-Date: Mon, 19 Oct 2015 09:06:22 -0000

Hi Manoel,

Many thanks for your detailed answer and quick response! I've looked into =
using this but I don't think it will stop the root problem of GRUB loading=
 the wrong grub.cfg file. Is there a way of using the 'search' command bef=
ore GRUB has loaded a grub.cfg and therefore use the same command to look =
for the grub.cfg?=20

To reiterate,=20

1. If both eMMC and USB are connected and from the BIOS I choose to boot i=
nto the USB, I would expect the BIOS to load GRUB and GRUB to load the gru=
b.cfg on the USB... And that is exactly what happens. However...

2. If both eMMC and USB are connected and from the BIOS I choose to boot i=
nto the eMMC I would expect the BIOS to load GRUB and GRUB to load the gru=
b.cfg on the eMMC... Unfortunately the BIOS loads GRUB on the eMMC (correc=
t) but GRUB loads the grub.cfg from the USB, not the eMMC.

I would like to keep the two systems as separate as possible and let the B=
IOS choose which system to boot. Is this possible?=20

Regards,
Stuart


>Date: Fri, 16 Oct 2015 22:54:51 +0000
>From: Manoel Rebelo Abranches <abranches@gmail.com>
>To: The development of GNU GRUB <grub-devel@gnu.org>
>Subject: Re: disk/device enumeration within grub
>Message-ID:
>=09<CABUX+5up_BEC-
>e9iYay3qa4K+boMvzK=3DDZUnsvO41nCtfp4ZQw@mail.gmail.com>
>Content-Type: text/plain; charset=3D"utf-8"
>
>As stated in documentation
>http://www.gnu.org/software/grub/manual/grub.html#Multi_002dboot-
>manual-config
>and
>hilighted below, you should use UUID instead of the  hdx.
>
>Argument to search after ?label is FS LABEL. You can also use UUIDs with =
?fs-
>uuid UUID instead of ?label LABEL. You could also use direct root=3Dhd0,m=
sdosX
>but this is not recommended due to device name instability.
>
>Regards,
>Manoel R. Abranches
>
>On Fri, Oct 16, 2015 at 11:00 AM Stuart Weaver
><Stuart.Weaver@datapath.co.uk>
>wrote:
>
>> Hi all,
>>
>>
>>
>> My current setup is a device that has eMMC and occasionally a USB both
>> with GRUB installed on them via Yocto. All are EFI on an x64 system.
>>
>>
>>
>> 1.       When the USB is disconnected the device boots into the eMMC
>>
>> 2.       When the USB is connected and chosen via the BIOS, the device
>> boots into the USB
>>
>> 3.       When the USB is connected and eMMC is chosen via the BIOS, GRU=
B
>> is loaded from the eMMC (checked by deleting the bootx64.efi file on
>> USB) but chooses the USB grub.cfg file and hence boots into USB
>>
>> 4.       When USB boot is disabled in BIOS it will load GRUB from eMMC
>> (checked by deleting the bootx64.efi file on USB) but chooses the USB
>> grub.cfg file and hence boots into USB
>>
>>
>>
>> When I go to the grub commandline I can see that:
>>
>>
>>
>> 1.       When USB is disconnected, eMMC appears as (hd0)
>>
>> 2.       When USB is connected, USB appears as (hd0) and eMMC appears a=
s
>> (hd1)
>>
>>
>>
>> I?ve tried trawling the internet and documentation but can?t seem to
>> find anything detailing how grub enumerates devices. Obviously I would
>> like grub to look for the grub.cfg file from the device it booted from
>> but can?t seem to find a solution at the moment!
>>
>>
>>
>> Could someone detail/point to the process of how grub does the
>> enumeration (is the information passed through from the BIOS?) and
>> whether USB booting can be blocked for the grub that is on the eMMC?
>>
>>
>>
>> Best Regards,
>>
>> Stuart
>>
>>
>___________________________________________________________
>___________
>> This email has been scanned by the Symantec Email Security.cloud servic=
e.
>> For more information please visit http://www.symanteccloud.com
>>
>___________________________________________________________
>___________
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>

______________________________________________________________________
This email has been scanned by the Symantec Email Security.cloud service.
For more information please visit http://www.symanteccloud.com
______________________________________________________________________

