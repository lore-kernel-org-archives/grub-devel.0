Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOqRN-0000Sz-1T
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2008 03:24:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOqRK-0000Si-JJ
	for grub-devel@gnu.org; Tue, 12 Feb 2008 03:24:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOqRH-0000SV-N4
	for grub-devel@gnu.org; Tue, 12 Feb 2008 03:24:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOqRH-0000SS-HD
	for grub-devel@gnu.org; Tue, 12 Feb 2008 03:24:27 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <janneke-list@xs4all.nl>)
	id 1JOqRG-0008FV-S0
	for grub-devel@gnu.org; Tue, 12 Feb 2008 03:24:27 -0500
Received: from edu-smtp-02.edutel.nl ([88.159.1.222])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>) id 1JOqRF-0004XG-QS
	for grub-devel@gnu.org; Tue, 12 Feb 2008 03:24:26 -0500
Received: from peder.flower (100-195-ftth.onsbrabantnet.nl [88.159.195.100])
	by edu-smtp-02.edutel.nl (Postfix) with ESMTP id BAAF111E63D;
	Tue, 12 Feb 2008 09:29:20 +0100 (CET)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id 0DF6AAC87E;
	Tue, 12 Feb 2008 09:24:21 +0100 (CET)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080211194811.GB30364@thorin>
References: <20080211160152.GA7448@thorin>
	<1202755197.24963.17.camel@peder.flower>
	<20080211194811.GB30364@thorin>
Content-Type: multipart/mixed; boundary="=-kuJqVdOdKXloN4A3ecD0"
Organization: lilypond-design.org
Date: Tue, 12 Feb 2008 09:24:21 +0100
Message-Id: <1202804661.24963.25.camel@peder.flower>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] improve error handling in util/
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Feb 2008 08:24:30 -0000


--=-kuJqVdOdKXloN4A3ecD0
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Robert Millan:

> And with -vv ?

See attached.

Greetings,

Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org

--=-kuJqVdOdKXloN4A3ecD0
Content-Disposition: attachment; filename=grub.log
Content-Type: text/x-log; name=grub.log; charset=UTF-8
Content-Transfer-Encoding: 7bit

grub-probe: info: changing current directory to /dev/mapper
grub-probe: info: opening lvmraid-lvm1
grub-probe: error: unknown device
kern/disk.c:220: Opening `hd0'...
kern/disk.c:299: Opening `hd0' failed.
kern/disk.c:312: Closing `hd0'.
kern/disk.c:220: Opening `hd0'...
kern/disk.c:299: Opening `hd0' failed.
kern/disk.c:312: Closing `hd0'.
kern/disk.c:220: Opening `hd1'...
kern/disk.c:299: Opening `hd1' failed.
kern/disk.c:312: Closing `hd1'.
kern/disk.c:220: Opening `hd1'...
kern/disk.c:299: Opening `hd1' failed.
kern/disk.c:312: Closing `hd1'.
kern/disk.c:220: Opening `hd2'...
kern/disk.c:299: Opening `hd2' failed.
kern/disk.c:312: Closing `hd2'.
kern/disk.c:220: Opening `hd2'...
kern/disk.c:299: Opening `hd2' failed.
kern/disk.c:312: Closing `hd2'.
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd0'...
kern/disk.c:299: Opening `hd0' failed.
kern/disk.c:312: Closing `hd0'.
kern/disk.c:220: Opening `hd0'...
kern/disk.c:299: Opening `hd0' failed.
kern/disk.c:312: Closing `hd0'.
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd1'...
kern/disk.c:299: Opening `hd1' failed.
kern/disk.c:312: Closing `hd1'.
kern/disk.c:220: Opening `hd1'...
kern/disk.c:299: Opening `hd1' failed.
kern/disk.c:312: Closing `hd1'.
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd2'...
kern/disk.c:299: Opening `hd2' failed.
kern/disk.c:312: Closing `hd2'.
kern/disk.c:220: Opening `hd2'...
kern/disk.c:299: Opening `hd2' failed.
kern/disk.c:312: Closing `hd2'.
kern/disk.c:220: Opening `lvmraid-lvm1'...
kern/disk.c:299: Opening `lvmraid-lvm1' failed.
kern/disk.c:312: Closing `lvmraid-lvm1'.
error: unknown device

--=-kuJqVdOdKXloN4A3ecD0
Content-Disposition: attachment; filename=sudo-grub.log
Content-Type: text/x-log; name=sudo-grub.log; charset=UTF-8
Content-Transfer-Encoding: 7bit

grub-probe: info: the size of hd0 is 625142448
grub-probe: info: opening the device `/dev/sda'
grub-probe: info: the size of hd0 is 625142448
grub-probe: info: the size of hd0 is 625142448
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: the size of hd0 is 625142448
grub-probe: info: opening the device `/dev/sda'
grub-probe: info: the size of hd0 is 625142448
grub-probe: info: opening the device `/dev/sda'
grub-probe: info: the size of hd0 is 625142448
kern/disk.c:220: Opening `hd0'...
kern/disk.c:364: Reading `hd0'...
kern/disk.c:364: Reading `hd0'...
kern/disk.c:364: Reading `hd0'...
kern/disk.c:364: Reading `hd0'...
kern/disk.c:312: Closing `hd0'.
kern/disk.c:220: Opening `hd0'...
kern/partition.c:108: Detecting gpt_partition_map...
kern/disk.c:364: Reading `hd0'...
kern/partition.c:114: gpt_partition_map detection failed.
kern/partition.c:108: Detecting apple_partition_map...
kern/disk.c:364: Reading `hd0'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/partition.c:114: apple_partition_map detection failed.
kern/partition.c:108: Detecting pc_partition_map...
kern/disk.c:364: Reading `hd0'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/partition.c:119: pc_partition_map detection succeeded.
kern/disk.c:364: Reading `hd0'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/disk.c:220: Opening `hd0,1'...
kern/disk.c:364: Reading `hd0,1'...
kern/disk.c:364: Reading `hd0,1'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd0,1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/disk.c:364: Reading `hd0,1'...
kern/disk.c:364: Reading `hd0,1'...
kern/disk.c:364: Reading `hd0,1'...
kern/disk.c:220: Opening `hd0,1'...
kern/disk.c:364: Reading `hd0,1'...
kern/disk.c:364: Reading `hd0,1'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd0,1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/disk.c:312: Closing `hd0,1'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd0'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
kern/disk.c:220: Opening `hd0,5'...
kern/disk.c:364: Reading `hd0,5'...
kern/disk.c:364: Reading `hd0,5'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd0,5'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd0,5'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
kern/disk.c:364: Reading `hd0,5'...
kern/disk.c:364: Reading `hd0,5'...
kern/disk.c:364: Reading `hd0,5'...
kern/disk.c:364: Reading `hd0,5'...
kern/disk.c:312: Closing `hd0,5'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x250ad4ad, len 0x380214
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
kern/disk.c:364: Reading `hd0'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x82, start 0x250ad4ae, len 0x380213
kern/disk.c:220: Opening `hd0,6'...
kern/disk.c:364: Reading `hd0,6'...
kern/disk.c:364: Reading `hd0,6'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd0,6'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd0,6'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x250ad4ad, len 0x380214
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
kern/disk.c:364: Reading `hd0,6'...grub-probe: info: opening the device `/dev/sda'
grub-probe: info: the size of hd1 is 625142448
grub-probe: info: opening the device `/dev/sdb'
grub-probe: info: the size of hd1 is 625142448
grub-probe: info: the size of hd1 is 625142448
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: the size of hd1 is 625142448
grub-probe: info: opening the device `/dev/sdb'
grub-probe: info: the size of hd1 is 625142448
grub-probe: info: opening the device `/dev/sdb'
grub-probe: info: the size of hd1 is 625142448

partmap/pc.c:141: partition 0: flag 0x0, type 0x82, start 0x250ad4ae, len 0x380213
kern/disk.c:364: Reading `hd0,6'...
kern/disk.c:364: Reading `hd0,6'...
kern/disk.c:364: Reading `hd0,6'...
kern/disk.c:364: Reading `hd0,6'...
kern/disk.c:312: Closing `hd0,6'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
kern/disk.c:312: Closing `hd0'.
kern/disk.c:220: Opening `hd1'...
kern/disk.c:364: Reading `hd1'...
kern/disk.c:364: Reading `hd1'...
kern/disk.c:364: Reading `hd1'...
kern/disk.c:364: Reading `hd1'...
kern/disk.c:312: Closing `hd1'.
kern/disk.c:220: Opening `hd1'...
kern/partition.c:108: Detecting gpt_partition_map...
kern/disk.c:364: Reading `hd1'...
kern/partition.c:114: gpt_partition_map detection failed.
kern/partition.c:108: Detecting apple_partition_map...
kern/disk.c:364: Reading `hd1'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/partition.c:114: apple_partition_map detection failed.
kern/partition.c:108: Detecting pc_partition_map...
kern/disk.c:364: Reading `hd1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/partition.c:119: pc_partition_map detection succeeded.
kern/disk.c:364: Reading `hd1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/disk.c:220: Opening `hd1,1'...
kern/disk.c:364: Reading `hd1,1'...
kern/disk.c:364: Reading `hd1,1'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd1,1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/disk.c:364: Reading `hd1,1'...
kern/disk.c:364: Reading `hd1,1'...
kern/disk.c:364: Reading `hd1,1'...
kern/disk.c:220: Opening `hd1,1'...
kern/disk.c:364: Reading `hd1,1'...
kern/disk.c:364: Reading `hd1,1'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd1,1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/disk.c:312: Closing `hd1,1'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd1'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
kern/disk.c:220: Opening `hd1,5'...
kern/disk.c:364: Reading `hd1,5'...
kern/disk.c:364: Reading `hd1,5'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd1,5'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd1,5'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
kern/disk.c:364: Reading `hd1,5'...
kern/disk.c:364: Reading `hd1,5'...
kern/disk.c:364: Reading `hd1,5'...
kern/disk.c:364: Reading `hd1,5'...
kern/disk.c:312: Closing `hd1,5'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x250ad4ad, len 0x380214
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
kern/disk.c:364: Reading `hd1'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x82, start 0x250ad4ae, len 0x380213
kern/disk.c:220: Opening `hd1,6'...
kern/disk.c:364: Reading `hd1,6'...
kern/disk.c:364: Reading `hd1,6'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd1,6'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmgrub-probe: info: opening the device `/dev/sdb'
grub-probe: info: the size of hd2 is 976773168
grub-probe: info: opening the device `/dev/sdc'
grub-probe: info: the size of hd2 is 976773168
grub-probe: info: the size of hd2 is 976773168
grub-probe: info: the size of hd2 is 976773168
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: the size of hd2 is 976773168
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
ap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd1,6'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x250ad4ad, len 0x380214
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
kern/disk.c:364: Reading `hd1,6'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x82, start 0x250ad4ae, len 0x380213
kern/disk.c:364: Reading `hd1,6'...
kern/disk.c:364: Reading `hd1,6'...
kern/disk.c:364: Reading `hd1,6'...
kern/disk.c:364: Reading `hd1,6'...
kern/disk.c:312: Closing `hd1,6'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
kern/disk.c:312: Closing `hd1'.
kern/disk.c:220: Opening `hd2'...
kern/disk.c:364: Reading `hd2'...
kern/disk.c:364: Reading `hd2'...
kern/disk.c:364: Reading `hd2'...
kern/disk.c:364: Reading `hd2'...
kern/disk.c:312: Closing `hd2'.
kern/disk.c:220: Opening `hd2'...
kern/partition.c:108: Detecting gpt_partition_map...
kern/disk.c:364: Reading `hd2'...
kern/partition.c:114: gpt_partition_map detection failed.
kern/partition.c:108: Detecting apple_partition_map...
kern/disk.c:364: Reading `hd2'...
partmap/apple.c:124: partition 0: bad magic (found 0x0; wanted 0x504d
kern/partition.c:114: apple_partition_map detection failed.
kern/partition.c:108: Detecting pc_partition_map...
kern/disk.c:364: Reading `hd2'...
partmap/pc.c:141: partition 0: flag 0x80, type 0x83, start 0x1, len 0x9896
kern/partition.c:119: pc_partition_map detection succeeded.
kern/disk.c:364: Reading `hd2'...
partmap/pc.c:141: partition 0: flag 0x80, type 0x83, start 0x1, len 0x9896
kern/disk.c:220: Opening `hd2,1'...
kern/disk.c:364: Reading `hd2,1'...
kern/disk.c:364: Reading `hd2,1'...
partmap/apple.c:124: partition 0: bad magic (found 0x0; wanted 0x504d
kern/disk.c:364: Reading `hd2,1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0x83, start 0x1, len 0x9896
kern/disk.c:364: Reading `hd2,1'...
kern/disk.c:364: Reading `hd2,1'...
kern/disk.c:364: Reading `hd2,1'...
kern/disk.c:364: Reading `hd2,1'...
kern/disk.c:312: Closing `hd2,1'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x83, start 0x9897, len 0x3a37c799
kern/disk.c:220: Opening `hd2,2'...
kern/disk.c:364: Reading `hd2,2'...
kern/disk.c:364: Reading `hd2,2'...
partmap/apple.c:124: partition 0: bad magic (found 0x0; wanted 0x504d
kern/disk.c:364: Reading `hd2,2'...
partmap/pc.c:141: partition 0: flag 0x80, type 0x83, start 0x1, len 0x9896
partmap/pc.c:141: partition 1: flag 0x0, type 0x83, start 0x9897, len 0x3a37c799
kern/disk.c:364: Reading `hd2,2'...
kern/disk.c:364: Reading `hd2,2'...
kern/disk.c:364: Reading `hd2,2'...
kern/disk.c:220: Opening `hd2,2'...
kern/disk.c:364: Reading `hd2,2'...
kern/disk.c:364: Reading `hd2,2'...
partmap/apple.c:124: partition 0: bad magic (found 0x0; wanted 0x504d
kern/disk.c:364: Reading `hd2,2'...
partmap/pc.c:141: partition 0: flag 0x80, type 0x83, start 0x1, len 0x9896
partmap/pc.c:141: partition 1: flag 0x0, type 0x83, start 0x9897, len 0x3a37c799
kern/disk.c:312: Closing `hd2,2'.
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:312: Closing `hd2'.
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `lvmplain-lvm0'...
kern/disk.c:364: Reading `lvmplain-lvm0'...
kern/disk.c:364: Reading `hd2,2'...
kern/disk.c:312: Closing `lvmplain-lvm0'.
kern/disk.c:220: Opening `lvmplain-lvm0'...
kern/disk.c:312: Closing `lvmplain-lvm0'.
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `lvmraid-lvm2'...
kern/disk.c:364: Reading `lvmraid-lvm2'...
kern/disk.c:364: Reading `hd1,1'...
kern/disk.c:312: Closing `lvmraid-lvm2'.
kern/disk.c:2grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: the size of hd0 is 625142448
grub-probe: info: opening the device `/dev/sda'
grub-probe: info: the size of hd0 is 625142448
grub-probe: info: the size of hd0 is 625142448
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: opening the device `/dev/sda1'
grub-probe: info: the size of hd0 is 625142448
grub-probe: info: the size of hd0 is 625142448
grub-probe: info: opening the device `/dev/sda'
grub-probe: info: opening the device `/dev/sda'
grub-probe: info: the size of hd0 is 625142448
20: Opening `lvmraid-lvm2'...
kern/disk.c:312: Closing `lvmraid-lvm2'.
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `lvmraid-lvm1'...
kern/disk.c:364: Reading `lvmraid-lvm1'...
kern/disk.c:364: Reading `hd1,1'...
kern/disk.c:312: Closing `lvmraid-lvm1'.
kern/disk.c:220: Opening `lvmraid-lvm1'...
kern/disk.c:312: Closing `lvmraid-lvm1'.
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `lvmraid-lvm0'...
kern/disk.c:364: Reading `lvmraid-lvm0'...
kern/disk.c:364: Reading `hd1,1'...
kern/disk.c:312: Closing `lvmraid-lvm0'.
kern/disk.c:220: Opening `lvmraid-lvm0'...
kern/disk.c:312: Closing `lvmraid-lvm0'.
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd0'...
kern/disk.c:364: Reading `hd0'...
kern/disk.c:312: Closing `hd0'.
kern/disk.c:220: Opening `hd0'...
kern/partition.c:108: Detecting gpt_partition_map...
kern/disk.c:364: Reading `hd0'...
kern/partition.c:114: gpt_partition_map detection failed.
kern/partition.c:108: Detecting apple_partition_map...
kern/disk.c:364: Reading `hd0'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/partition.c:114: apple_partition_map detection failed.
kern/partition.c:108: Detecting pc_partition_map...
kern/disk.c:364: Reading `hd0'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/partition.c:119: pc_partition_map detection succeeded.
kern/disk.c:364: Reading `hd0'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd0,1'...
kern/disk.c:364: Reading `hd0,1'...
kern/disk.c:364: Reading `hd0,1'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd0,1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/disk.c:364: Reading `hd0,1'...
kern/disk.c:312: Closing `hd0,1'.
disk/raid.c:517: Found array: md0
kern/disk.c:220: Opening `hd0,1'...
kern/disk.c:364: Reading `hd0,1'...
kern/disk.c:364: Reading `hd0,1'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd0,1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
disk/raid.c:543: Array is RAID level 1, but the size of disk 0 (0x2542eab0) doesn't match with size indicated by superblock (0x24ed0a00).  Assuming superblock is wrong.
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd0'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd0,5'...
kern/disk.c:364: Reading `hd0,5'...
kern/disk.c:364: Reading `hd0,5'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd0,5'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd0,5'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
kern/disk.c:364: Reading `hd0,5'...
kern/disk.c:312: Closing `hd0,5'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x250ad4ad, len 0x380214
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
kern/disk.c:364: Reading `hd0'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x82, start 0x250ad4ae, len 0x380213
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd0,6'...
kern/disk.c:364: Reading `hd0,6'...
kern/disk.c:364: Reading `hd0,6'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256grub-probe: info: opening the device `/dev/sda'
grub-probe: info: opening the device `/dev/sda'
grub-probe: info: the size of hd1 is 625142448
grub-probe: info: opening the device `/dev/sdb'
grub-probe: info: the size of hd1 is 625142448
grub-probe: info: the size of hd1 is 625142448
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: opening the device `/dev/sdb1'
grub-probe: info: the size of hd1 is 625142448
grub-probe: info: the size of hd1 is 625142448
grub-probe: info: opening the device `/dev/sdb'
grub-probe: info: opening the device `/dev/sdb'
; wanted 0x504d
kern/disk.c:364: Reading `hd0,6'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd0,6'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x250ad4ad, len 0x380214
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
kern/disk.c:364: Reading `hd0,6'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x82, start 0x250ad4ae, len 0x380213
kern/disk.c:364: Reading `hd0,6'...
kern/disk.c:312: Closing `hd0,6'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
kern/disk.c:312: Closing `hd0'.
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd1'...
kern/disk.c:364: Reading `hd1'...
kern/disk.c:312: Closing `hd1'.
kern/disk.c:220: Opening `hd1'...
kern/partition.c:108: Detecting gpt_partition_map...
kern/disk.c:364: Reading `hd1'...
kern/partition.c:114: gpt_partition_map detection failed.
kern/partition.c:108: Detecting apple_partition_map...
kern/disk.c:364: Reading `hd1'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/partition.c:114: apple_partition_map detection failed.
kern/partition.c:108: Detecting pc_partition_map...
kern/disk.c:364: Reading `hd1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/partition.c:119: pc_partition_map detection succeeded.
kern/disk.c:364: Reading `hd1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd1,1'...
kern/disk.c:364: Reading `hd1,1'...
kern/disk.c:364: Reading `hd1,1'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd1,1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
kern/disk.c:364: Reading `hd1,1'...
kern/disk.c:312: Closing `hd1,1'.
kern/disk.c:220: Opening `hd1,1'...
kern/disk.c:364: Reading `hd1,1'...
kern/disk.c:364: Reading `hd1,1'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd1,1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd1'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd1,5'...
kern/disk.c:364: Reading `hd1,5'...
kern/disk.c:364: Reading `hd1,5'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd1,5'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd1,5'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
kern/disk.c:364: Reading `hd1,5'...
kern/disk.c:312: Closing `hd1,5'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x250ad4ad, len 0x380214
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
kern/disk.c:364: Rgrub-probe: info: the size of hd1 is 625142448
grub-probe: info: opening the device `/dev/sdb'
grub-probe: info: opening the device `/dev/sdb'
grub-probe: info: the size of hd2 is 976773168
grub-probe: info: opening the device `/dev/sdc'
grub-probe: info: the size of hd2 is 976773168
grub-probe: info: the size of hd2 is 976773168
grub-probe: info: opening the device `/dev/sdc1'
grub-probe: info: opening the device `/dev/sdc1'
grub-probe: info: the size of hd2 is 976773168
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: opening the device `/dev/sdc2'
grub-probe: info: changing current directory to /dev/mapper
grub-probe: info: opening lvmraid-lvm1
grub-probe: info: No partition map found for lvmraid-lvm1
eading `hd1'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x82, start 0x250ad4ae, len 0x380213
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd1,6'...
kern/disk.c:364: Reading `hd1,6'...
kern/disk.c:364: Reading `hd1,6'...
partmap/apple.c:124: partition 0: bad magic (found 0x5256; wanted 0x504d
kern/disk.c:364: Reading `hd1,6'...
partmap/pc.c:141: partition 0: flag 0x80, type 0xfd, start 0x3f, len 0x24ed0aa4
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x24ed0ae3, len 0x55cbde
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:364: Reading `hd1,6'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x83, start 0x24ed0ae4, len 0x1dc9c9
partmap/pc.c:141: partition 1: flag 0x0, type 0x5, start 0x250ad4ad, len 0x380214
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x24ed0ae3, len 0x0
kern/disk.c:364: Reading `hd1,6'...
partmap/pc.c:141: partition 0: flag 0x0, type 0x82, start 0x250ad4ae, len 0x380213
kern/disk.c:364: Reading `hd1,6'...
kern/disk.c:312: Closing `hd1,6'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x250ad4ad, len 0x0
kern/disk.c:312: Closing `hd1'.
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd2'...
kern/disk.c:364: Reading `hd2'...
kern/disk.c:312: Closing `hd2'.
kern/disk.c:220: Opening `hd2'...
kern/partition.c:108: Detecting gpt_partition_map...
kern/disk.c:364: Reading `hd2'...
kern/partition.c:114: gpt_partition_map detection failed.
kern/partition.c:108: Detecting apple_partition_map...
kern/disk.c:364: Reading `hd2'...
partmap/apple.c:124: partition 0: bad magic (found 0x0; wanted 0x504d
kern/partition.c:114: apple_partition_map detection failed.
kern/partition.c:108: Detecting pc_partition_map...
kern/disk.c:364: Reading `hd2'...
partmap/pc.c:141: partition 0: flag 0x80, type 0x83, start 0x1, len 0x9896
kern/partition.c:119: pc_partition_map detection succeeded.
kern/disk.c:364: Reading `hd2'...
partmap/pc.c:141: partition 0: flag 0x80, type 0x83, start 0x1, len 0x9896
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd2,1'...
kern/disk.c:364: Reading `hd2,1'...
kern/disk.c:364: Reading `hd2,1'...
partmap/apple.c:124: partition 0: bad magic (found 0x0; wanted 0x504d
kern/disk.c:364: Reading `hd2,1'...
partmap/pc.c:141: partition 0: flag 0x80, type 0x83, start 0x1, len 0x9896
kern/disk.c:364: Reading `hd2,1'...
kern/disk.c:312: Closing `hd2,1'.
partmap/pc.c:141: partition 1: flag 0x0, type 0x83, start 0x9897, len 0x3a37c799
disk/raid.c:359: Scanning for RAID devices
kern/disk.c:220: Opening `hd2,2'...
kern/disk.c:364: Reading `hd2,2'...
kern/disk.c:364: Reading `hd2,2'...
partmap/apple.c:124: partition 0: bad magic (found 0x0; wanted 0x504d
kern/disk.c:364: Reading `hd2,2'...
partmap/pc.c:141: partition 0: flag 0x80, type 0x83, start 0x1, len 0x9896
partmap/pc.c:141: partition 1: flag 0x0, type 0x83, start 0x9897, len 0x3a37c799
kern/disk.c:364: Reading `hd2,2'...
kern/disk.c:312: Closing `hd2,2'.
partmap/pc.c:141: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/pc.c:141: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
kern/disk.c:312: Closing `hd2'.
kern/disk.c:220: Opening `lvmraid-lvm1'...
pc
kern/disk.c:312: Closing `lvmraid-lvm1'.

--=-kuJqVdOdKXloN4A3ecD0--



