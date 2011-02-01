Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pk6OW-0003M3-Gw
	for mharc-grub-devel@gnu.org; Mon, 31 Jan 2011 21:55:04 -0500
Received: from [140.186.70.92] (port=37370 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pk6OU-0003Ki-GZ
	for grub-devel@gnu.org; Mon, 31 Jan 2011 21:55:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff@jefftickle.com>) id 1Pk6OT-0001yr-4O
	for grub-devel@gnu.org; Mon, 31 Jan 2011 21:55:02 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:53457)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff@jefftickle.com>) id 1Pk6OS-0001yj-Qh
	for grub-devel@gnu.org; Mon, 31 Jan 2011 21:55:01 -0500
Received: by iyj17 with SMTP id 17so6599976iyj.0
	for <grub-devel@gnu.org>; Mon, 31 Jan 2011 18:54:59 -0800 (PST)
Received: by 10.42.176.202 with SMTP id bf10mr8811621icb.184.1296528899793;
	Mon, 31 Jan 2011 18:54:59 -0800 (PST)
MIME-Version: 1.0
Received: by 10.42.225.4 with HTTP; Mon, 31 Jan 2011 18:54:39 -0800 (PST)
From: Jeff Tickle <jeff@jefftickle.com>
Date: Mon, 31 Jan 2011 21:54:39 -0500
Message-ID: <AANLkTimNaKXsvOWW4t38Sk3np9uy-yh=KpXO7F16+VB=@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=90e6ba6e83e6836196049b2fa8f4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
Subject: Detecting GRUB stage1 and locating stage2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 01 Feb 2011 02:55:03 -0000

--90e6ba6e83e6836196049b2fa8f4
Content-Type: text/plain; charset=ISO-8859-1

Hello GRUB folks,

While trying to figure out a recent failure in the Ubuntu installer on a
buddy's computer, I found that it would be useful to have a utility that
could look at the MBR of a specified block device, determine if it is
looking at GRUBv1 or GRUBv2 or something else, and tell me where stage1
thinks its stage2 is located, device and path.

Is there already a utility that does this?  I googled a good bit and found
nothing.  If not, I'm not afraid of playing with a little C and looking at
block devices.  Does anyone have a clue where I might start?

I found the string '/boot/grub' looking at my own /dev/hda at address 0x41c,
but I couldn't find anything that looked like a device such as (hd0,msdos0)
or /dev/sda1 or anything like that.  If anyone here could point me in the
right direction, I'd be glad to make this utility.

-Jeff

--90e6ba6e83e6836196049b2fa8f4
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello GRUB folks,<br><br>While trying to figure out a recent failure in the=
 Ubuntu installer on a buddy&#39;s computer, I found that it would be usefu=
l to have a utility that could look at the MBR of a specified block device,=
 determine if it is looking at GRUBv1 or GRUBv2 or something else, and tell=
 me where stage1 thinks its stage2 is located, device and path.<br>

<br>Is there already a utility that does this?=A0 I googled a good bit and =
found nothing.=A0 If not, I&#39;m not afraid of playing with a little C and=
 looking at block devices.=A0 Does anyone have a clue where I might start?<=
br>

<br>I found the string &#39;/boot/grub&#39; looking at my own /dev/hda at a=
ddress 0x41c, but I couldn&#39;t find anything that looked like a device su=
ch as (hd0,msdos0) or /dev/sda1 or anything like that.=A0 If anyone here co=
uld point me in the right direction, I&#39;d be glad to make this utility.<=
br>

<br>-Jeff<br>

--90e6ba6e83e6836196049b2fa8f4--

