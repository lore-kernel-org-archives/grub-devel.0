Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F6AuW-0000h2-0Q
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2006 13:16:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F6AsU-00075c-1N
	for grub-devel@gnu.org; Mon, 06 Feb 2006 13:14:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F6Arn-0006HI-Aq
	for grub-devel@gnu.org; Mon, 06 Feb 2006 13:13:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F6Aog-0003um-Md
	for grub-devel@gnu.org; Mon, 06 Feb 2006 13:10:22 -0500
Received: from [194.109.24.24] (helo=smtp-vbr4.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F6AoH-0005ji-5G
	for grub-devel@gnu.org; Mon, 06 Feb 2006 13:09:57 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr4.xs4all.nl (8.13.3/8.13.3) with ESMTP id k16I6r4q054129
	for <grub-devel@gnu.org>; Mon, 6 Feb 2006 19:06:53 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <52434.208.253.125.2.1139244874.squirrel@www.raiford.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Mon, 06 Feb 2006 19:06:54 +0100
In-Reply-To: <52434.208.253.125.2.1139244874.squirrel@www.raiford.org>
	(jon@raiford.org's message of "Mon,
	6 Feb 2006 11:54:34 -0500 (EST)")
Message-ID: <87bqxkxsxt.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Requirements for Grub2 PPC install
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
X-List-Received-Date: Mon, 06 Feb 2006 18:16:23 -0000

jon@raiford.org writes:

>>> When I tried to boot against it, I saw the initial Grub welcome
> message, but it immediately gave an error message.  I don't have the
> error message to show as I've rebuilt the machine with extra partitions
> this
>>> time.  I can now try dedicating one for /boot and possibly one for grub
> itself (running the grub-install seemed to insist on one).
>>
>>Right, the reason for that is that the firmware can't load from ext2 (or
> whatever you use). So you need a HFS+ partition as /boot (assuming you
> use an apple).
>
> I'm still a little confused by this.  In Gentoo at least, yaboot does not
> require a /boot partition, but it does require the apple bootstrap
> partition.  This is created by using the 'b' command in mac-fdisk, which
> creates an 800k HFS partition.  Once created, mkofboot is run to format
> the bootstrap partition and copy the yaboot files to it.  This is the
> location where I put the grubof.modules and grub.cfg files.

Right, so you can use that bootstrap partition for GRUB as well.

> For grub to work, does this partition need to be larger and then mounted
> as /boot in Linux?

As long as everything fits on the partition...

> Or do I need a separate /boot partition, but it must be an HFS partition?

You just need a partition that your firmware can read from.  So most
likely that would be HFS.

> Can I see your /etc/fstab and partition map?  It might be easier for me to
> just duplicate what you have.  Once I get it working, I can figure out
> exactly what the requirements are.  For what its worth, I'm setting this
> up on a MacMini with 256MB.  Not sure if that should make a difference.

I have a apple bootstrap partition.  I don't have the machine here.
>
>>> Alternatively, is there a description of the layout of the grub2 code
> so I can follow the process myself to figure it out?  I'm a developer,
> but I'm having some difficulty figuring out the organization as I poke
> around. Would the documentation for grub legacy help?  Is there some
> general information floating around that I haven't found yet?
>>
>>I will write something for the wiki this evening or tomorrow, if nothing
> is there about the organisation of the code. Otherwise I'll point you to
> the
>>right documents.
>
> Have you looked into this yet?  I was hoping to dig through the code
> before sending this email :)  I feel like I'm doing something
> fundamentally wrong and it might be easier just following the logic..

Not yet, sorry...

--
Marco



