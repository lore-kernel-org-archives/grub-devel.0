Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhYMn-0001IM-Uy
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 21:10:45 -0500
Received: from [140.186.70.92] (port=57987 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhYMm-0001IC-54
	for grub-devel@gnu.org; Mon, 24 Jan 2011 21:10:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1PhYMk-00050l-UP
	for grub-devel@gnu.org; Mon, 24 Jan 2011 21:10:44 -0500
Received: from mta1.srv.hcvlny.cv.net ([167.206.4.196]:39891)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1PhYMk-0004xc-R2
	for grub-devel@gnu.org; Mon, 24 Jan 2011 21:10:42 -0500
Received: from pavo.local (ool-45702956.dyn.optonline.net [69.112.41.86])
	by mta1.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0LFK0040A3DT8BR0@mta1.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Mon, 24 Jan 2011 21:10:41 -0500 (EST)
Received: from gavron by pavo.local with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1PhYMj-0002Xm-8U	for grub-devel@gnu.org;
	Mon, 24 Jan 2011 21:10:41 -0500
Date: Mon, 24 Jan 2011 21:10:41 -0500
From: Chris Jones <cjns1989@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20110125021041.GA4161@pavo.local>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: QUOTED-PRINTABLE
Content-disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Documentation bug?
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
X-List-Received-Date: Tue, 25 Jan 2011 02:10:45 -0000

Sorry for the catchy =E2=80=99Subject:=E2=80=99 above, I am not sure =
at this point
whether it is appropriate.

I plan to make extensive changes to a multi-boot environment and
I looked in =E2=80=98GNU GRUB Manual 1.99~beta0=E2=80=99 for a way to=
 create a CD/DVD
that would reflect the state of my grub environment, (including my
/boot/grub/menu.cfg) that would let me boot the system as if I was
booting from the HD.=20

My understanding is that the correct procedure is described in sectio=
n
3.2 of the above manual: Making a GRUB bootable CD-ROM.

The first step specifies the following:

| Copy the file stage2_eltorito:
|=20
|  $ cp /usr/lib/grub/i386-pc/stage2_eltorito iso/boot/grub

I looked on the ubuntu 10.10 system where my grub environment happens=
 to
live and was unable to find any file named =E2=80=98stage2_eltorito=
=E2=80=99 anywhere on
the system and definitely not in the above directory.

I have just downloaded a tarball of grub-1.99~rc1, and a =E2=80=98fin=
d=E2=80=99 command
on the untarred tree did not return any positives either.

Is this file part of another package that complements grub?

Is the documentation in the process of being updated?

Am I missing something?

If the above procedure is not longer current, please let me know how
I could create a bootable copy of my current grub environment,
preferably on a CD or DVD, so that I could use it as a simple backup
solution in the event I am no longer able to boot my systems from the
hard drive.

Thanks,

cj



