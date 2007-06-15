Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HzCFK-0004QR-Ks
	for mharc-grub-devel@gnu.org; Fri, 15 Jun 2007 09:53:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HzCFG-0004OB-Ip
	for grub-devel@gnu.org; Fri, 15 Jun 2007 09:53:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HzCFF-0004NK-8W
	for grub-devel@gnu.org; Fri, 15 Jun 2007 09:53:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HzCFF-0004N8-4K
	for grub-devel@gnu.org; Fri, 15 Jun 2007 09:53:45 -0400
Received: from relay.udl.es ([193.144.10.29] helo=relay3.udl.es)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <adrian15@raulete.net>) id 1HzCFE-0001PO-6I
	for grub-devel@gnu.org; Fri, 15 Jun 2007 09:53:44 -0400
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay3.udl.es (8.13.7/8.13.7) with ESMTP id l5FDrI2n031340
	for <grub-devel@gnu.org>; Fri, 15 Jun 2007 15:53:29 +0200
Received: from [172.16.51.43] (PL-CAP043.udl.net [172.16.51.43])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id l5FDleq17378
	for <grub-devel@gnu.org>; Fri, 15 Jun 2007 15:47:40 +0200 (MET DST)
Message-ID: <46728A21.9050408@raulete.net>
Date: Fri, 15 Jun 2007 14:46:25 +0200
From: adrian15 <adrian15@raulete.net>
User-Agent: Thunderbird 1.5.0.8 (X11/20061107)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(relay3.udl.es [10.69.4.19]);
	Fri, 15 Jun 2007 15:53:29 +0200 (CEST)
X-Virus-Scanned: ClamAV 0.88.7/3426/Fri Jun 15 14:02:54 2007 on relay3.udl.es
X-Virus-Status: Clean
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Grub2 mainstream test floppies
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
X-List-Received-Date: Fri, 15 Jun 2007 13:53:47 -0000

	Now I am quite busy with pause and map commands but I do not want to
forget the grub2-disk creation (Something similar to Super Grub Disk).
	grub2-disk will have some menues that explain how grub2 syntax does
work and will have some useful options such as searching an already
installed grub2.cfg and loading it, search and load vmlinuz* and
initrd*, activate partitions and so on.
	(You can check Super Grub Disk http://geocities.com/supergrubdisk/ if
you want to.)

	The first draft for grub2-disk is one more folder in grub2 source code
which it is called disk. This folder has an script for generating the
grub2-disk and some subfolders that contain specific grub2.cfg files (or
maybe only one grub2.cfg file).

	I think we could convert the grub2-disk into a mainstream test floppy.
I myself found a lot of bugs on grub legacy because no one had tested
all the possible options on a cdrom. I think grub2 developers could
write down some grub2.cfg files into the disk folder.

	This options will be used for testing new features that should be
tested by many people.
	The idea is:
		- Prompt if the text has been tested ok already or not.
		- Prompt a text explanation
		- Prompt what the possible results may be
		- Prompt what information may be needed if the test fails and where
(mail) has to be sent.
		- Run the test.



	So... The grub2-disk will have a development menu which will have the
tests.


	The idea is each week run the grub2-disk-creation script and upload the
correspondent generated floppy image to the grub ftp server so that
anyone that it is interested can test it without the need of knowing:
how to get data from the cvs, how to compile it, how to generate a
floppy and how to put the commands on a .cfg file.

	Any comments about this?

	adrian15



