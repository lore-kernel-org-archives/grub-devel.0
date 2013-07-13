Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Uy4Gn-0001xQ-0i
	for mharc-grub-devel@gnu.org; Sat, 13 Jul 2013 14:10:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36866)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1Uy4Gi-0001th-Tj
	for grub-devel@gnu.org; Sat, 13 Jul 2013 14:10:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1Uy4Gh-0006FR-CJ
	for grub-devel@gnu.org; Sat, 13 Jul 2013 14:10:04 -0400
Received: from smtp.volny.cz ([2001:4de8:71c:62::33]:41773)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1Uy4Gh-00068D-1j
	for grub-devel@gnu.org; Sat, 13 Jul 2013 14:10:03 -0400
Received: from [192.168.6.11] (unknown [193.86.90.90])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: starous@volny.cz)
	by smtp.volny.cz (Postfix) with ESMTPSA id C1561260DCB
	for <grub-devel@gnu.org>; Sat, 13 Jul 2013 20:09:55 +0200 (CEST)
Message-ID: <51E197FC.7060905@volny.cz>
Date: Sat, 13 Jul 2013 20:10:04 +0200
From: =?UTF-8?B?QWxlxaEgTmVzcnN0YQ==?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130625 Thunderbird/17.0.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E02E16.5020404@volny.cz>
	<51E10C46.2070605@gmail.com>
In-Reply-To: <51E10C46.2070605@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:4de8:71c:62::33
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
X-List-Received-Date: Sat, 13 Jul 2013 18:10:07 -0000

Hi Vladimir,

thanks for the info.

I wanted to try some experiments with this new version, but,=20
unfortunately, something is probably bad in trunk - there is no=20
accessible any disk device after "insmod <driver>" ("ls" does not list=20
any device, only empty line).

<driver> can be (maybe) anything, I tried ehci, uhci, ohci and (non USB=20
driver) ahci.
I.e., problem is not related to USB drivers only.
For the first look it sounds like there is maybe something wrong with=20
insmod command itself.
(I built GRUB from latest trunk on 64-bit Arch Linux.)

BR,
Ales

Dne 13.7.2013 10:13, Vladimir '=CF=86-coder/phcoder' Serbinenko napsal(a)=
:
> On 12.07.2013 18:25, Ale=C5=A1 Nesrsta wrote:
>> Hi Vladimir,
>>
>> - what was the reason of the OHCI problem on Loongson?
>> (I don't see any details of solution below nor the patch... ?)
>>
> It was bad handling of root ports. My standard system has only EHCI+RMH
> so root port isn't accessible and is never hotplugged. This was
> introduced by USB init speed-up series
>> BR,
>> Ales
>>
>> Dne 12.7.2013 16:02, Vladimir '=CF=86-coder/phcoder' Serbinenko napsal=
(a):
>>> I fixed the usb keyboard bug on fuloong. Looks like some "antivirus"
>>> software blocked my message with GRUB binary. Also thers is grub.elf
>>> (from 2.00~rc1) in downloads section.
>>> On 03.11.2012 22:34, Javier Vasquez wrote:
>>>> On Tue, Oct 30, 2012 at 2:14 PM, Ale=C5=A1 Nesrsta <starous@volny.cz
>>>> <mailto:starous@volny.cz>> wrote:
>>>>
>>>>     Javier Vasquez p=C3=AD=C5=A1e v Po 29. 10. 2012 v 17:03 -0600:
>>>>      > > According to USB keyboard: Maybe it sounds funny, but try
>>>> this,
>>>>     please:
>>>>      > > Unplug and plug again keyboard when GRUB is loaded.
>>>>      > > Does it help?
>>>>      > >
>>>>      > > BR
>>>>      > > Ales
>>>>      >
>>>>      >
>>>>      > Thanks, I tried, and it didn't work, :-(
>>>>      >
>>>>      > BTW, forgot to menion that I also tried adding usb and
>>>>     usb_keyboard as
>>>>      > GRUB_PRELOAD_MODULES (grub.cfg has the corresponding insmod
>>>>     statements
>>>>      > at the beginning), and that didn't work.  That's the current
>>>> setup
>>>>      > actually...
>>>>      >
>>>>      > Thanks,
>>>>      >
>>>>     OK, so it will be some another case.
>>>>
>>>>     There will be helpful additional information - does work USB at
>>>> all?
>>>>     I.e. when You connect e.g. USB flasdisk, is it working, can You
>>>> use it
>>>>     in GRUB?
>>>>     (Sorry if it is not possible to try such situation, I never seen
>>>>     loongson (fuloong) mini-pc...)
>>>>
>>>>
>>>> No, it does not work.  pmon handles it correctly, but grub provides =
the
>>>> error disk not found, :-(
>>>>
>>>>
>>>>     Another thing - You mentioned You used OHCI GRUB driver. As I
>>>> see on
>>>>
>>>> http://www.lemote.com/en/products/mini-computer/2010/0310/111.html ,
>>>>     there is mentioned USB 2.0, i.e. it should be probably EHCI
>>>> controller
>>>>     - ?
>>>>
>>>>
>>>> I also generated image including the ehci module, and it didn't make=
 a
>>>> change...
>>>>
>>>>     (OHCI is USB 1.1 controller - but it could be used together with
>>>> USB 2.0
>>>>     EHCI as so called companion controller).
>>>>     Is it possible that Your Mini-PC has USB 2.0 only (i.e. EHCI)
>>>> controller
>>>>     (without companion controller)?
>>>>     Are somewhere available more detailed information about Your
>>>> loongson-2f
>>>>     Mini-PC HW?
>>>>
>>>>
>>>> I'm attaching more information about the mini-pc...  Notice dmesg
>>>> indicates linux used ohci for this device without problems:
>>>>
>>>> % uname -a
>>>> Linux mini-1 3.2.0-4-loongson-2f #1 Debian 3.2.32-1 mips64 GNU/Linux
>>>>
>>>> % dmesg
>>>> ...
>>>> [    6.820000] usb 2-2: new low-speed USB device number 3 using
>>>> ohci_hcd
>>>> [    7.048000] usb 2-2: New USB device found, idVendor=3D04d9,
>>>> idProduct=3D1702
>>>> [    7.052000] usb 2-2: New USB device strings: Mfr=3D1, Product=3D2=
,
>>>> SerialNumber=3D0
>>>> [    7.056000] usb 2-2: Product: USB Keyboard
>>>> [    7.060000] usb 2-2: Manufacturer:
>>>> [    7.100000] input:   USB Keyboard as
>>>> /devices/pci0000:00/0000:00:0e.4/usb2/2-2/2-2:1.0/input/input1
>>>> [    7.116000] generic-usb 0003:04D9:1702.0002: input,hidraw1: USB H=
ID
>>>> v1.10 Keyboard [  USB Keyboard] on usb-0000:00:0e.4-2/input0
>>>> [    7.144000] input:   USB Keyboard as
>>>> /devices/pci0000:00/0000:00:0e.4/usb2/2-2/2-2:1.1/input/input2
>>>> [    7.152000] generic-usb 0003:04D9:1702.0003: input,hidraw2: USB H=
ID
>>>> v1.10 Device [  USB Keyboard] on usb-0000:00:0e.4-2/input1
>>>> ...
>>>>
>>>> I'm attaching several logs and info, including dmsg output...
>>>>
>>>>
>>>>     BR,
>>>>     Ales
>>>>
>>>>
>>>> Thanks,
>>>>
>>>> --
>>>> Javier.
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

