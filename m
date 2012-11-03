Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TUhAl-0005xz-Bh
	for mharc-grub-devel@gnu.org; Sat, 03 Nov 2012 13:06:15 -0400
Received: from eggs.gnu.org ([208.118.235.92]:59897)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TUhAi-0005pX-EV
	for grub-devel@gnu.org; Sat, 03 Nov 2012 13:06:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TUhAh-0000TF-9V
	for grub-devel@gnu.org; Sat, 03 Nov 2012 13:06:12 -0400
Received: from mail-la0-f41.google.com ([209.85.215.41]:33452)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>)
	id 1TUhAd-0000SK-K3; Sat, 03 Nov 2012 13:06:07 -0400
Received: by mail-la0-f41.google.com with SMTP id p5so3687354lag.0
	for <multiple recipients>; Sat, 03 Nov 2012 10:06:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	bh=uJtHHfAB4Ra8cOp0022FV8UumhrTsPx5bOi/s4iXcKk=;
	b=L/UPEuY7u3kLnZH4JkjtLvtwzcWQu+4bC7sATrsD61m6bQWCv+vQ7YUOThJMqMoC30
	GqsbrBsEE/3mvrhS3dmIMctK7vNLJEgTix/ma8e7i4pUPOxnSiwpavmtnpZbgIhN/ueo
	UhrhL5o7McJMDBUFjwRWsLq4SsB1ZYc2GQYjqnXmWmXPYmP++5Z6lCVkekd0bPmgjhC6
	+7WsQ5fr9/E8/gqwmIsdJYYRciSk4iwwRY7rd2d2RKuFxYXoTfdhtxEzvlDbRK11nbFA
	5FIAMdhGJ5Qq7JvpNWPsqDcgbztape+8SGo2yI2R90Grv3+LkdXaKbgy1w8C1+mz9U6V
	ORiQ==
Received: by 10.112.13.139 with SMTP id h11mr1978614lbc.99.1351962366339;
	Sat, 03 Nov 2012 10:06:06 -0700 (PDT)
Received: from opensuse.site (ppp83-237-1-208.pppoe.mtu-net.ru. [83.237.1.208])
	by mx.google.com with ESMTPS id b8sm4166387lbn.8.2012.11.03.10.06.04
	(version=SSLv3 cipher=OTHER); Sat, 03 Nov 2012 10:06:05 -0700 (PDT)
Date: Sat, 3 Nov 2012 21:05:59 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: Ulf Zibis <Ulf.Zibis@gmx.de>
Subject: Re: How many sectors for GRUB 2
Message-ID: <20121103210559.7b75a923@opensuse.site>
In-Reply-To: <50954871.7000300@gmx.de>
References: <50945DB2.7090903@gmx.de> <20121103132052.74bd4e47@opensuse.site>
	<509522A8.20900@gmx.de> <20121103180415.27b6be3f@opensuse.site>
	<509528ED.7090105@gmx.de> <20121103184636.70d8b574@opensuse.site>
	<50953A5C.1070002@gmx.de> <20121103195806.7d14a130@opensuse.site>
	<50954871.7000300@gmx.de>
X-Mailer: Claws Mail 3.8.1 (GTK+ 2.24.10; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.215.41
Cc: help-grub@gnu.org, grub-devel@gnu.org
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
X-List-Received-Date: Sat, 03 Nov 2012 17:06:13 -0000

В Sat, 03 Nov 2012 17:38:09 +0100
Ulf Zibis <Ulf.Zibis@gmx.de> пишет:

> Am 03.11.2012 16:58, schrieb Andrey Borzenkov:
> >> No, I'm absolutely unsure. That's why I'm asking here on the list.
> >> My question in little other words: How to dertermine, how many
> >> bytes of the gap between MBR and 1st partition are used by GRUB 2,
> >> so should not be deleted or shrinked or used otherwise
> >>
> >
> > You could try findgrub
> > http://www.unixversal.com/linux/openSUSE/findgrub-4.4.1.tgz and/or
> > bootinfoscript
> > (https://github.com/arvidjaar/bootinfoscript/blob/master/bootinfoscript
> > - I point to my repo because SF variant did not work with GRUB2 we
> >    have here on openSUSE). Both scripts scan disks for bootloaders.
> 
> Thanks!
> Hm, it seems you are now getting unsure about your first answer:
> "core.img is *the* part of grub which is installed in MBR gap"
> 

core.img is the part that is installed in MBR gap, but it does not mean
that it was this particular file. grub-install creates core.img
in /boot/grub and embeds it in the same run, but it is also possible to
directly use

grub-mkimage -o /tmp/foo.img ...
grub-bios-setup -c /tmp/foo.img ...

You wanted to be absolutely safe and sure. The only way to be is to
reinstall grub using grub-install.

> Hopefully some developers are reading this thread. Maybe they could
> implement a new option, reporting GRUB 2's size in the MBR gap.
> 

Did you try any of script I mentioned? If they did not work we need to
fix them.

