Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0HbH-0008Rk-5v
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 14:11:39 -0500
Received: from eggs.gnu.org ([140.186.70.92]:53382)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0HbE-0008RN-LV
	for grub-devel@gnu.org; Wed, 22 Feb 2012 14:11:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0HbD-0005TT-Hb
	for grub-devel@gnu.org; Wed, 22 Feb 2012 14:11:36 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:43275
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0HbD-0005TN-Dr
	for grub-devel@gnu.org; Wed, 22 Feb 2012 14:11:35 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id BE37F55A2; Wed, 22 Feb 2012 14:11:34 -0500 (EST)
Date: Wed, 22 Feb 2012 14:11:34 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: How to fix grub-install for IBM powerpc
Message-ID: <20120222191134.GT24235@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Wed, 22 Feb 2012 19:11:37 -0000

There is still a small bit of an issue with grub-install on IBM powerpc.

I run 'grub-install /dev/sda1' where /dev/sda1 is my prep boot partition.

Unfortunately grub-install runs this:

        # Get the Open Firmware device tree path translation.
        dev="`echo $grub_device | sed -e 's/\/dev\///' -e 's/[0-9]\+//'`"
        partno="`echo $grub_device | sed -e 's/.*[^0-9]\([0-9]\+\)$/\1/'`"
        ofpath="`$ofpathname $dev`" || {
            gettext_printf "Couldn't find IEEE1275 device tree path for %s.\nYou will have to set \`boot-device' variable manually.\n" "$dev" 1>&2
            exit 1
        }

Which fails, because grub_device is /dev/md0, which the code turns into
dev=md, partno=0, which is of course wrong.

If I change it to $install_device instead, then it correctly determines
the path to the install partition which is the one that should be getting
set in the nvram.

So if the user specifies an install location, then that is what this
should be looking at, not the device grub has determined itself.

So any idea what the best way to fix this is?

Of course another issue I have is that really I want to specify multiple
install targets since I am running software raid, and I want to install
grub to all the disks and add all the disks to the nvram's boot-device
list so that I can still boot if a device fails.  grub-install seems
very much designed with one boot device only in mind.

-- 
Len Sorensen

