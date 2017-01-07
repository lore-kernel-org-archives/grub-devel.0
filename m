Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cPwl4-0001aE-B7
	for mharc-grub-devel@gnu.org; Sat, 07 Jan 2017 14:34:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59504)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wbx@openadk.org>) id 1cPwl2-0001Yx-2b
	for grub-devel@gnu.org; Sat, 07 Jan 2017 14:34:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wbx@openadk.org>) id 1cPwky-0004pl-Vk
	for grub-devel@gnu.org; Sat, 07 Jan 2017 14:34:28 -0500
Received: from helium.openadk.org ([89.238.66.15]:33258)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <wbx@openadk.org>) id 1cPwky-0004p5-P2
	for grub-devel@gnu.org; Sat, 07 Jan 2017 14:34:24 -0500
Received: by helium.openadk.org (Postfix, from userid 1000)
	id A6D9610157; Sat,  7 Jan 2017 20:34:19 +0100 (CET)
Date: Sat, 7 Jan 2017 20:34:19 +0100
From: Waldemar Brodkorb <wbx@openadk.org>
To: grub-devel@gnu.org
Subject: sgi O2 supported?
Message-ID: <20170107193419.GT1913@waldemar-brodkorb.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Operating-System: Linux 3.16.0-4-amd64 x86_64
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 89.238.66.15
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 07 Jan 2017 19:34:29 -0000

Hi,

can I use grub to bootup Linux/mips64 from SCSI disk on a
SGI O2 machine?

I cross-compiled grub (git hash
07662af7aed55bcec448bc2a6610de1f0cb62100). 
The toolchain is fine, I can bootup a Linux system via TFTP.

I create a grub.img with following modules included:
boot linux ext2 part_dvh normal

I copy grub.img with dvhtool to the volume header and
try to bootup:

> setenv OSLoader grub
> boot
341112
Cannot load scsi(0)disk(1)rdisk(0)partition(8)/grub.
Range check failure: text start 0x881ffde0, size 0x53478.
Text section would overwrite an already loaded program.Unable to
execute scsi(0)disk(1)rdisk(0)partition(8)/grub:  not enough space
Unable to load scsi(0)disk(1)rdisk(0)partition(8)/grub: not enough
space

Seems like the load address is bad?

Is it possible to use grub for this task?

best regards
 Waldemar

