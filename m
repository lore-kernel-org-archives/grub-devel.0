Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5cNZ-0002aF-P2
	for mharc-grub-devel@gnu.org; Fri, 01 Apr 2011 07:19:01 -0400
Received: from [140.186.70.92] (port=36634 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5boV-0001cT-1E
	for grub-devel@gnu.org; Fri, 01 Apr 2011 06:42:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <r.wolf.conf@gmail.com>) id 1Q5boT-00082N-Pv
	for grub-devel@gnu.org; Fri, 01 Apr 2011 06:42:46 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:45423)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <r.wolf.conf@gmail.com>)
	id 1Q5boT-00081D-Eh; Fri, 01 Apr 2011 06:42:45 -0400
Received: by wwi18 with SMTP id 18so372801wwi.0
	for <multiple recipients>; Fri, 01 Apr 2011 03:42:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:date:from:reply-to:to:subject:in-reply-to
	:message-id:references:user-agent:mime-version:content-type;
	bh=7zLhQykZ9Bv4UIrGnr+JAMjetBplj4li5BtCUtduHPI=;
	b=WF/wX0fIYyT7hVtAYyrc/u5ugxXMHJbnRL8nFva3PYL2xKg67g5gW0/B8b8/hucZ2X
	jbU/+NlmFygk/0gASVfLgTMe+7ygydoWWaO8+gANPmJvPCrXp3o9E3i9F7je0mdZPYHw
	6ePV7fnr7brF3+DbnoZpv1CSatxZZsae6jxLU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:reply-to:to:subject:in-reply-to:message-id:references
	:user-agent:mime-version:content-type;
	b=C+sqMjMYUtVmDVRw30VqbQa05/72Zqtm/0yTRjOQbnl2BwkkehCUZ5/3NlfQtwi/jX
	l7Q8huJ5eRomuFHSLqHyCJTGZz+Wb0ow8ESZSEEFTGnc6ezwbEvZ6dCPTZb/hoIGVs0J
	nE+y9U/tMz1pge5UlP5S5Qaz35WyQOjoP084U=
Received: by 10.227.29.30 with SMTP id o30mr3896545wbc.185.1301654563790;
	Fri, 01 Apr 2011 03:42:43 -0700 (PDT)
Received: from [192.168.246.2] (static.113.221.47.78.clients.your-server.de
	[78.47.221.113])
	by mx.google.com with ESMTPS id b20sm1184055wbb.50.2011.04.01.03.42.41
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 01 Apr 2011 03:42:42 -0700 (PDT)
Date: Fri, 1 Apr 2011 12:42:40 +0200 (CEST)
From: Robert Wolf <r.wolf.conf@gmail.com>
To: grub-devel@gnu.org, help-grub@gnu.org
In-Reply-To: <20110331075151.GU9163@riva.ucam.org>
Message-ID: <alpine.DEB.2.02.1104011224400.1811@fynir.frysvc.bet>
References: <20110330022536.GQ9163@riva.ucam.org>
	<F1.A0.29678.EB5D39D4@cdptpa-omtalb.mail.rr.com>
	<20110331075151.GU9163@riva.ucam.org>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.41
X-Mailman-Approved-At: Fri, 01 Apr 2011 07:19:00 -0400
Cc: 
Subject: Re: Full documentation for GRUB2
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
X-List-Received-Date: Fri, 01 Apr 2011 10:42:47 -0000


Hallo,

the reason for my request of the complete grub2 documentation did come when I 
wanted to boot ubuntu livecd and knoppix livedvd from NTFS partition of windows 
vista.

It is possible to boot these livecd/dvd distros from HD without installing and 
without booting it from CD/DVD medium. But you need some better boot loader as 
Windows boot loader. I did some tests with USB flash drive using syslinux and 
it works. But USB flash is not so fast and "stable" as normal HD.

So I have copied ubuntu ISO and Knoppix files to HD with NTFS. AFAIK grub 
legacy does not support NTFS, so I decided to grub2.

I have started ubuntu live CD from CD and I wanted to install grub2 as written 
in the manual using "grub-install /dev/sda"

But there is a problem. The running liveCD system has no real partition with 
/boot and the grub-install writes error:

# grub-install /dev/sda
/usr/sbin/grub-probe: error: cannot find a device for /boot/grub (is /dev mounted?)

Ok, I found the solution using --root-directory

# mkdir /root/d
# mount /dev/sda2 /root/d
# grub-install --root-directory=/root/d /dev/sda
Installation finished. No error reported.

Fine, grub2 is installed, now the config. I have read the config is generated 
using update-grub. I wanted to generate basic template and then update it for 
my needs. But 

# update-grub
/usr/sbin/grub-probe: error: cannot find a device for / (is /dev mounted?).

Other problem - grub-probe cannot handle aufs (unionfs). In fact, update-grub 
is only wrapper to grub-mkconfig, but grub-mkconfig has no option to skip 
grub-probe. So I have ended without config.

But this should be no problem, I can write menu.lst for grub legacy, it should 
no be so much complex to write grub.cfg for grub2. I wanted hidden menu with 
timeout 5 seconds and show menu if ESC pressed. If none press the key, it will 
boot Windows Vista, if anyone (me) press the key, he can choose ubuntu or 
knoppix live.

For the hidden menu, I have found the functionality in /etc/grub.d and 
/etc/defaults/grub and then I wanted to see possibilities and I have found, 
that some commands are missing in the official documentation. I found the 
description on some other page.



The source-code reading is "solution" only for those, who really have free time 
and who understand source code. If I could vote, it would be better, if the 
developers write documentation too - does not matter if only short comment in 
source code or in the command help (--help) or detailed description in the 
documentation file. At least short comment with parameters description and 
possible values would be very nice, because other people can better understand 
the code and make tests and write more detailed documentation.



Regards,

Wolf.

