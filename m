Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WluKD-0008NQ-Or
	for mharc-grub-devel@gnu.org; Sun, 18 May 2014 02:11:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43877)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chipzhang@gmail.com>) id 1WltjU-0004UG-DH
	for grub-devel@gnu.org; Sun, 18 May 2014 01:34:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chipzhang@gmail.com>) id 1WltjR-0005Le-1W
	for grub-devel@gnu.org; Sun, 18 May 2014 01:34:00 -0400
Received: from mail-ob0-x22e.google.com ([2607:f8b0:4003:c01::22e]:62221)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chipzhang@gmail.com>) id 1WltjQ-0005LL-S5
	for grub-devel@gnu.org; Sun, 18 May 2014 01:33:56 -0400
Received: by mail-ob0-f174.google.com with SMTP id uz6so4768194obc.33
	for <grub-devel@gnu.org>; Sat, 17 May 2014 22:33:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:from:date:message-id:subject:to:content-type;
	bh=mAoI5SO0wXl8gmTlHrSOwDE0kqZAkwjdueGmvnd3tSk=;
	b=BEKaCg7ByGpbikWwpD/d2k7kLKu7wqSSEVZSnKEZg48pLFI0zyF8ZyhIUKQp6TGBxo
	LC5n/hAjt2cWRJVz76gqsHMHYHPEuRBZuvtEGeAYQ95w0ac1WzhhZq5IFCBUUYdexy4Z
	S84wIyh/gze4fhMf5HlsRMuL9ZAx2XtL9yQPeVJ1Tu/mattnBVFMELElPpaCVH57IgjX
	X1BJFvy7VjZi9pg+TAxEkmwVzRtc/tc2RlW/xx84QEPM/HVWmjkubFe1z6dvS6WddLzP
	KwQubEqNK5p4P+bJ7BZFZuWLZVqTKsSBKCUnKl4I0+CUZlMdd6i/WEnVwVni0kUsPBby
	B+Uw==
X-Received: by 10.182.66.202 with SMTP id h10mr27938476obt.38.1400391235324;
	Sat, 17 May 2014 22:33:55 -0700 (PDT)
MIME-Version: 1.0
Sender: chipzhang@gmail.com
Received: by 10.76.180.33 with HTTP; Sat, 17 May 2014 22:33:15 -0700 (PDT)
From: Z C <zcnnbb@gmail.com>
Date: Sun, 18 May 2014 13:33:15 +0800
X-Google-Sender-Auth: Lar20ZEwGBYJ3rkWS1TNQ4UDYdY
Message-ID: <CAD=SU=eAHbJ5LP9N7i8PmhYp-PZkkoEr5L1MfPsj2gJNLViwkA@mail.gmail.com>
Subject: How to exit from linux kernel and return to then grub?
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=089e0160c34e20d2e104f9a5fe23
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22e
X-Mailman-Approved-At: Sun, 18 May 2014 02:11:56 -0400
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
X-List-Received-Date: Sun, 18 May 2014 05:34:01 -0000

--089e0160c34e20d2e104f9a5fe23
Content-Type: text/plain; charset=UTF-8

If I boot into a linux kernel using a grub command like "linux /vmlinuz;
inirtd /initrd; boot", how do I shutdown linux itself (but do not power off
or reboot the computer hardware) and return back to the grub directly?

What I meant is something equivalent to the "exit" command in most shells:
If you are within one shell and you enter another shell, then if you want
to quit the second shell and return back to the first shell, just simply
type exit. All env variables and commands you previous typed in the first
shell are completely intact.

Suppose I am now in the grub shell, and then I boot into a tiny linux
kernel, say, a busybox shell, then what can I do to exit the second shell
(i.e. busybox shell) and return to the first shell (i.e. grub shell)? Of
course I can enter the grub shell again by simply rebooting the hardware,
but this is not what I want.

--089e0160c34e20d2e104f9a5fe23
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">If I boot into a linux kernel using a grub command like &q=
uot;linux /vmlinuz; inirtd /initrd; boot&quot;, how do I shutdown linux its=
elf (but do not power off or reboot the computer hardware) and return back =
to the grub directly?<div>

<br></div><div>What I meant is something equivalent to the &quot;exit&quot;=
 command in most shells: If you are within one shell and you enter another =
shell, then if you want to quit the second shell and return back to the fir=
st shell, just simply type exit. All env variables and commands you previou=
s typed in the first shell are completely intact.</div>

<div><br></div><div>Suppose I am now in the grub shell, and then I boot int=
o a tiny linux kernel, say, a busybox shell, then what can I do to exit the=
 second shell (i.e. busybox shell) and return to the first shell (i.e. grub=
 shell)? Of course I can enter the grub shell again by simply rebooting the=
 hardware, but this is not what I want.</div>

</div>

--089e0160c34e20d2e104f9a5fe23--

