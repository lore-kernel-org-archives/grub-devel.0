Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BXfes-0005Dv-KM
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2004 08:24:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BXfeq-00058c-AL
	for grub-devel@gnu.org; Tue, 08 Jun 2004 08:24:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BXfeo-00055k-JN
	for grub-devel@gnu.org; Tue, 08 Jun 2004 08:24:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BXfeo-00055b-H2
	for grub-devel@gnu.org; Tue, 08 Jun 2004 08:24:46 -0400
Received: from [213.165.64.20] (helo=mail.gmx.net)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1BXfe9-0003zE-Gq
	for grub-devel@gnu.org; Tue, 08 Jun 2004 08:24:05 -0400
Received: (qmail 15972 invoked by uid 65534); 8 Jun 2004 12:23:53 -0000
Received: from mnch-d9ba57e4.pool.mediaWays.net (EHLO
	mnch-d9ba57e4.pool.mediaWays.net) (217.186.87.228)
	by mail.gmx.net (mp016) with SMTP; 08 Jun 2004 14:23:53 +0200
X-Authenticated: #2152017
From: chymian <chymian@gmx.net>
To: grub-devel@gnu.org
Content-Type: text/plain
Message-Id: <1086697318.21396.41.camel@spice>
Mime-Version: 1.0
X-Mailer: Ximian Evolution 1.4.5 
Date: Tue, 08 Jun 2004 14:21:58 +0200
Content-Transfer-Encoding: 7bit
Subject: grub/grub2 with devfs and ataraid
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Tue, 08 Jun 2004 12:24:48 -0000

hi folks,
sorry for using your devl.list for that, but don't have an idea how to get 
the answers i'm looking for.

i'm setting up a ataraid on my machine (debian/sid,i386) today and
figured out that grub, which i was using for a while now (and i really
love it) don't work in conjunction with devfs which i'm using for
setting up the ataraid feature.
i figured out that there is a grub2 (feature-list reads really good
fooks) but it didn't worked as well.

what i have done on 2.4.26 kernel with devfs compiled in & mounted to
let my machine boot form hda, (first step to get the atalib-kernel to
run)

 grub-install /dev/hda
and it tells me, that /dev/ide/host0/bus0/target0/lun0/disc has no
corresponding BIOS disk entry.

updated to grub2 (debian) grub2_0.6+20040502-1_i386.deb
 grub-setup  /dev/hda
 grub-setup  /dev/ide/host0/bus0/target0/lun0/disc
in both cases i get the message: Invalid device: ...

got cvs version, which unfortunately doesn't compile:
error msg. below.

is there a chance to still use grub/2 with devfs and ataraid?

TIA & cheers
guenter



fs/ext2.c:130: warning: unnamed struct/union that defines no instances
fs/ext2.c: In function `grub_ext2_get_file_block':
fs/ext2.c:184: structure has no member named `blocks'
fs/ext2.c:191: structure has no member named `blocks'
fs/ext2.c:208: structure has no member named `blocks'
fs/ext2.c:179: warning: `blknr' might be used uninitialized in this
function
fs/ext2.c: In function `grub_ext2_find_file':
fs/ext2.c:477: structure has no member named `symlink'
fs/ext2.c: In function `grub_ext2_dir':
fs/ext2.c:637: parse error before `int'
fs/ext2.c:648: `ino' undeclared (first use in this function)
fs/ext2.c:648: (Each undeclared identifier is reported only once
fs/ext2.c:648: for each function it appears in.)
fs/ext2.c:663: `fpos' undeclared (first use in this function)




