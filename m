Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C2R9I-0007kH-96
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2004 05:11:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C2R9F-0007i5-Ix
	for grub-devel@gnu.org; Wed, 01 Sep 2004 05:11:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C2R9B-0007fy-Gm
	for grub-devel@gnu.org; Wed, 01 Sep 2004 05:11:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C2R9A-0007fK-KR
	for grub-devel@gnu.org; Wed, 01 Sep 2004 05:11:16 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C2R49-0004xr-Ny
	for grub-devel@gnu.org; Wed, 01 Sep 2004 05:06:06 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 3A531878E
	for <grub-devel@gnu.org>; Wed,  1 Sep 2004 11:05:49 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 11002-08 for <grub-devel@gnu.org>;
	Wed,  1 Sep 2004 11:05:43 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id B326E8702
	for <grub-devel@gnu.org>; Wed,  1 Sep 2004 11:05:42 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 5CDC3C04B
	for <grub-devel@gnu.org>; Wed,  1 Sep 2004 11:05:42 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 01 Sep 2004 09:05:43 +0000
In-Reply-To: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Wed, 1 Sep 2004 00:11:24 -0500")
Message-ID: <87acwafjfc.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Open Firmware: search devalias children for disks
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
X-List-Received-Date: Wed, 01 Sep 2004 09:11:22 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> The current Open Firmware code only examines the devaliases when
> searching for disks present. (In general we probably want to search
> the whole device tree, but this behavior is ok for now.)

The best behavior would be:

1) Look up all devaliases.
2) Look up all nodes in the tree that do not have a valid devalias.

What do you think about that?

> However when SCSI disks are present, the devalias is to the SCSI
> controller node, and under that are the block- and byte-oriented
> devices sd and st. Example:
> 	/bandit/gc/53c94
> 		/sd@0,0
> 		/st@0,0
>
> This patch (for comment only right now) allows grub2 to consider the
> children of devaliases when looking for disks, which lets it find the
> sd node above.

That is nice.

> grub_ofdisk_open() was modified to avoid resolving aliases by hand;
> OF's open and finddevice do it for us. Also the error checking it was
> doing was a little off.

That is even better.  I am just not sure if that will work everywhere,
I will test that too.

> However, note that I had to comment out the ":0" being appended to the
> device path (e.g. "scsi/sd:0"). I'm still not sure why, but when the
> ":0" was present, open and close on the block device would succeed but
> seek failed. :( More investigation may be needed, as I *think* the
> stage1 loader loaded grubof using ":0" in the device name (as seen in
> /chosen/bootpath). But with this patch on top of all the other patches
> I've sent so far, I get the following output:

How was it added?  By tab completion?

I wonder what the ":0" means?  A partition?  The last used partition
or so.  I think I can look this up.

> grub> ls
> (scsi/sd) (scsi/sd,0) (scsi/sd,1) (scsi/sd,2) (scsi/sd,3) (scsi/sd,4)
> (scsi/sd,5)
> grub> ls (scsi/sd,5)/
> lost+found/ dev/ etc/ tmp/ var/ proc/ bin/ boot/ home/ lib/ mnt/ opt/
> root/ sbin/ usr/ halt
>
> That's pretty good. :)

Absolutely!  Have you tested the linux loader, BTW?

--
Marco



