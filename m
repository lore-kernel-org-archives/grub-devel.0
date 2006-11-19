Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Glaq4-00083Q-KS
	for mharc-grub-devel@gnu.org; Sat, 18 Nov 2006 19:47:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Glaq3-000838-BE
	for grub-devel@gnu.org; Sat, 18 Nov 2006 19:47:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Glaq1-00080J-8N
	for grub-devel@gnu.org; Sat, 18 Nov 2006 19:47:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Glaq1-000803-1b
	for grub-devel@gnu.org; Sat, 18 Nov 2006 19:47:13 -0500
Received: from [81.3.86.41] (helo=earth.simplelists.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Glaq0-0004Er-VA
	for grub-devel@gnu.org; Sat, 18 Nov 2006 19:47:13 -0500
Received: from andybev.localdomain (client-82-26-120-120.cosh.adsl.virgin.net
	[82.26.120.120]) (authenticated bits=0)
	by earth.simplelists.com (8.13.6/8.13.4) with ESMTP id kAJ0V20h005513
	for <grub-devel@gnu.org>; Sun, 19 Nov 2006 00:31:02 GMT
From: Andrew Beverley <andy@andybev.com>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Sun, 19 Nov 2006 00:29:27 +0000
Message-Id: <1163896167.4041.21.camel@andybev.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.0 
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: ClamAV 0.88.6/2203/Sat Nov 18 04:54:38 2006 on
	earth.simplelists.com
X-Virus-Status: Clean
Subject: Possible bug installing grub2 with HP smart array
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
X-List-Received-Date: Sun, 19 Nov 2006 00:47:15 -0000

Grub version 1.95
Linux From Scratch 6.2

I'm unable to get grub2 installed in the MBR on my HP Proliant DL360
server. The server uses the HP Compaq SmartArray and I'm wondering
whether this is the problem - it seems to cause problems with legacy
grub as well.

For info, the SmartArray uses device names of the
form /dev/cciss/c0d0, /dev/cciss/c0d0p1, /dev/cciss/c0d0p2 etc

I have successfully compiled and installed the grub source code, and
have tried the following to install to the MBR (with associated error
messages). The first partition of the disk (c0d0p1) is mounted as /boot.

COMMAND: grub-install '(hd0)'
OR: grub-install '(hd0,0)'

ERROR:
cannot find a GRUB drive for /dev/cciss/c0d0p1.
Auto-detection of a filesystem module failed.
Please specify the module with the option '--modules' explicitly


COMMAND: grub-install --modules=ext2.mod '(hd0)'

ERROR:
cannot find a GRUB drive for /dev/cciss/c0d0p1.
grub-setup: error: Cannot guess the root device. Specify the option
``--root-device''.


COMMAND: grub-setup --directory=/boot/grub
--device-map=/boot/grub/device.map --root-device=/dev/cciss/c0d0 '(hd0)'

ERROR:
grub-setup: error: Invalid root device `/dev/cciss/c0d0'


COMMAND: grub-setup --directory=/boot/grub
--device-map=/boot/grub/device.map --root-device=/dev/cciss/c0d0p1
'(hd0,0)'

ERROR:
grub-setup: error: Invalid root device `/dev/cciss/c0d0p1'


Contents of /boot/grub/devices.map:

(fd0)	/dev/fd0
(hd0)	/dev/cciss/c0d0

Please let me know if there are any other tests you want me to do, or
indeed if I'm doing something stupid.

Thanks,

Andy Beverley




