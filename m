Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VLz11-0000Fw-OH
	for mharc-grub-devel@gnu.org; Tue, 17 Sep 2013 13:24:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52605)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VLz0y-0000AI-J5
	for grub-devel@gnu.org; Tue, 17 Sep 2013 13:24:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VLz0x-00059W-Fx
	for grub-devel@gnu.org; Tue, 17 Sep 2013 13:24:40 -0400
Received: from mail-ve0-x22a.google.com ([2607:f8b0:400c:c01::22a]:57608)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VLz0x-00059J-Ba
	for grub-devel@gnu.org; Tue, 17 Sep 2013 13:24:39 -0400
Received: by mail-ve0-f170.google.com with SMTP id c14so4688372vea.1
	for <grub-devel@gnu.org>; Tue, 17 Sep 2013 10:24:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Y/asEtzbNFc1Dq8PNJ9jfCxpHITUiX599N42LcNP3Cg=;
	b=09UN3xQwBl7fAYypkhd4C7ud7e+ePafMqYzQDdjBa4GUqeAZd4EYwxlu4kvVDpJG2p
	ZY5Fnrf3dOltG7IL1V9wUrETgG66yQUbDXhwWdCl0NpKAQ8fJRAWi8mLydGLoaUVKrdd
	UOTfoUR/xNngECtTkprtpa+wunpy8NKAfuiRCO9ZwUovsTIK1fUjXKSUQ7hON336XFIQ
	hR3KqN5XomUpAKiNypFMqEuqE1nO9Aj7+s2y0miZWRZCryJBz24ml3PvSnQP9RGOHdkO
	AH11L3kE9iepSkP7fc33VQ+5o4mOnSZmCJTcQX1vGGKWi3qyCP7/OZMjzdAqw3E/cgZ2
	5Ofg==
MIME-Version: 1.0
X-Received: by 10.58.220.162 with SMTP id px2mr160667vec.53.1379438678415;
	Tue, 17 Sep 2013 10:24:38 -0700 (PDT)
Received: by 10.220.185.138 with HTTP; Tue, 17 Sep 2013 10:24:38 -0700 (PDT)
In-Reply-To: <51F524DE.4040903@volny.cz>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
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
	<51F2960A.6030805@volny.cz>
	<CALUrRGfQ4LEuSRGmotvT6odFwy7nh+WkDXjSDzFmPEtqJWjYJA@mail.gmail.com>
	<51F2AE5E.5070700@gmail.com>
	<CALUrRGchN_chd5L_A0BVHyZ7e3LJ0gv7tqry0q8yFeKffZVyDQ@mail.gmail.com>
	<51F522F1.1030507@volny.cz> <51F524DE.4040903@volny.cz>
Date: Tue, 17 Sep 2013 11:24:38 -0600
Message-ID: <CALUrRGeS7zMGhz6A_SRrv0YLo5gvwoaPZngoKGn69Puu5a6kbw@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::22a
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
X-List-Received-Date: Tue, 17 Sep 2013 17:24:41 -0000

Finally I got the HW setup, but I'm not capturing anything, :-(

See, I had to acquire a serial to usb cable adpater, given the laptop
with serial interface no longer works.  It's kind of under a short or
something, ever since I tried to hook the serial ports.  It just
doesn't start anymore...

Any ways, I got the serial to usb cable, and the male to female
adapter (2 female interfaces), and hooked everything.

As root on the 2nd computer:

# stty -F /dev/ttyUSB0 9600 -echo
# cat /dev/ttyUSB0 > ttyUSB0.txt

But it's not capturing a thing (tail -f ttyUSB0.txt doesn't show a thing).

On the mini-pc monitor, I see a lot of debug messages printed on
screen.  Would it be that the "serial" stuff on the grub side is not
working either?

I do have in grub.cfg:

serial
terminal_output console serial
debug=all
insmod ohci
insmod ehci
ls

Anything missing?

Thanks,

Javier.

