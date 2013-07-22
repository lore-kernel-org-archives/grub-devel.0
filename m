Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V1McV-0001c1-Cc
	for mharc-grub-devel@gnu.org; Mon, 22 Jul 2013 16:22:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56839)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V1McN-0001Rt-H6
	for grub-devel@gnu.org; Mon, 22 Jul 2013 16:22:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V1McJ-0000dG-LY
	for grub-devel@gnu.org; Mon, 22 Jul 2013 16:22:03 -0400
Received: from smtpout.volny.cz ([62.44.29.26]:36086)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V1MVN-0006Gx-Tn
	for grub-devel@gnu.org; Mon, 22 Jul 2013 16:14:50 -0400
Received: from webm2.volny.internal (webm2.volny.internal [172.20.100.65])
	by smtpout.volny.cz (Postfix) with ESMTP id DBBB11E0510
	for <grub-devel@gnu.org>; Mon, 22 Jul 2013 22:14:41 +0200 (CEST)
Received: by webm2.volny.internal (Postfix, from userid 48)
	id D94E2100C6D; Mon, 22 Jul 2013 22:14:41 +0200 (CEST)
Received: from 80.121.171.238 (80.121.171.238 [80.121.171.238])
	by mail.volny.cz (mail.volny.cz [172.20.100.65]) with HTTP;
	Mon, 22 Jul 2013 22:14:41 +0200 (CEST)
MIME-Version: 1.0
Subject: =?iso-8859-2?Q?Re:_[PATCH]_Re:_[grub-devel]_loongson-2f_mini-pc_=28fuloong=29_elf_image_generation.?=
From: starous@volny.cz
X-Originating-Account: starous/volny.cz
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Mon, 22 Jul 2013 22:14:41 +0200 (CEST)
Message-ID: <754db81ef5b348866aa9285809d3889d@mail.volny.cz>
X-Mailer: Volny.cz Webmail2 2.147
X-Originating-Ip: 80.121.171.238
X-Originating-Agent: Mozilla/5.0 (Windows NT 6.0;
	rv:22.0) Gecko/20100101 Firefox/22.0
X-Webmail2-Origin: starous/volny.cz [80.121.171.238]
X-Originating-X-Forwarded-For: 80.121.171.238
X-Priority: 3
In-Reply-To: <CALUrRGfOaz=kOjmshpWqr3PJwFcrB5aB37Ewa426RtbsgjrOgw@mail.gmail.com>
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 62.44.29.26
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
X-List-Received-Date: Mon, 22 Jul 2013 20:22:09 -0000

Hi,
thanks for the test(s).

It looks like there are two possible cases:
- OHCI driver is not working on fuloong 2f
- root hub events handling is still not correct on fuloong 2f

Fortunately fuloong 2F has more or less classic serial interface so we probably can capture debug output from whole USB subsystem.
Do You have some another PC which can capture debug output from Fuloong 2f via serial cable?
If yes, we will contiue with tests at the end of week, currently I am busy.

BR,
Ales

> | Hm.
> | Could You make following additional test?
> | ...
> |
> | 4.
> | Boot the PC. During boot check this:
> | - If USB disk blinks when ls command is issued (i.e. if USB disk is
> | accessed by GRUB).
> 
> No, it doesn't.
> 
> | - If ls command output contains somewhere at least "usb(0)" or "usb(0)
> | usb(0,msdos1)" or whatever similar.
> 
> Unfortunately no.
> 
> |
> | 5.
> | Send the result to us. :-)
> 
> Done, :-)
> 
> Thanks,
> 
> -- 
> Javier.
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



