Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5YdV-0000Ok-JF
	for mharc-grub-devel@gnu.org; Fri, 01 Apr 2011 03:19:13 -0400
Received: from [140.186.70.92] (port=59654 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5QB9-0005J3-VS
	for grub-devel@gnu.org; Thu, 31 Mar 2011 18:17:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bugzilla@colorremedies.com>) id 1Q5QB1-00016s-JQ
	for grub-devel@gnu.org; Thu, 31 Mar 2011 18:17:22 -0400
Received: from qmta07.emeryville.ca.mail.comcast.net ([76.96.30.64]:50513)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bugzilla@colorremedies.com>) id 1Q5QB1-00015u-Ad
	for grub-devel@gnu.org; Thu, 31 Mar 2011 18:17:15 -0400
Received: from omta24.emeryville.ca.mail.comcast.net ([76.96.30.92])
	by qmta07.emeryville.ca.mail.comcast.net with comcast
	id Rufg1g0081zF43QA7yHECC; Thu, 31 Mar 2011 22:17:14 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.119.66])
	by omta24.emeryville.ca.mail.comcast.net with comcast
	id RyHB1g00U1S2VG88kyHD6Q; Thu, 31 Mar 2011 22:17:13 +0000
Mime-Version: 1.0 (Apple Message framework v1082.1)
Content-Type: text/plain; charset=us-ascii
From: Chris Murphy <bugzilla@colorremedies.com>
In-Reply-To: <AANLkTimfkcjhihKHyzqOFUUCckgUB91m3vgHUdyLjohq@mail.gmail.com>
Date: Thu, 31 Mar 2011 16:17:11 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <A1D1BBB1-C70E-4CC9-A09D-45FF4A6C3FE7@colorremedies.com>
References: <797D65C0-7105-4988-B773-6EFB49E57B26@colorremedies.com>
	<AANLkTimfkcjhihKHyzqOFUUCckgUB91m3vgHUdyLjohq@mail.gmail.com>
To: KESHAV P.R. <skodabenz@gmail.com>
X-Mailer: Apple Mail (2.1082.1)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.64
X-Mailman-Approved-At: Fri, 01 Apr 2011 03:19:11 -0400
Cc: grub-devel <grub-devel@gnu.org>, help-grub@gnu.org
Subject: Re: Testing On Macbook on enbug.org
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
X-List-Received-Date: Thu, 31 Mar 2011 22:17:25 -0000


On Mar 31, 2011, at 3:46 AM, KESHAV P.R. wrote:
>=20
> I do not know who started the page and wrote most of it, but i merged
> http://grub.fsij.org/TestingOnEFI with
> http://grub.fsij.org/TestingOnMacbook (since the latter had more info,
> but the page itself is appplicable to both Apple and non-Apple
> systems). Most of the troubleshooting part was written by
> http://ubuntuforums.org/member.php?u=3D1121774 (nickname metatech). He
> is active in http://ubuntuforums.org/forumdisplay.php?f=3D328 =
sub-forum.

Something is lost because the Macbook Pro 4,1 is an explicitly mentioned =
test configuration and yet I can't get it to EFI boot with any of the =
information on the page.

Whether I use loadbios, fakebios, or delete that line entirely leaving =
only a linux and initrd line, I first get:

error: no suitable mode found
Booting however

This is not logged in dmesg or messages. I do not get this message if I =
use GRUB Legacy EFI. So it seems like a GRUB message.=20

In all GRUB2 instances, with or without loadbios or fakebios, I get this =
in dmesg:

[    0.158510] [Firmware Bug]: ACPI: BIOS _OSI(Linux) query ignored

and in all cases: GRUB Legacy EFI, GRUB2 EFI with and without loadbios =
and/or fakebios I get:

[    5.690193] fb: conflicting fb hw usage nouveaufb vs EFI VGA - =
removing generic driver
[    5.757942] usb 3-1.1: new full speed USB device using uhci_hcd and =
address 3
[    6.028093] Console: switching to colour dummy device 80x25
[    6.047930] [drm] nouveau 0000:01:00.0: Attempting to load BIOS image =
from PRAMIN
[    6.047944] [drm] nouveau 0000:01:00.0: ... BIOS signature not found
[    6.047948] [drm] nouveau 0000:01:00.0: Attempting to load BIOS image =
from PROM
[    6.047958] [drm] nouveau 0000:01:00.0: ... BIOS signature not found
[    6.047962] [drm] nouveau 0000:01:00.0: Attempting to load BIOS image =
from PCIROM
[    6.048060] nouveau 0000:01:00.0: Invalid ROM contents
[    6.048104] [drm] nouveau 0000:01:00.0: ... BIOS signature not found
[    6.048107] [drm] nouveau 0000:01:00.0: Attempting to load BIOS image =
from ACPI
[    6.048111] [drm] nouveau 0000:01:00.0: ... BIOS signature not found
[    6.048115] [drm] nouveau 0000:01:00.0: No valid BIOS image found

At which point the display console text has frozen and I can't see what =
I'm doing (text or graphics) even though the booting continues. So =
either the dd instructions to extract vbios.bin aren't valid for this =
machine. Or loadbios in GRUB2 isn't working. I don't see either fakebios =
or loadbios documented anywhere so I'm not sure I'm using them =
correctly.


>=20
> You can try these instructions
> http://www.rodsbooks.com/ubuntu-efi/index.html written by the author
> of GPT fdisk (aka gdisk).

Yeah I'm able to boot fine, it's just 1/2 way through the screen update =
ends, and I'm flying blind. Nouveau is just not getting the right BIOS =
info to activate nvidea graphics on this hardware.


Chris Murphy



