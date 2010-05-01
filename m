Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O89Sb-0001xV-Lj
	for mharc-grub-devel@gnu.org; Sat, 01 May 2010 05:58:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O85la-0007ap-Ka
	for grub-devel@gnu.org; Sat, 01 May 2010 02:01:30 -0400
Received: from [140.186.70.92] (port=38704 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O85lS-0007XI-EO
	for grub-devel@gnu.org; Sat, 01 May 2010 02:01:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jacobopantoja@gmail.com>) id 1O85lM-0000GA-G3
	for grub-devel@gnu.org; Sat, 01 May 2010 02:01:22 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:56170)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jacobopantoja@gmail.com>)
	id 1O85lG-0000Ds-Vu; Sat, 01 May 2010 02:01:11 -0400
Received: by fxm1 with SMTP id 1so813852fxm.0
	for <multiple recipients>; Fri, 30 Apr 2010 23:01:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=cYx27Iw2Z4HS3wvrCUiDscMShGls43JJdSftd/NYAdI=;
	b=xwDEN9+Mda6EXz/5lqio+LYi6k8bEh5D8ayyEU088bnFOZEW4K89uuFoXPVWbLTrTN
	Jgs95Dw7HR3a4htHIbjiR94j0wk01FImJln0iNnO0yKBCi4B6zCn+zoJwOp4qYe6w1nW
	g84+0mrxUa8Z1+YMz38v03Oh1/Ohvdgn3v14A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=cUkIhF+udt1SwShTU0OuCN4dYfEcVA/2QLLYdhVMQOz/MduHlnevh/D7XMAbU//kGh
	EpFl2NwW+duBih7shYgLvmdAEANp0+JBnMMdfnHi1OtnF8Yrm+WAaxRp1h+WPgScYnTQ
	v6qaSzCqe9lnJPr52m9GF94g9CvlHGWtDhen8=
Received: by 10.239.193.4 with SMTP id g4mr1156430hbi.192.1272693667104; Fri, 
	30 Apr 2010 23:01:07 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.239.152.201 with HTTP; Fri, 30 Apr 2010 23:00:47 -0700 (PDT)
From: Jacobo Pantoja <jacobopantoja@gmail.com>
Date: Sat, 1 May 2010 08:00:47 +0200
Message-ID: <AANLkTimXVphOUkbFXr5whFI8-CPSDofMG9WaQuw50_d8@mail.gmail.com>
To: bug-grub@gnu.org, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001636499da7ef872f0485821550
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Mailman-Approved-At: Sat, 01 May 2010 05:58:07 -0400
Cc: 
Subject: USB keyboard crashes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 01 May 2010 06:01:31 -0000

--001636499da7ef872f0485821550
Content-Type: text/plain; charset=UTF-8

Hi,

I have an ASUS A8N-E mobo, with the "USB Legacy Support" option in BIOS, but
when enabled with a USB keyboard plugged, computer fails to start sometimes
due to buggy BIOS, probably.

So I've tried disabling this option (and therefore using the keyboard as
pure USB), but there is no way to get it working under Grub2.

By the way, is a Logitech Classic 200 keyboard, and I haven't another
keyboard, neither USB nor PS/2, at the moment; when I've I'll do further
testing).

First, note that I've used the Ubuntu 10.04 version of Grub2 (1.98-6) and
the "official" Grub2 1.98 (not a snapshot, I'm not as advanced).

Second, here are the tests I've done:

With the USB Legacy Support DISABLED (thus being the keyboard purely USB)
- I've wrote in grub.cfg "insmod uhci ; insmod usb_keyboard ; terminal_input
usb_keyboard". The computer restarts every time. Then I've deleted commands
until no restarts, and I've noticed that loading uhci goes right, but
loading usb_keyboard then leads to a restart.
- I've wrote in grub.cfg "insmod ohci ; insmod usb_keyboard ; terminal_input
usb_keyboard". The computer hangs on starting.
With the USB Legacy Support ENABLED
- I've gone to GRUB console and typed lots of combinations.
- I can confirm that loading usb_keyboard without loading anything before
leads to a restart.
- Loading usb_keyboard AFTER loading uhci is the same.
- Loading usb_keyboard AFTER loading OHCI does not restart the computer, but
it stops responding. However, loading usb_keyboard throws the message "HID
found", but the keyboard doesn't work and grub do not continue executing.

I've been looking GRUB2 more than a year ago, and I found that the real
handicap nowadays is the lack of good documentation (maybe more work on the
Wiki? that's my opinion). Anyway, thanks everybody for the effort in
developing.

I hope this can be helpful. Best regards,

Jacobo Pantoja

--001636499da7ef872f0485821550
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,<br><br>I have an ASUS A8N-E mobo, with the &quot;USB Legacy Support&quo=
t; option in BIOS, but when enabled with a USB keyboard plugged, computer f=
ails to start sometimes due to buggy BIOS, probably.<br><br>So I&#39;ve tri=
ed disabling this option (and therefore using the keyboard as pure USB), bu=
t there is no way to get it working under Grub2.<br>


<br>By the way, is a Logitech Classic 200 keyboard, and I haven&#39;t anoth=
er=20
keyboard, neither USB nor PS/2, at the moment; when I&#39;ve I&#39;ll do =
=20
further testing).<br><br>First, note that I&#39;ve used the Ubuntu 10.04 ve=
rsion of Grub2 (1.98-6) and the &quot;official&quot; Grub2 1.98 (not a snap=
shot, I&#39;m not as advanced).<br><br>Second, here are the tests I&#39;ve =
done:<br>


<br>With the USB Legacy Support DISABLED (thus being the keyboard purely US=
B)<br>- I&#39;ve wrote in grub.cfg &quot;insmod uhci ; insmod usb_keyboard =
; terminal_input usb_keyboard&quot;. The computer restarts every time. Then=
 I&#39;ve deleted commands until no restarts, and I&#39;ve noticed that loa=
ding uhci goes right, but loading usb_keyboard then leads to a restart.<br>


- I&#39;ve wrote in grub.cfg &quot;insmod ohci ; insmod usb_keyboard ; term=
inal_input usb_keyboard&quot;. The computer hangs on starting.<br>With the =
USB Legacy Support ENABLED<br>- I&#39;ve gone to GRUB console and typed lot=
s of combinations.<br>

- I can confirm that loading usb_keyboard without loading anything before l=
eads to a restart.<br>- Loading usb_keyboard AFTER loading uhci is the same=
.<br>
- Loading usb_keyboard AFTER loading OHCI does not restart the computer, bu=
t it stops responding. However, loading usb_keyboard throws the message &qu=
ot;HID found&quot;, but the=20
keyboard doesn&#39;t work and grub do not continue executing.<br>
<br>I&#39;ve been looking GRUB2 more than a year ago, and I found that the =
real handicap nowadays is the lack of good documentation (maybe more work o=
n the Wiki? that&#39;s my opinion). Anyway, thanks everybody for the effort=
 in developing.<br>

<br>I hope this can be helpful. Best regards,<br><br>Jacobo Pantoja<br><br>

--001636499da7ef872f0485821550--


