Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RA37I-0005BV-Jp
	for mharc-grub-devel@gnu.org; Sat, 01 Oct 2011 13:12:48 -0400
Received: from eggs.gnu.org ([140.186.70.92]:42263)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1RA37F-0005Av-QQ
	for grub-devel@gnu.org; Sat, 01 Oct 2011 13:12:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1RA37D-0006bn-RU
	for grub-devel@gnu.org; Sat, 01 Oct 2011 13:12:45 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:34972)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1RA37D-0006bS-Ni
	for grub-devel@gnu.org; Sat, 01 Oct 2011 13:12:43 -0400
Received: by iaen33 with SMTP id n33so4173724iae.0
	for <grub-devel@gnu.org>; Sat, 01 Oct 2011 10:12:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	bh=FF6H6IxhbAZYSUdRpz5v+GWX34IzS/HUsL7kIv7GmtY=;
	b=Vb+8uzBbCGanhUvNFvin6VEvVDDoUT/86ck+pxcJpmcqScm3fxl8JYQePFaRfPPr59
	KwCR3I6ngTUx8uh3c0g1cWvIsPHXd9QOo3Xp8Cr6XsofLJcmGXF2AXrFvUsG7ygcVLFN
	gHb0Pr3Uk6uTBmeHsBKKs9O50w3drbEUjLxtM=
Received: by 10.68.20.135 with SMTP id n7mr66570472pbe.125.1317489162057; Sat,
	01 Oct 2011 10:12:42 -0700 (PDT)
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.142.211.13 with HTTP; Sat, 1 Oct 2011 10:12:22 -0700 (PDT)
In-Reply-To: <CAONxnqKsseHrvK6CWhfSxLA171dj+777xd5hBcJbKuGc1pjOgQ@mail.gmail.com>
References: <CAONxnqKsseHrvK6CWhfSxLA171dj+777xd5hBcJbKuGc1pjOgQ@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Sat, 1 Oct 2011 19:12:22 +0200
X-Google-Sender-Auth: QGbZzDKjog_TFDYGXeECpQjxpRY
Message-ID: <CAOMqctRaO3aU07CsJ=ENUhXgMzxgY5ksR7CL2vuxbvMCrGK8Ew@mail.gmail.com>
Subject: Re: Mouse support in GRUB
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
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
X-List-Received-Date: Sat, 01 Oct 2011 17:12:46 -0000

On 1 October 2011 15:39, Tirtha Chatterjee
<tirtha.p.chatterjee@gmail.com> wrote:
> Hi GRUB devels,
>
> recently I came across the improvements made by Microsoft Windows 8 in
> their bootloader.
> http://blogs.msdn.com/b/b8/archive/2011/09/20/reengineering-the-windows-boot-experience.aspx
>
> However I despise the operating system itself ( :-P ), the idea of a
> beautiful graphical bootloader with mouse support integrated into it
> felt amazing to me. It lowered the barrier for the user, and gave the
> user an at-home experience right from switching on the computer. I

I don't think the user needs to feel exceptionally home at the
bootloader so long as the bootloader does its job well - boots the
system asap.

If you really want to lower the barrier then it would be good to have
touchscreen support on devices that have one. With a touchscreen the
user could select from the menu with much more ease than with a mouse.
This however needs the touch sensor come aligned with the screen or
some calibration needs to be done to figure out what part of the touch
sensor corresponds to which part of the screen.

Also if you want the user feel at home so much they don't need to
touch the keyboard how do you tackle the question much more
challenging than how to select from a graphical menu - what to select
from there, or what to load from the disk in case the menu is not
preconfigured.

Thanks

Michal

