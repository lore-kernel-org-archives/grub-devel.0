Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R2pbg-0000g3-Ut
	for mharc-grub-devel@gnu.org; Sun, 11 Sep 2011 15:22:20 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47113)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <b3no.gamedev@googlemail.com>) id 1R2pbe-0000e3-56
	for grub-devel@gnu.org; Sun, 11 Sep 2011 15:22:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <b3no.gamedev@googlemail.com>) id 1R2pbc-0005zU-R4
	for grub-devel@gnu.org; Sun, 11 Sep 2011 15:22:18 -0400
Received: from mail-gx0-f172.google.com ([209.85.161.172]:49148)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <b3no.gamedev@googlemail.com>) id 1R2pbc-0005z5-ND
	for grub-devel@gnu.org; Sun, 11 Sep 2011 15:22:16 -0400
Received: by gxk19 with SMTP id 19so2908397gxk.31
	for <grub-devel@gnu.org>; Sun, 11 Sep 2011 12:22:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=3bJfNmWpVCL62V9MrEqPsCdTHE/TqMsbEweEtMa+14k=;
	b=LwHxbj5WUZ5IL55+7lXR8wrf11y4ZVRUvclZz6BldHxYpXFdxrkDBkPjh13VpIv4Cj
	MCVqt5YRYLbMUaNLQcWACumJX1KuD+iV1l65etKVEJSpp1Zv+6BGFcKtB1ybeWIGg723
	P7sj/fY1NQAkk/r+sPOIiGe3QC+7SiZt1O8ko=
MIME-Version: 1.0
Received: by 10.42.72.138 with SMTP id o10mr2245200icj.491.1315768933131; Sun,
	11 Sep 2011 12:22:13 -0700 (PDT)
Sender: b3no.gamedev@googlemail.com
Received: by 10.42.240.73 with HTTP; Sun, 11 Sep 2011 12:22:12 -0700 (PDT)
Date: Sun, 11 Sep 2011 21:22:12 +0200
X-Google-Sender-Auth: -0AGVP3ONrGULHgHrcI3VwIPfFk
Message-ID: <CAKw11hpSt1M+9j=3jjCmN=4SiE6w2eoDqPR24yL7=PgputP-pg@mail.gmail.com>
Subject: Gfxmenu does not work for me
From: Bernard Kolobara <bernard.kolobara@fer.hr>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.172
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
X-List-Received-Date: Sun, 11 Sep 2011 19:22:19 -0000

Hello,

I downloaded the latest GRUB source from the Bazaar today and compiled
it for the i686-pc platform.
I installed grub on a NTFS formatted USB flash drive with:

grub-install --no-floppy --boot-directory=/media/USB /dev/sdb
(this takes 100x more time than installing to a fat32 USB)

After that I got grub to boot without grub.cfg

I tried Colin Bennett's grub.cfg file from here:

http://grub.gibibit.com/files/overlay_2009-07-19.tar.gz

with all the themes/fonts.

But after booting grub complains about not having the pc.mod file and
boots into the standard UI.

Here is the grub.cfg:

insmod pc
insmod biosdisk
insmod font
insmod vbe
insmod gfxterm
insmod videotest
insmod tga
insmod png
insmod gfxmenu

menuviewer="gfxmenu"
gfxmode="640x480"

theme="/grub/themes/ubuntu1/theme.txt"

gfxterm_font="Fixed Regular 12"

timeout=8
default="3"
fallback="2 1"

menuentry "OpenSUSE" --cl
.....
.....

loadfont /grub/fonts/10x20.pf2
loadfont /grub/fonts/4x6.pf2
.....

What am I doing wrong?

Regards, Bernard.

