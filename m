Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Liz1Q-00084p-Vb
	for mharc-grub-devel@gnu.org; Sun, 15 Mar 2009 18:41:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Liz1P-00083N-KS
	for grub-devel@gnu.org; Sun, 15 Mar 2009 18:41:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Liz1O-000823-NV
	for grub-devel@gnu.org; Sun, 15 Mar 2009 18:41:31 -0400
Received: from [199.232.76.173] (port=50541 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Liz1O-00081x-EQ
	for grub-devel@gnu.org; Sun, 15 Mar 2009 18:41:30 -0400
Received: from [74.93.104.97] (port=45691 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Liz1N-0002po-W4
	for grub-devel@gnu.org; Sun, 15 Mar 2009 18:41:30 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 74C12C8D940;
	Sun, 15 Mar 2009 15:41:16 -0700 (PDT)
Date: Sun, 15 Mar 2009 15:41:16 -0700 (PDT)
Message-Id: <20090315.154116.198032129.davem@davemloft.net>
To: grub-devel@gnu.org, rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090315154531.GD24554@thorin>
References: <20090314.151417.194555320.davem@davemloft.net>
	<20090315154531.GD24554@thorin>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: GRUB device names wrt. ieee1275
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
X-List-Received-Date: Sun, 15 Mar 2009 22:41:31 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Sun, 15 Mar 2009 16:45:31 +0100

> It's not an absolute must that device names are unique.  You can still
> identify partitions by their filesystem UUID or label, and in fact this
> is what our default scripts (grub-mkconfig) do anyway.

Things like UUID and labels are not an option for the 512-byte
boot block where I have to know the exact OBP path of the boot
device, and this is what the GRUB kernel fetches from the
'bootpath' environment variable to compose the root device
and path.

So the point is that we need this information anyways.

> Making GRUB specify partitions differently depending on the platform we're
> on seems troublesome, specially if we end up with such long an ugly names.

If there are commas in the openfirmware paths, which there are,
there are only two ways to resolve the conflict between how
GRUB uses comma characters (to delimit partition specifications)
and how the firmware uses them:

1) My suggestion, which is to use ":" on openfirmware platforms.
   To me this is the best because people using openfirmware
   platforms are familiar with this syntax.  We gain nothing by
   giving them something else to learn, on top of openfirmware
   path naming, just for the sake of GRUB.

2) Munge the openfirmware path back and forth, for example changing
   the openfirmware "," characters into something else.

   We'd need to do this back and forth, as device paths go in and
   out of GRUB's realm.  I don't really think that is maintainable.

> If we really need this, can't we just assign names dynamically like
> hd0, hd1, etc, and keep a memory structure that matches them with the
> actual OFW device?

I need the fully expanded path for things like the boot block
anyways.  Here is the devicemap file on my workstation:

(/pci@1e,600000/pci@0/pci@9/pci@0/scsi@1/disk@0)        /dev/sda
(/pci@1e,600000/pci@0/pci@9/pci@0/scsi@1/disk@1)        /dev/sdb

And that looks just fine to me.

We could enhance this (and I planned on implementing this) by
using the shorter devalias names which match the above paths.


