Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqT7c-0000nH-I2
	for mharc-grub-devel@gnu.org; Tue, 10 Dec 2013 14:37:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36419)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <info@gluglug.org.uk>) id 1VqT7V-0000i7-CW
	for grub-devel@gnu.org; Tue, 10 Dec 2013 14:37:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <info@gluglug.org.uk>) id 1VqT7P-00067T-IQ
	for grub-devel@gnu.org; Tue, 10 Dec 2013 14:37:25 -0500
Received: from web006.ispnoc.net ([178.21.20.23]:54397)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <info@gluglug.org.uk>) id 1VqT7P-00067M-BZ
	for grub-devel@gnu.org; Tue, 10 Dec 2013 14:37:19 -0500
Received: from cpc32-basl10-2-0-cust199.20-1.cable.virginm.net
	([82.16.204.200] helo=[192.168.0.15])
	by web006.ispnoc.net with esmtpsa (TLSv1:DHE-RSA-CAMELLIA256-SHA:256)
	(Exim 4.80.1) (envelope-from <info@gluglug.org.uk>)
	id 1VqT6f-0002CC-Td
	for grub-devel@gnu.org; Tue, 10 Dec 2013 20:36:33 +0100
Message-ID: <52A76D6C.6070608@gluglug.org.uk>
Date: Tue, 10 Dec 2013 19:37:16 +0000
From: The Gluglug <info@gluglug.org.uk>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:24.0) Gecko/20100101 Thunderbird/24.1.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: flash drive timing out, can't boot vmlinuz/initrd (coreboot payload)
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 178.21.20.23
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
X-List-Received-Date: Tue, 10 Dec 2013 19:37:31 -0000

I am trying to boot a USB flash drive in GRUB2, when used as a payload 
for coreboot.
This is on a Lenovo Thinkpad X60.

I am using this config to boot from a Trisquel live USB (the config in 
correct; it has worked on occasion):
menuentry 'Boot Trisquel USB' {
     linux (usb0)/casper/vmlinuz boot=casper noprompt noeject idle=halt
     initrd (usb0)/casper/initrd
}

Sometimes, the linux line fails, and I am taken back to grub menu.
Other times, the linux line works, but the initrd line fails (in this 
case, it boots the kernel but it panics)
Sometimes both lines work, and I am able to boot into a Trisquel live 
usb sucessfully - very rarely.
Regardless, when one of the 2 above is true (either vmlinuz and/or 
initrd fails to load), I get this message:
error: USB Mass Storage request failed

Premise: me and phcoder think its a bad/slow USB drive.

Here are the attempted fixes (reposted so that they never expire):
http://paste.debian.net/70166/
After this, I got the message:
error: USB Mass Storage request failed (USB Error 7).

Then I tried this (reposted to never expire):
http://paste.debian.net/70171/
(increase timeout from 1 second to 10 seconds)

This changed nothing, so then this fix was attempted (after reverting 
the patches above):
http://paste.debian.net/70174/

After this change, USB booting worked successfully 3 times, but then 
started failing again with these errors:
error: USB Mass Storage stalled

Then this fix was attempted (after reverting the above):
http://paste.debian.net/70186/

This also changed nothing.


What other approaches could be taken to resolve this issue?


