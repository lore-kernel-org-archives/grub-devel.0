Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ObFN7-0005Le-Ox
	for mharc-grub-devel@gnu.org; Tue, 20 Jul 2010 12:08:45 -0400
Received: from [140.186.70.92] (port=39495 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ObFN2-0005Ik-LM
	for grub-devel@gnu.org; Tue, 20 Jul 2010 12:08:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1ObFMx-0006mF-JO
	for grub-devel@gnu.org; Tue, 20 Jul 2010 12:08:36 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:42709)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1ObFMx-0006lu-8e
	for grub-devel@gnu.org; Tue, 20 Jul 2010 12:08:35 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1ObFMv-0002gp-0X; Tue, 20 Jul 2010 16:08:33 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1ObFMu-0001xV-00; Tue, 20 Jul 2010 17:08:32 +0100
Date: Tue, 20 Jul 2010 17:08:32 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100720160831.GQ21862@riva.ucam.org>
References: <1279641407-17848-1-git-send-email-jimmy.jazz@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1279641407-17848-1-git-send-email-jimmy.jazz@gmx.net>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: =?iso-8859-1?Q?Ga=EBtan?= Schmidt <jimmy.jazz@gmx.net>
Subject: Re: [PATCH] grub-1.98: support for partitionable array v1.2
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
X-List-Received-Date: Tue, 20 Jul 2010 16:08:43 -0000

On Tue, Jul 20, 2010 at 05:56:46PM +0200, Gaëtan Schmidt wrote:
> I modify grub2 to understand mdadm 1.2 partition array without the
> need to map either the metadevice or the partitions in the device.map
> file. Just the physical devices are required.  As the meta devices are
> added, they will be recognized automatically. Only raid 1 is supported
> for the moment but it can be extended to other layouts.

You've sent this *just* after I committed patches to trunk to understand
mdadm 1.x metadata.  Could you please look at trunk instead of 1.98?

> mdadm 1.1 is not fit to be bootable, its superblock overlaps the boot
> sector 0.

Only if you RAID entire disk devices; it works fine if you RAID
partitions.

> I don't use mdX and md/X syntaxes. md_dX is more relevant because of
> the mdadm default 1.x kernel device scheme /dev/md_dX.

We already discussed this and agreed to use md/*.  The current mdadm(8)
says:

  From kernel version, 2.6.28 the "non-partitioned array" can actually
  be partitioned.  So the "md_dNN" names are no longer needed, and
  partitions such as "/dev/mdNNpXX" are possible.

I prefer the explicit namespacing of md/*, and it makes it easier to
support named arrays in a clear way.

> grub-setup.c and grub-probe.c have been heavily altered to understand
> mdadm 1.2 partitionable array. That means, grub-setup.c does not
> support embedded core image in the MBR first sectors gap (<64k)
> anymore.
> 
> To avoid any confusion, grub-setup should be renamed grub-mdraid-setup
> or something like that.

No renames were necessary with the branch recently merged into trunk.
If you need further work to support partitionable arrays, then let's
discuss that; I don't think it's desirable to create a forked version of
grub-setup or grub-probe, though.

> For the try and fix version of the patches, please forget it. It is
> really messy. I am using git for the development and i was not able to
> convert the bzr repository to git, so i don't have a valid tree.
> Anyway, if you are interested in it, please let me know.

Just use bzr instead. :-)

Regards,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

