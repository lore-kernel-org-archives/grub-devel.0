Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V0vZO-0007Pa-GT
	for mharc-grub-devel@gnu.org; Sun, 21 Jul 2013 11:29:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56657)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V0vZL-0007OV-Qs
	for grub-devel@gnu.org; Sun, 21 Jul 2013 11:29:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V0vZJ-0005ED-WE
	for grub-devel@gnu.org; Sun, 21 Jul 2013 11:29:07 -0400
Received: from smtp.volny.cz ([2001:4de8:71c:62::33]:52885)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V0vZJ-0005DQ-PY
	for grub-devel@gnu.org; Sun, 21 Jul 2013 11:29:05 -0400
Received: from [192.168.6.11] (unknown [193.86.90.90])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: starous@volny.cz)
	by smtp.volny.cz (Postfix) with ESMTPSA id 476D7260A78
	for <grub-devel@gnu.org>; Sun, 21 Jul 2013 17:29:03 +0200 (CEST)
Message-ID: <51EBFE3F.2020509@volny.cz>
Date: Sun, 21 Jul 2013 17:29:03 +0200
From: =?UTF-8?B?QWxlxaEgTmVzcnN0YQ==?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130625 Thunderbird/17.0.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image
	generation.
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E45E19.6080401@volny.cz>
	<51E59E32.4080608@volny.cz> <51E59EFE.6080301@volny.cz>
	<51E81366.10804@volny.cz>
	<CALUrRGcBdVTyi6Ppo2sOsE8kCAVCNiHNABqrS5SewBqr6uTBBg@mail.gmail.com>
	<51EB078D.3070303@volny.cz>
	<CALUrRGeeL2VCjZW+oPBjA3KKzoBHp2LKNpm55rxOU-y2tfDG4Q@mail.gmail.com>
In-Reply-To: <CALUrRGeeL2VCjZW+oPBjA3KKzoBHp2LKNpm55rxOU-y2tfDG4Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Sun, 21 Jul 2013 15:29:09 -0000


>> Hm, it's pity. So, there is at least one additional bug somewhere... :-(
>>
>> ...
>> Could You test if Your keyboard will work on fuloong when You use only
>> OHCI module (don't include/load EHCI module in GRUB)?
>> (EHCI module is not needed for USB keyboard in the case when keyboard is
>> connected to root port - and it is Your case, according to Your lsusb
>> output.)
>
> It doesn't work either, :-(

Hm.
Could You make following additional test?

1.
Use the image with OHCI only module as in last OHCI-only test.

2.
Modify grub.cfg in this way:
Add "ls" command immediately after "insmod ohci", i.e.
...
insmod ohci
ls
...

3.
Switch off the PC.
Connect to some USB port some working USB disk (e.g. any flash disk with 
one partition with some filesystem).

4.
Boot the PC. During boot check this:
- If USB disk blinks when ls command is issued (i.e. if USB disk is 
accessed by GRUB).
- If ls command output contains somewhere at least "usb(0)" or "usb(0) 
usb(0,msdos1)" or whatever similar.

5.
Send the result to us. :-)

BR,
Ales

