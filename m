Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CP0mj-0000oe-VC
	for mharc-grub-devel@gnu.org; Tue, 02 Nov 2004 10:41:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CP0mh-0000nn-Of
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:41:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CP0mf-0000nD-AX
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:41:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CP0mf-0000nA-86
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:41:21 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CP0dJ-00007o-Cl
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:31:41 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 436688960
	for <grub-devel@gnu.org>; Tue,  2 Nov 2004 16:23:22 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 14781-04 for <grub-devel@gnu.org>;
	Tue,  2 Nov 2004 16:23:20 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 27EE784E3
	for <grub-devel@gnu.org>; Tue,  2 Nov 2004 16:23:20 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id D21CCC045
	for <grub-devel@gnu.org>; Tue,  2 Nov 2004 16:23:19 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <238F4F30-2C82-11D9-8335-000A95A0560C@penguinppc.org>
	<87u0s8eh6f.fsf@marco.marco-g.com>
	<0FDCEB40-2CE0-11D9-8335-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 02 Nov 2004 16:23:22 +0000
In-Reply-To: <0FDCEB40-2CE0-11D9-8335-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 2 Nov 2004 09:01:23 -0600")
Message-ID: <87vfcoi5j9.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: partition map reorganization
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
X-List-Received-Date: Tue, 02 Nov 2004 15:41:24 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

>> Please make sure that for every partition type the endian is converted
>> to the host endian.
>
> I'm actually not writing any partition map code, just rearranging the
> code that's already present.

IMHO it is part of the job.  I think most code was written to be
portable, but I think it has not been tested.  If it all works, just
ignore what I said here.

>>> In order to support both partition types (and potentially more, should
>>> the need arise) in the same binary, I'm introducing a "partition_ops"
>>> structure to struct grub_disk, which contains a couple function
>>> pointers that are set as appropriate at grub_disk_open time. There is
>>> one ops structure per partition map type (i.e. DOS and Apple right
>>> now).
>>
>> Does this mean it will be possible to create modules for partitions?
>> For example applepartmap.mod or so.  This is really important to me.
>
> Why is that important?
>
> Also, please describe how a partition map or filesystem module can be
> loaded at runtime when that partition map or filesystem would be
> needed to load anything from the disk in the first place?

First of all it is about modularity.  On the PC the user can configure
the core module to support ext2fs, for example.  In that case normal
mode can be loaded from disk.  After that it can also load other
filesystems, for example to load the kernel from a jfs partition or
so.

What I want in the future is that it is not only possible to have a
disk driver and filesystem in a module, but partition map support as
well.

On the PC port nothing will change, you just have to add support for
PC style partitions to the core module.  There is not a chicken-egg
problem here (from what you are saying, it sounds like you expect
one), the main issue is modularity.

> I was not initially planning to support a register/unregister model
> for partition map support. But that should be easy enough as a
> follow-on patch.

Please implement it because it is really important in the future.  It
is also how everything else in GRUB 2 works.  So basically you need to
be able to load and register partition map modules, just like you can
load a disk driver (as they are in disk/) and filesystem modules (like
in filesystem/).

Until we have module support on the PPC, all partition modules should
be activated by default for grubof.  It is important that the
partition type can be detected somehow, perhaps some partition schemes
can live side by side, etc.  At the moment only PC and apple
partitions are supported.  In the future I plan to add amiga style
partitions.

Thanks,
Marco




