Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VLzAo-00088A-9G
	for mharc-grub-devel@gnu.org; Tue, 17 Sep 2013 13:34:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55040)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VLzAl-000880-QQ
	for grub-devel@gnu.org; Tue, 17 Sep 2013 13:34:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VLzAk-0000AY-GD
	for grub-devel@gnu.org; Tue, 17 Sep 2013 13:34:47 -0400
Received: from mail-vb0-x234.google.com ([2607:f8b0:400c:c02::234]:58399)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VLzAk-0000AU-Bn
	for grub-devel@gnu.org; Tue, 17 Sep 2013 13:34:46 -0400
Received: by mail-vb0-f52.google.com with SMTP id f12so4160808vbg.25
	for <grub-devel@gnu.org>; Tue, 17 Sep 2013 10:34:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=/t/vEh21YMBCESPyHB62IxVnju66eHL4Vdyqc8S4FfU=;
	b=NA+9NpN1eQRWpIstNaWGQfcnhJKgyJUi03YtWkt2YdOgJJOpOlUPIE1MkJyxkEyRgT
	B8yPHyjInT4sBOTvyUANA09cgZ4AHpQU2ZegA0jwHJ7WNdl5RTFc7N1uubxQ0N/mRNbG
	m9kI3XVwYn/VIs68Dg9I9AtMqpZQhXovQFbHUN2CGp5V4JMRm1EqKF86vEQ0TKdjI1yb
	3qWJBJhb7f5GzRD3wNKAqLX6lKch7UuM3DPfZXCgr8Z6b2fYepBT7OLT/w1VzlFw9K8f
	Qi/AixYaz4VjMa8ARoeNniw9PReIM5iHJI7tZUDZDttVC4gwZryqnZnsO10sxgH9GcaD
	TNJQ==
MIME-Version: 1.0
X-Received: by 10.58.181.230 with SMTP id dz6mr1220967vec.35.1379439285960;
	Tue, 17 Sep 2013 10:34:45 -0700 (PDT)
Received: by 10.220.185.138 with HTTP; Tue, 17 Sep 2013 10:34:45 -0700 (PDT)
In-Reply-To: <CALUrRGeS7zMGhz6A_SRrv0YLo5gvwoaPZngoKGn69Puu5a6kbw@mail.gmail.com>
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
	<CALUrRGeS7zMGhz6A_SRrv0YLo5gvwoaPZngoKGn69Puu5a6kbw@mail.gmail.com>
Date: Tue, 17 Sep 2013 11:34:45 -0600
Message-ID: <CALUrRGcV+M5qYAE24KtyNnm_O5KEcyHnd-L_b3H5vU_YL_mYwg@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c02::234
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
X-List-Received-Date: Tue, 17 Sep 2013 17:34:49 -0000

On Tue, Sep 17, 2013 at 11:24 AM, Javier Vasquez
<j.e.vasquez.v@gmail.com> wrote:
> Finally I got the HW setup, but I'm not capturing anything, :-(
>
> See, I had to acquire a serial to usb cable adpater, given the laptop
> with serial interface no longer works.  It's kind of under a short or
> something, ever since I tried to hook the serial ports.  It just
> doesn't start anymore...
>
> Any ways, I got the serial to usb cable, and the male to female
> adapter (2 female interfaces), and hooked everything.
>
> As root on the 2nd computer:
>
> # stty -F /dev/ttyUSB0 9600 -echo
> # cat /dev/ttyUSB0 > ttyUSB0.txt
>
> But it's not capturing a thing (tail -f ttyUSB0.txt doesn't show a thing).
>
> On the mini-pc monitor, I see a lot of debug messages printed on
> screen.  Would it be that the "serial" stuff on the grub side is not
> working either?
>
> I do have in grub.cfg:
>
> serial
> terminal_output console serial
> debug=all
> insmod ohci
> insmod ehci
> ls
>
> Anything missing?


I didn't get anything captured, sorry...  But with the serial setup,
grub seems to freeze on:

disk/pata.c:274:  status=0x50, error=0x0, sectors=0x0
kern/disk.c:326:  Closing `ata0'.

So I didn't even got the menu afterwords...

Thanks,

Javier.

