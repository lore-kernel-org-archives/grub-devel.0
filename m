Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OI4Oz-0004tk-5M
	for mharc-grub-devel@gnu.org; Fri, 28 May 2010 14:35:25 -0400
Received: from [140.186.70.92] (port=40935 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OI4OP-0004dz-6n
	for grub-devel@gnu.org; Fri, 28 May 2010 14:35:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bakshi12@gmail.com>) id 1OI4OF-0008G1-Sf
	for grub-devel@gnu.org; Fri, 28 May 2010 14:34:40 -0400
Received: from mail-pv0-f169.google.com ([74.125.83.169]:53716)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bakshi12@gmail.com>) id 1OI4OF-0008Fg-O9
	for grub-devel@gnu.org; Fri, 28 May 2010 14:34:39 -0400
Received: by pvc21 with SMTP id 21so1471956pvc.0
	for <grub-devel@gnu.org>; Fri, 28 May 2010 11:34:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=0k1ds9DJmd7yWnZaswTj3DeY58GmiygBmNjmtsXk7zw=;
	b=xBPoDQm42oiK2uSYZAbz8gKlpTlElpneW/tbWgmlM08zuymcLc7OmPy0LWTEFUn0N2
	Th50srJbjLRiCU4m9iYbcL+YA20jInPChKwic5meqO8SZhWyNHd1tNIwyqkcA1IunJ5J
	nl40vzwHKFT+PSoBLcWuoE/qWBr/IsyB5/LOg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	b=d+rgG2DAZ4b5l4rPuOQFsVDJsr+RbkCXgWUbehcx1MHfJUWxH8fNTfv9xbAyxonn8g
	9u0XcypPnT2Twsr4AsYgO05hK5TsuIx5lhrhX6pGFjznMWn9RuJdV8MqQT/MdYoQhYgO
	FUsRIMY33Kagv7eP9XBcfY+f0B24f+tL0FI4w=
Received: by 10.115.144.3 with SMTP id w3mr592492wan.7.1275071677714;
	Fri, 28 May 2010 11:34:37 -0700 (PDT)
Received: from shiva.selfip.org ([113.21.77.61])
	by mx.google.com with ESMTPS id b6sm21631347wam.21.2010.05.28.11.34.36
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 28 May 2010 11:34:37 -0700 (PDT)
Date: Sat, 29 May 2010 00:04:29 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20100529000429.54631190@shiva.selfip.org>
X-Mailer: Claws Mail 3.7.6 (GTK+ 2.20.1; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: error : file name required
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
X-List-Received-Date: Fri, 28 May 2010 18:35:22 -0000

Dear list,

I have already have a pendrive with grub installed ( 1.96 ) with
different linux distro like puppy, backtrack etc... as well as memtest,dban, 
hdt and so on. I am trying to boot the debain iso image with grub
loopback facility. So I have placed the iso in my pen drive ( which has two partitions) and added the following in the grub.cfg 

`````````````````````````````
menuentry "debian-testing-amd64-netinst.iso" {
set root=(hd0,2)
loopback /debian-testing-amd64-netinst.iso
linux (loop)/install.amd/vmlinuz vga=normal --
initrd (loop)/install.amd/initrd.gz
}
````````````````````````

I confirm that I have already tested the iso image through "mount -o
loop" about the presence of install.amd/vmlinuz and
install.amd/initrd.gz

But grub reports with this loopback iso as

``````````````````````````````````
error: file name required
`````````````````````````````````````

What file name grub is looking for ? Any clue ?


Thanks 


