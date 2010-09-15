Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ovx81-0004jL-Ut
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2010 14:54:45 -0400
Received: from [140.186.70.92] (port=33874 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ovx7y-0004gu-AZ
	for grub-devel@gnu.org; Wed, 15 Sep 2010 14:54:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <joey+lists@kidfixit.com>) id 1Ovx7s-000853-Su
	for grub-devel@gnu.org; Wed, 15 Sep 2010 14:54:41 -0400
Received: from fed1rmmtao103.cox.net ([68.230.241.43]:41508)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <joey+lists@kidfixit.com>) id 1Ovx7s-00084m-HM
	for grub-devel@gnu.org; Wed, 15 Sep 2010 14:54:36 -0400
Received: from fed1rmimpo03.cox.net ([70.169.32.75]) by fed1rmmtao103.cox.net
	(InterMail vM.8.00.01.00 201-2244-105-20090324) with ESMTP id
	<20100915185435.IVCS23084.fed1rmmtao103.cox.net@fed1rmimpo03.cox.net>
	for <grub-devel@gnu.org>; Wed, 15 Sep 2010 14:54:35 -0400
Received: from mail.phx1.kidfixit.com ([68.110.127.170])
	by fed1rmimpo03.cox.net with bizsmtp
	id 76ua1f00T3gixDg046uaNw; Wed, 15 Sep 2010 14:54:34 -0400
X-VR-Score: -100.00
X-Authority-Analysis: v=1.1 cv=e4n1ZjYY/MidH6WTRS5qGD+cSaIt2UqZNViAts1RHs8=
	c=1 sm=1 a=kj9zAlcOel0A:10 a=wuBMPUXIKj/V06tqseGGQw==:17
	a=X3spWT5-BEC4ebfzj5oA:9 a=ACaTME1gejrXplG_ouDs5axaCFkA:4
	a=CjuIK1q_8ugA:10 a=wuBMPUXIKj/V06tqseGGQw==:117
X-CM-Score: 0.00
Authentication-Results: cox.net; none
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 8550D8094D60
	for <grub-devel@gnu.org>; Wed, 15 Sep 2010 18:55:04 +0000 (UTC)
References: <20100910173329.GX21862@riva.ucam.org>
Message-ID: <cone.1284576904.92667.30634.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Wed, 15 Sep 2010 11:55:04 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: grub-setup inflexibility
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
X-List-Received-Date: Wed, 15 Sep 2010 18:54:43 -0000

Colin Watson writes:

> On Xen (I'm told), it's possible to assign disk images in the host to
> things that are named rather like partitions in the guest (e.g.
> /dev/sda1), but that don't have an associated disk (e.g. /dev/sda);
> indeed, the latter device is nonexistent.  This confuses
> grub_util_biosdisk_get_grub_dev.
> 
> There's really no other situation in which I think it's terribly
> plausible that you might have /dev/sda1 but not /dev/sda, so it seems to
> me that in this case we can reasonably treat the apparent "partition" as
> a disk in its own right.
> 

Can we make some of these 'decisions' switchable on the command line?
I perform a lot of block device redirections (Xen, iSCSI, 
nbd, etc) or work from live cd's (where / is merely rootfs+unionfs with 
no disk, but /boot is a mounted disk), and grub-setup raises fatal 
objections that I would like to override when _I_ know what devnodes 
the bootblocks and the filesystems belong on.

Some of this probe logic is starting to delve into sysadmin logic, which can 
be terribly obtuse and site-specific. I really don't think the install code 
should be _solely_ implemented in compiled languages - it should be 
possible to install grub2 boot blocks in alternative/scriptable ways like 
it was with grub1 (dd if=/boot/grub/stage1 of=/dev/foo bs=446 count=1 conv=notrunc).
That also lets you install pre-assembled grub cores from 
non-grub2-supported platforms, which is useful for no-physical-access OS 
conversion.

This is somewhat like the "where is stage1" complaints the list has been 
getting, but I'd like to see this minor inflexibility resolved in the 
awesome grub2 framework vs. just asking to keep bugfixing ancient grub1.

thanks for reading
-joey



