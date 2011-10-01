Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R9zmg-0005Dv-JR
	for mharc-grub-devel@gnu.org; Sat, 01 Oct 2011 09:39:18 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48182)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tirtha.p.chatterjee@gmail.com>) id 1R9zmd-0005CG-B3
	for grub-devel@gnu.org; Sat, 01 Oct 2011 09:39:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tirtha.p.chatterjee@gmail.com>) id 1R9zmb-000355-VM
	for grub-devel@gnu.org; Sat, 01 Oct 2011 09:39:15 -0400
Received: from mail-qy0-f169.google.com ([209.85.216.169]:58967)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tirtha.p.chatterjee@gmail.com>) id 1R9zmb-00034z-R1
	for grub-devel@gnu.org; Sat, 01 Oct 2011 09:39:13 -0400
Received: by qyl38 with SMTP id 38so1183202qyl.0
	for <grub-devel@gnu.org>; Sat, 01 Oct 2011 06:39:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=RpzPYJ5kf1cHrHApMwXJGyebb/FJdXGPsV4FqTjjHNs=;
	b=U2OucxY7PnHlzBKSDbEJibalVumE5q4d5B3lHNz1YTIVx1S3u84qfH7aYmYtbW+Yqt
	iV2eJfkKsiE+iTsBsQb8KrtYajX2uG6KHtfFQyvEOXRDVfQaXBC9T9IrqVr3k1fauDFA
	2oLHGYHt+jpoQrS42KwW0ro5+bhAfdEuc8LiQ=
MIME-Version: 1.0
Received: by 10.229.217.210 with SMTP id hn18mr1878428qcb.71.1317476352609;
	Sat, 01 Oct 2011 06:39:12 -0700 (PDT)
Received: by 10.229.212.139 with HTTP; Sat, 1 Oct 2011 06:39:12 -0700 (PDT)
Date: Sat, 1 Oct 2011 19:09:12 +0530
Message-ID: <CAONxnqKsseHrvK6CWhfSxLA171dj+777xd5hBcJbKuGc1pjOgQ@mail.gmail.com>
Subject: Mouse support in GRUB
From: Tirtha Chatterjee <tirtha.p.chatterjee@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Sat, 01 Oct 2011 13:39:16 -0000

Hi GRUB devels,

recently I came across the improvements made by Microsoft Windows 8 in
their bootloader.
http://blogs.msdn.com/b/b8/archive/2011/09/20/reengineering-the-windows-boot-experience.aspx

However I despise the operating system itself ( :-P ), the idea of a
beautiful graphical bootloader with mouse support integrated into it
felt amazing to me. It lowered the barrier for the user, and gave the
user an at-home experience right from switching on the computer. I
wanted to check if something similar can be done with GRUB, and found
out about the gfxmenu that was merged in 0.98. I think it is a great
step forward, and would be a really nice addition to all major
distributions in near future. However, I think that the graphical menu
is somewhat incomplete without mouse support. So I wish to work on
implementing mouse support for GRUB. However, I am a novice to the
GRUB codebase, and need some help with understanding the relevant
parts and with testing my implementation. I myself have done a little
bit of reading, reading the source code for the term module which
implements the keyboard support into GRUB, and have more or less
understood it. Also, I read up the HID specifications document for USB
devices.

It would be really wonderful if someone with experience with the
relevant code can help me by guiding me when needed, and help me with
a few of the problems i am facing with testing my build of GRUB with
qemu.


-- 
Regards
Tirtha Chatterjee
KDE developer
http://wyuka.co.cc/

