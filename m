Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wisq5-0006eM-Vs
	for mharc-grub-devel@gnu.org; Fri, 09 May 2014 18:00:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47418)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Wispw-0006cg-UJ
	for grub-devel@gnu.org; Fri, 09 May 2014 18:00:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Wispp-00085o-F5
	for grub-devel@gnu.org; Fri, 09 May 2014 18:00:12 -0400
Received: from plane.gmane.org ([80.91.229.3]:47642)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Wispp-00081a-9I
	for grub-devel@gnu.org; Fri, 09 May 2014 18:00:05 -0400
Received: from list by plane.gmane.org with local (Exim 4.69)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Wispm-000346-NU
	for grub-devel@gnu.org; Sat, 10 May 2014 00:00:03 +0200
Received: from nat1.boi.coloc8.net ([64.128.91.251])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 10 May 2014 00:00:02 +0200
Received: from sanelson by nat1.boi.coloc8.net with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 10 May 2014 00:00:02 +0200
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Sam Nelson <sanelson@siliconfuture.net>
Subject: Re: [RFT] Truecrypt rescue image support
Date: Fri, 9 May 2014 21:55:54 +0000 (UTC)
Message-ID: <loom.20140509T233410-35@post.gmane.org>
References: <5275B419.7010207@gmail.com>
	<CAE4vfc+ALre8eUD-4goakVfr3aJ-aTcvGr0hhnr3+V8z2VjQTw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: sea.gmane.org
User-Agent: Loom/3.14 (http://gmane.org/)
X-Loom-IP: 64.128.91.251 (Mozilla/5.0 (Macintosh;
	Intel Mac OS X 10_9_2) AppleWebKit/537.36 (KHTML, like Gecko)
	Chrome/34.0.1847.131 Safari/537.36)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 80.91.229.3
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
X-List-Received-Date: Fri, 09 May 2014 22:00:20 -0000

Hello,

Thanks for creating this great feature!  I recently had a chance
to test this but I ran into a strange problem when using the TrueCrypt
rescue ISO.  I created a bootable USB thumb drive which contained
the rescue ISO and loaded it on boot using the grub truecrypt module
you created.  The rescue ISO boots just fine but when I enter the
password I only get a "invalid password" prompt.  I can verify that
the password I am using is correct by burning the exact same ISO
to a CDR disk and booting with it.  When booted from a CD, the
password is accepted.

It is quite possible I am just configuring something wrong.  Following
are a complete list of steps that I used to create the bootable
thumb drive, maybe you will see something I am missing.

My Software Versions: OS: Ubuntu 14.04 LTS grub: 2.02~beta2-9 parted:
2.3

Complete Steps (assuming /dev/sdb is USB thumb drive)
  sudo parted -s -- /dev/sdb mklabel msdos
  sudo parted -s -- /dev/sdb mkpart primary fat32 1 -1
  sudo parted -s -- /dev/sdb set 1 boot on
  sudo mkfs.vfat /dev/sdb1
  sudo mkdir /mnt/truecrypt
  sudo mount /dev/sdb1 /mnt/truecrypt/
  sudo grub-install /dev/sdb --root-directory=/mnt/truecrypt --modules=truecrypt
  sudo cp truecrypt-rescue-cd.iso /mnt/truecrypt/boot

Then I created /mnt/truecrypt/boot/grub.cfg
  menuentry "Truecrypt Rescue" {
    truecrypt /boot/truecrypt-rescue-cd.iso
  }

At this point I use the thumbdrive to boot the target system.  I
select "Truecrypt Rescue" from the grub menu and the rescue image
boots OK.  However, as I mentioned before, the password is not
accepted.

I am able to help test if you can think of any steps I should try.

Best regards,

Sam Nelson


