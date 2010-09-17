Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OwYV0-000314-6M
	for mharc-grub-devel@gnu.org; Fri, 17 Sep 2010 06:48:58 -0400
Received: from [140.186.70.92] (port=53075 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OwYUw-0002zm-RZ
	for grub-devel@gnu.org; Fri, 17 Sep 2010 06:48:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OwYUv-0004Ct-Do
	for grub-devel@gnu.org; Fri, 17 Sep 2010 06:48:54 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:58796)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OwYUv-0004CZ-57
	for grub-devel@gnu.org; Fri, 17 Sep 2010 06:48:53 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1OwYUs-0004Ct-3r; Fri, 17 Sep 2010 10:48:50 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1OwYUr-0007r2-00; Fri, 17 Sep 2010 11:48:49 +0100
Date: Fri, 17 Sep 2010 11:48:49 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: Modestas Vainius <modestas@vainius.eu>, 594221@bugs.debian.org
Message-ID: <20100917104849.GL12396@riva.ucam.org>
References: <201008241930.08941.modestas@vainius.eu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <201008241930.08941.modestas@vainius.eu>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org
Subject: Re: Bug#594221: Broken DMRAID support in grub-probe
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
X-List-Received-Date: Fri, 17 Sep 2010 10:48:56 -0000

On Tue, Aug 24, 2010 at 07:30:01PM +0300, Modestas Vainius wrote:
> current versions of grub-probe in squeeze and sid have problems with DMRAID
> partitions.  The problems are demonstrated below. As a result, grub
> lenny->squeeze upgrade failed leaving my system without a bootloader. While
> grub-common/lenny had no support for DMRAID at all, it would be a pity to
> release current grub-common with half working DMRAID support. Therefore, it
> would be great if the bug was fixed in squeeze. A proposed patch is attached
> to this mail. Please forward the bug and/or the patch upstream.

Thanks for this.  Since I'm an upstream developer ... :-)

> From: Modestas Vainius <modax@debian.org>
> Subject: fix DMRAID support in grub-probe
> Forwarded: no
> Last-Update: 2010-08-24
> 
> /dev/mapper/* are symlinks to /dev/dm-* and
> convert_system_partition_to_system_disk() checks against fully a canonicalized
> real path. Therefore, it should look for dm-* when identifying DMRAID devices.
> Likewise, return the same form (/dev/mapper/* or /dev/dm-$minor) which was
> asked for in the input. This is needed since strcmp() is typically used by the
> callers to check if returned device is the same as given.

I disagree with this approach.  In general, we should be treating
/dev/mapper/* as the canonical name, despite the symlink layout.  For
one, those device names convey much more information than the terse
/dev/dm-*; for another, it's consistent with other GNU packages, such as
GNU Parted:

  commit c1eb485b9fd8919e18f192d678bc52b0488e6ee0
  Author: Hans de Goede <hdegoede@redhat.com>
  Date:   Tue Apr 6 15:57:18 2010 +0200
  
      libparted: don't canonicalize /dev/mapper paths
  
      Besides fixing the issue displayed by libparted/tests/symlink.c,
      this has the added advantage that the output of parted p on one of these
      devices now says:
      "Disk /dev/mapper/BigVol2-lv_iscsi_disk2: 34.4GB"
  
      Which is a lot more user friendly then the output before this patch:
      "Disk /dev/dm-6: 34.4GB"
  
      * libparted/device.c (ped_device_get): Don't canonicalize names
      that start with "/dev/mapper/".
      * NEWS (Bug fixes): Mention it.
      Thanks to Ales Kozumplik for the analysis.
      Details in <http://bugzilla.redhat.com/577824>.

I've committed a patch upstream which implements this:

2010-09-17  Colin Watson  <cjwatson@ubuntu.com>

	Fix DM-RAID probing with recent versions of device-mapper udev
	rules.

	* grub-core/kern/emu/hostdisk.c (read_device_map): Don't
	canonicalise device paths under /dev/mapper/.
	(convert_system_partition_to_system_disk): Compare the
	uncanonicalised path to /dev/mapper/ rather than the canonicalised
	path, since device nodes under /dev/mapper/ are often symlinks.

> While at it, the patch also fixes a memory pool leak in dm_* related code.
> devmapper library complains loudly about memory pool leaks.
[...]
> -	  static struct dm_tree *tree = NULL;
> +	  struct dm_tree *tree = NULL;

It's a shame to have to repeatedly reconstruct the dm_tree, but I
suppose we have little choice if libdevmapper is going to complain
loudly at us.

I've committed a patch upstream, based on the general idea of your patch
but I rearranged things so that all the freeing happens on a single exit
path from the function:

2010-09-17  Colin Watson  <cjwatson@ubuntu.com>

	* grub-core/kern/emu/hostdisk.c
	(convert_system_partition_to_system_disk): Fix devmapper memory pool
	leak.
	Reported and based on patch by: Modestas Vainius.

I'll backport these two patches in my next upload.

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

