Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xw5LU-0000AD-CV
	for mharc-grub-devel@gnu.org; Wed, 03 Dec 2014 03:31:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33451)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xw5LS-00007m-0I
	for grub-devel@gnu.org; Wed, 03 Dec 2014 03:31:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xw5LQ-0008Lw-LJ
	for grub-devel@gnu.org; Wed, 03 Dec 2014 03:31:33 -0500
Received: from mail-qc0-x22e.google.com ([2607:f8b0:400d:c01::22e]:52507)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xw5LQ-0008Ls-F9
	for grub-devel@gnu.org; Wed, 03 Dec 2014 03:31:32 -0500
Received: by mail-qc0-f174.google.com with SMTP id c9so10612111qcz.19
	for <grub-devel@gnu.org>; Wed, 03 Dec 2014 00:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=yleSHMz5BRKq8lGnMKo8T+ZWXRkf8zqKv2Q38s14vq4=;
	b=W+i/JsDAlNmvoMVmSEBkmDiVqJwZXZJdq/DZQUU2NhsegENI0JysIdgqLQJU0wi3qY
	yEN2A98fcUkWMpes/YC+tq42ru5w0iHOvspM8VLe6JJ0AsJOc3MfarPcfKA5bh/MjQyY
	y5++T29ZMdg5MJmF/EW7engPVOhWUaTrsriM2mD1aRwfrp4denUZgd7vTMiPkcgkMv3e
	YaC/sniHEef1lWy5WK8DjGN85lJsqvI2O8X6777Ux/DIZC05PRnHM/0H2l5EJBDIktF1
	uAT40yFxqgQeBkJ30uIldGU2qifHIWSABpKpBo+AiNXiC5BXem0IzZCLqgQm/sxbo6NC
	XxPw==
MIME-Version: 1.0
X-Received: by 10.224.4.8 with SMTP id 8mr6015871qap.77.1417595491964; Wed, 03
	Dec 2014 00:31:31 -0800 (PST)
Received: by 10.140.225.197 with HTTP; Wed, 3 Dec 2014 00:31:31 -0800 (PST)
In-Reply-To: <CAODAU+r4jxMv_CVgG+muyFqMZLkdSgr46L6gJgOr9zy1mcMgTw@mail.gmail.com>
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
	<CAODAU+rMwEDi8w9M0GWEs9gf41hWrFSQsqYmv1LW-hON-xdQdg@mail.gmail.com>
	<CAA91j0WGnEXuMYePjNXr9pFGwxdvjewTFYZhHUkfYGBfwiKuNA@mail.gmail.com>
	<CAODAU+r4jxMv_CVgG+muyFqMZLkdSgr46L6gJgOr9zy1mcMgTw@mail.gmail.com>
Date: Wed, 3 Dec 2014 11:31:31 +0300
Message-ID: <CAA91j0XCUF62U0bBb2+Ki_jN73Hq87WhE=VXZRMdA-aiMXRJQQ@mail.gmail.com>
Subject: Re: Autopilot, a module for remotely doing things
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Brugnara Daniele <daniele@brugnara.me>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22e
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 03 Dec 2014 08:31:35 -0000

On Wed, Dec 3, 2014 at 11:18 AM, Brugnara Daniele <daniele@brugnara.me> wrote:
> This seems a very nice feature but I'm unable to make it work. I'm having
> this error:
>
> root@hulk:/home/vrut/dev/grub# update-grub
> /usr/sbin/grub-mkconfig: 34: /etc/default/grub: source: not found
>

source is grub command that should be executed at run time. If you
want to use grub-mkconfig to add this command, see
/etc/grub.d/40_custom

> Am I missing something?
>
> On Wed Dec 03 2014 at 8:42:36 AM Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
>>
>> On Tue, Dec 2, 2014 at 7:22 PM, Brugnara Daniele <daniele@brugnara.me>
>> wrote:
>> > Here I am again.. I'm studying grub code and thinking about this feature
>> > we
>> > are talking about.
>> > A funny name could be "autopilot". I'm thinking this about a big
>> > container
>> > where to put more than a "pilot".
>> >
>> ...
>> > Each pilot will do the very same thing: receive/read a small cfg file
>> > and
>> > GRUB will do what it must to do.
>> >
>>
>> This does not need any module.
>>
>> source (http,server-or-IP)/extra.cfg
>>
>> enclose in "set check_signatures=enforce; ...; set check_signatures="
>> to ensure file verification.
>>
>> > For a first release, it should be enough to pass:
>> >
>> > choice=1
>> >
>> > or
>> >
>> > choice=Windows 7 (64 bit)
>> >
>> > Why two HTTP?
>> >
>> > It's just an idea. We can think GRUB as a web service that allows it
>> > self
>> > being called from any application:
>> >
>> > POST grub.local:8080/api/autopilot [!DATA!]
>> >
>> > or see GRUB as a client that asks for a file to a centralized server:
>> >
>> > http://givemethatfile.please/aa:bb:cc:dd:ee:ff
>> >
>> > Security
>> >
>> > This is a very important thing. Any suggestion will be very appreciated.
>> >
>> > Pilots
>> >
>> > The first release, can have only one pilot. There's no need to develop
>> > all 4
>> > and more important, this four are not a final decision. Let's talk about
>> > this.
>> >
>> > GRUB.cfg
>> >
>> > All informations about this module can be stored into grub.cfg or
>> > better, a
>> > specific autopilot.cfg but I do not want to add too much complexity.
>> >
>> > I'm thinking something about:
>> >
>> > [autopilot]
>> > pilots_engaged = UDP[, HTTPSERVER[, SERIAL]]
>> >
>> > UDP.port = 1664
>> > HTTPSERVER.port = 8080
>> > SERIAL.port = /dev/ttyUSB0
>> > SERIAL.conf = 57600 8N1
>> > [...]
>> >
>> >
>> > As always, let's talk about this :)
>> >
>> > Daniele.
>> >
>> >
>> > On Sat Nov 29 2014 at 2:07:31 AM Brugnara Daniele <daniele@brugnara.me>
>> > wrote:
>> >>
>> >> Hi all.
>> >>
>> >> I'm thinking about a system that boots with a wol packet. Who sends
>> >> this
>> >> packet in 99% of cases, is far away from that computer and it could be
>> >> useful to boot into a different system instead of the default one.
>> >> (please
>> >> keep in mind that changing the default option in grub is not a option
>> >> for
>> >> this specific use case)
>> >>
>> >> If a wol can be delivered successfully, an UDP packet containing simple
>> >> datas should be enough to achieve this.
>> >>
>> >> Something like this:
>> >>
>> >> - MAC: the destination device mac address
>> >> - choice: a number (can be empty)
>> >> - commandLine: a full commandline (a choice or this..)
>> >> - more? I don't know for now..
>> >>
>> >> This option should be enabled in the grub.conf by the user.
>> >>
>> >> What do you think about? Could this be useful? Am I missing something,
>> >> like a tool that does this automagically?
>> >>
>> >> I've read about an eth-to-serial but it's not what I want.
>> >> PXE or bootp is not an option here. I don't want to manage another
>> >> server...
>> >>
>> >> Thanks for your time.
>> >>
>> >> Daniele.
>> >>
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>> >

