Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V1jmT-0003Y7-W0
	for mharc-grub-devel@gnu.org; Tue, 23 Jul 2013 17:06:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44110)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V1jmP-0003Wk-GR
	for grub-devel@gnu.org; Tue, 23 Jul 2013 17:05:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V1jmN-0001ah-Rt
	for grub-devel@gnu.org; Tue, 23 Jul 2013 17:05:57 -0400
Received: from smtpout.volny.cz ([2001:4de8:71c:62::34]:53944)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1V1jmN-0001aC-Hd
	for grub-devel@gnu.org; Tue, 23 Jul 2013 17:05:55 -0400
Received: from webm1.volny.internal (webm1.volny.internal [172.20.100.64])
	by smtpout.volny.cz (Postfix) with ESMTP id 149EB1E0999
	for <grub-devel@gnu.org>; Tue, 23 Jul 2013 23:05:50 +0200 (CEST)
Received: by webm1.volny.internal (Postfix, from userid 48)
	id 11DCA2A0F11; Tue, 23 Jul 2013 23:05:49 +0200 (CEST)
Received: from 80.121.171.238 (80.121.171.238 [80.121.171.238])
	by mail.volny.cz (mail.volny.cz [172.20.100.64]) with HTTP;
	Tue, 23 Jul 2013 23:05:49 +0200 (CEST)
MIME-Version: 1.0
Subject: =?iso-8859-2?Q?Re:_[PATCH]_Re:_[grub-devel]_loongson-2f_mini-pc_=28fuloong=29_elf_image_generation.?=
From: starous@volny.cz
X-Originating-Account: starous/volny.cz
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Tue, 23 Jul 2013 23:05:49 +0200 (CEST)
Message-ID: <b5b8c7ab328ee72dd4878bd30f6ae4ad@mail.volny.cz>
X-Mailer: Volny.cz Webmail2 2.147
X-Originating-Ip: 80.121.171.238
X-Originating-Agent: Mozilla/5.0 (Windows NT 6.0;
	rv:22.0) Gecko/20100101 Firefox/22.0
X-Webmail2-Origin: starous/volny.cz [80.121.171.238]
X-Originating-X-Forwarded-For: 80.121.171.238
X-Priority: 3
In-Reply-To: <51ED9D6E.7050907@gmail.com>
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
	<51ED9D6E.7050907@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:4de8:71c:62::34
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
X-List-Received-Date: Tue, 23 Jul 2013 21:06:00 -0000

Hi Vladimir,
first of all - I hope You will feel better soon.

According to EHCI patch:
There is real bug in QH handling. My solution is maybe not optimal but it looks to be working and solving the problem. Of course, You can improve it when You'll feel better :-)
The main problem was: The original "allocation" algorithm can select QH which is linked in wrong list (Asynchronous/Synchronous). It led to problem described in my previous e-mail(s) (non-working keyboard on non-root port where was USB disk connected previously).
But there were also some another minor bugs, e.g. in intialization of QH and in transfer canceling routine.

According to fuloong 2F:
Mostly I agree with You.
It looks for me like OHCI driver is not working at all in Javier case - because also USB disk is not working.
It is very suspicious... - but I cannot imagine yet what pmon can do so wrong with USB controller(s)...
I try at least to clarify what is going wrong - if Javier will be able to capture debug output and send to me. And then we will see...

BR,
Ales

> > Hi,
> > thanks for the test(s).
> >
> > It looks like there are two possible cases:
> > - OHCI driver is not working on fuloong 2f
> > - root hub events handling is still not correct on fuloong 2f
> >
> I doubt either of those. Everything works fine on my fuloong 2F which is 
> exactly the same machine. So either:
> a) it's because reporter uses pmon and pmon may put USB in weird state.
> b) his keyboard doesn't follow the spec.
> > Fortunately fuloong 2F has more or less classic serial interface so we probably can capture debug output from whole USB subsystem.
> > Do You have some another PC which can capture debug output from Fuloong 2f via serial cable?
> > If yes, we will contiue with tests at the end of week, currently I am busy.
> >
> > BR,
> > Ales
> >
> >> | Hm.
> >> | Could You make following additional test?
> >> | ...
> >> |
> >> | 4.
> >> | Boot the PC. During boot check this:
> >> | - If USB disk blinks when ls command is issued (i.e. if USB disk is
> >> | accessed by GRUB).
> >>
> >> No, it doesn't.
> >>
> >> | - If ls command output contains somewhere at least "usb(0)" or "usb(0)
> >> | usb(0,msdos1)" or whatever similar.
> >>
> >> Unfortunately no.
> >>
> >> |
> >> | 5.
> >> | Send the result to us. :-)
> >>
> >> Done, :-)
> >>
> >> Thanks,
> >>
> >> --
> >> Javier.
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



