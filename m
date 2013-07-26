Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V2jyS-000818-8k
	for mharc-grub-devel@gnu.org; Fri, 26 Jul 2013 11:30:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57225)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V2jyO-0007tF-5z
	for grub-devel@gnu.org; Fri, 26 Jul 2013 11:30:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V2jyM-0003Ce-Ii
	for grub-devel@gnu.org; Fri, 26 Jul 2013 11:30:28 -0400
Received: from smtp.volny.cz ([2001:4de8:71c:62::33]:53014)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V2jyM-0003Bb-8K
	for grub-devel@gnu.org; Fri, 26 Jul 2013 11:30:26 -0400
Received: from [192.168.6.11] (unknown [193.86.90.90])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: starous@volny.cz)
	by smtp.volny.cz (Postfix) with ESMTPSA id 21322260A8F
	for <grub-devel@gnu.org>; Fri, 26 Jul 2013 17:30:18 +0200 (CEST)
Message-ID: <51F2960A.6030805@volny.cz>
Date: Fri, 26 Jul 2013 17:30:18 +0200
From: =?windows-1252?Q?Ale=9A_Nesrsta?= <starous@volny.cz>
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
	<51E00C7F.6080700@gmail.com> <51E45E19.6080401@volny.cz>
	<51E59E32.4080608@volny.cz> <51E59EFE.6080301@volny.cz>
	<51E81366.10804@volny.cz>
	<CALUrRGcBdVTyi6Ppo2sOsE8kCAVCNiHNABqrS5SewBqr6uTBBg@mail.gmail.com>
	<51EB078D.3070303@volny.cz>
	<CALUrRGeeL2VCjZW+oPBjA3KKzoBHp2LKNpm55rxOU-y2tfDG4Q@mail.gmail.com>
	<51EBFE3F.2020509@volny.cz>
	<CALUrRGfOaz=kOjmshpWqr3PJwFcrB5aB37Ewa426RtbsgjrOgw@mail.gmail.com>
	<754db81ef5b348866aa9285809d3889d@mail.volny.cz>
In-Reply-To: <754db81ef5b348866aa9285809d3889d@mail.volny.cz>
Content-Type: text/plain; charset=windows-1252; format=flowed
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
X-List-Received-Date: Fri, 26 Jul 2013 15:30:30 -0000

Hi Javier,

probably last chance to find the reason of Your GRUB USB keyboard 
trouble is the debugging.

I don't know how much debugging experience do You have, so there is 
short "manual" what You need to have/to do:

1.
You'll need to have some another computer with serial port (or working 
USB to serial converter) and serial null-modem cable.

2.
You should connect serial port of Fuloong 2F with second computer by 
null-modem serial cable.

3.
You should configure properly serial port on second PC to be:
speed 9600
data bits 8
stop bits 1
parity none
HW handshake none
SW handshake none
(no echo)

e.g. on Linux it should be enough to run for port /dev/ttyS0 (as root or 
via sudo):
stty -F /dev/ttyS0 9600 -echo
(Be sure that serial port is not used by some another application, like 
e.g. UPS daemon "nut" etc.)

4.
Start capturing on second PC, e.g. on Linux simply by:
cat /dev/ttyS0 > capture_file

5.
Prepare Fuloong 2F for debugging:

- we try to use Your "normal" image in first debugging try, i.e. image 
with both OHCI and EHCI modules

- add "serial" module into Your GRUB image if it is not already there

- add following three commands BEFORE "insmod ohci" in grub.cfg, i.e. it 
should look like that:
...
serial
terminal_output console serial
debug=all
insmod ohci
insmod ehci
...

- if You will have connected USB disk as I recommend below, add also 
"ls" command AFTER "insmod ehci" (similarly as in previous test), i.e. 
it should look finally like that:
...
serial
terminal_output console serial
debug=all
insmod ohci
insmod ehci
ls
...


6.
Connect USB keyboard (and possibly also USB disk) to Fuloong 2F and
boot GRUB.

You should see lot of scrolling debugging texts during GRUB booting (and 
the same texts should be included in capture file on second PC).

Be patient - the booting of GRUB takes long time when debugging via 
serial line is enabled (specially with "all").
If all USB related things are OK, the debugging output will never stop - 
but You can stop capturing after approx. at least one or maybe better 
two minute(s) or more.
If the debugging texts stops (it should not normally happen), then You 
can stop capturing also.

7.
Send captured debugging text to me.


I hope I didn't forget any important part and I didn't write any 
nonsense in "manual" above and You will have not problem with debugging 
and capturing...

BR,
Ales


> Hi,
> thanks for the test(s).
>
> It looks like there are two possible cases:
> - OHCI driver is not working on fuloong 2f
> - root hub events handling is still not correct on fuloong 2f
>
> Fortunately fuloong 2F has more or less classic serial interface so we probably can capture debug output from whole USB subsystem.
> Do You have some another PC which can capture debug output from Fuloong 2f via serial cable?
> If yes, we will contiue with tests at the end of week, currently I am busy.
>
> BR,
> Ales
>
>> | Hm.
>> | Could You make following additional test?
>> | ...
>> |
>> | 4.
>> | Boot the PC. During boot check this:
>> | - If USB disk blinks when ls command is issued (i.e. if USB disk is
>> | accessed by GRUB).
>>
>> No, it doesn't.
>>
>> | - If ls command output contains somewhere at least "usb(0)" or "usb(0)
>> | usb(0,msdos1)" or whatever similar.
>>
>> Unfortunately no.
>>
>> |
>> | 5.
>> | Send the result to us. :-)
>>
>> Done, :-)
>>
>> Thanks,
>>
>> --
>> Javier.
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

