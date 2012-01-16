Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rmjjh-0004Oo-JL
	for mharc-grub-devel@gnu.org; Mon, 16 Jan 2012 05:24:21 -0500
Received: from eggs.gnu.org ([140.186.70.92]:34357)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1Rmjja-0004OX-Lc
	for Grub-devel@gnu.org; Mon, 16 Jan 2012 05:24:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1RmjjV-0007CR-35
	for Grub-devel@gnu.org; Mon, 16 Jan 2012 05:24:14 -0500
Received: from mail-lpp01m010-f41.google.com ([209.85.215.41]:39555)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1RmjjU-0007CF-Sw
	for Grub-devel@gnu.org; Mon, 16 Jan 2012 05:24:09 -0500
Received: by lagj5 with SMTP id j5so1747169lag.0
	for <Grub-devel@gnu.org>; Mon, 16 Jan 2012 02:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=9wxg49GW2sdrK7O+tkYwYp6fw8w+AulZHpyU7DNug+k=;
	b=wkSbad5ukj2A/eYJerOpYKDWcknFwQWi0OR/y9QfJRDOCw5FNUArBmDDd3m8McdR3j
	9i3bVhDAr+xdJUX1oLzLN9ej4SR9rdzCM1G1i4RRCKkOzoAAh7m51yF991gEOPGfxbWJ
	a9lyJCtXBl7Qi0PidAQHGkBo/8fVqAeTCEuaQ=
MIME-Version: 1.0
Received: by 10.112.82.234 with SMTP id l10mr2809895lby.14.1326709447279; Mon,
	16 Jan 2012 02:24:07 -0800 (PST)
Received: by 10.152.102.146 with HTTP; Mon, 16 Jan 2012 02:24:07 -0800 (PST)
Date: Mon, 16 Jan 2012 11:24:07 +0100
Message-ID: <CAHtC_A36sRnXhkABQT+V0nEc3267gg916HOeVDp-8S+qCADa0g@mail.gmail.com>
Subject: Multiboot video mode request on EFI-gop
From: Thomas Nilsen <cumulusnimbus@gmail.com>
To: Grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=f46d040168eb5344cf04b6a29d1f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.41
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
X-List-Received-Date: Mon, 16 Jan 2012 10:24:20 -0000

--f46d040168eb5344cf04b6a29d1f
Content-Type: text/plain; charset=UTF-8

Hi,

Im currently doing some research into some low level systems loaded by
grub2 trough (E)EFI and legacy bios.

Grub2 seems to honor the "requested video mode" setting in multiboot header
very well on BIOS.

When booting trough EFI, then of course VBE is not possible, and it also
seems that for example 1280x1024x32 it not an available mode either.
(Tested with videotest). Other modes are not avail either it seems..

So when booting on EFI videomode is not set, and i dont get any LFB and
mode information when booting.

Im thinking since its the efi-gop driver/module that handles video mode on
EFI boot this could probably be used when booting the same way that vbe
module does the change before executing the kernel.

Im interrested in contributing on fixing this if someone with some
information can point me where to start off if someone knows whats missing,
or maby what is going wrong. I will start doing some research aswell, but
help is very much appreciated.

best regards
Thomas

--f46d040168eb5344cf04b6a29d1f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,<br><br>Im currently doing some research into some low level systems loa=
ded by grub2 trough (E)EFI and legacy bios.<br><br>Grub2 seems to honor the=
 &quot;requested video mode&quot; setting in multiboot header very well on =
BIOS.<br>

<br>When booting trough EFI, then of course VBE is not possible, and it als=
o seems that for example 1280x1024x32 it not an available mode either. (Tes=
ted with videotest). Other modes are not avail either it seems..<br><br>

So when booting on EFI videomode is not set, and i dont get any LFB and mod=
e information when booting.<br><br>Im thinking since its the efi-gop driver=
/module that handles video mode=20
on EFI boot this could probably be used when booting the same way that=20
vbe module does the change before executing the kernel.<br><br>Im interrest=
ed in contributing on fixing this if someone with some information can poin=
t me where to start off if someone knows whats missing, or maby what is goi=
ng wrong. I will start doing some research aswell, but help is very much ap=
preciated.<br>

<br>best regards<br>Thomas<br><br>

--f46d040168eb5344cf04b6a29d1f--

