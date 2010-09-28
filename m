Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0it2-0008Mf-7G
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 18:43:00 -0400
Received: from [140.186.70.92] (port=41841 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0isz-0008Le-2o
	for grub-devel@gnu.org; Tue, 28 Sep 2010 18:42:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <idv1985@mail.ru>) id 1P0isy-0003Al-2y
	for grub-devel@gnu.org; Tue, 28 Sep 2010 18:42:56 -0400
Received: from f134.mail.ru ([217.69.128.89]:33913)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <idv1985@mail.ru>) id 1P0isx-0003AS-IH
	for grub-devel@gnu.org; Tue, 28 Sep 2010 18:42:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail; 
	h=Message-Id:Content-Transfer-Encoding:Content-Type:Reply-To:Date:Mime-Version:Subject:To:From;
	bh=IhJTrpY+c40BEs60PUEFSXKZWXdWNUcOFdUqIL/WGIg=; 
	b=ykpVXTC0tTRXJdhvKrgR0muGhSVar6llZ2xDIrAo7wHtLO46gRT3U/Z3Axnk8vq0WhKHLOjfDzfDtjHgJhgfxQrnsHo6TIsrpZm6nR34HdtoEjD/JQwN11M+JzpnbWLM;
Received: from mail by f134.mail.ru with local id 1P0isv-0007VN-00
	for grub-devel@gnu.org; Wed, 29 Sep 2010 02:42:53 +0400
Received: from [109.188.12.134] by win.mail.ru with HTTP;
	Wed, 29 Sep 2010 02:42:53 +0400
From: Dmitry Ilyin <idv1985@mail.ru>
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0
X-Mailer: mPOP Web-Mail 2.19
X-Originating-IP: [109.188.12.134]
Date: Wed, 29 Sep 2010 02:42:53 +0400
Content-Type: text/plain; charset=koi8-r
Content-Transfer-Encoding: 8bit
Message-Id: <E1P0isv-0007VN-00.idv1985-mail-ru@f134.mail.ru>
X-Spam: Not detected
X-Mras: Ok
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Several ideas about grub2.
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
X-List-Received-Date: Tue, 28 Sep 2010 22:42:58 -0000

1. Implementation of some progress bar for file reading

Loading files from slow flash or network can sometimes take up to several minutes (Linux initramfs could 
be about 100Mb). And i'm thinking about some progress meter for file loading. It could be print dot per 
megabyte, percent or 34/76Mb style or like this |#######------------|.
Looks like it should be build into grub_disk_read procedue in kern/disk.c or grub_file_read in kern/file.c
Maybe you could give me some hints about best way to do this.

2. Basic text editor

Is it possible to make basic text editor as grub2 module. I'm looking at "ed" 
http://www.gnu.org/fun/jokes/ed.msg.html It will be very usefull to edit text files (grub.cfg for example) 
without booting os. Or there is no write support in filesystem drivers? Maybe hex editor?

3. Installing on loop devices

grub-install fails to work on loop devices. Partition detection doesn't work on loop devices, but you can 
use kpartx. For example we have /dev/loop0, using fdisk we create 2 partitions on this image, kpartx -a 
/dev/loop0 will map partitions to /dev/mapper/loop0p1 and /dev/mapper/loop0p2 which you can format and 
mount, but grub-install will fail (there is no bios drives for them?).
No kernel partition detecion for loop devices is serious problem. Why kernel cannot create /dev/loop0p1 
and /dev/loop0p2 like with real hdds? FreeBSD's md's doesn't have this problem and work like normal disks 
with partitions. But this is not related to grub.
What is the best way to fix installing on loop devices? Fixing grub-probe or grub-install to not using 
grub-probe when it cannot work and hardcode (hd0) prefix for loop devices?

Using grub-mkimage and grub-setup manually works.


