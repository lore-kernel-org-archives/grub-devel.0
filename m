Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJ4WZ-0004ms-Vk
	for mharc-grub-devel@gnu.org; Tue, 23 Jun 2009 07:50:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJ4WQ-0004gP-Gu
	for grub-devel@gnu.org; Tue, 23 Jun 2009 07:50:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJ4WG-0004aM-9W
	for grub-devel@gnu.org; Tue, 23 Jun 2009 07:50:37 -0400
Received: from [199.232.76.173] (port=34330 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJ4WE-0004Zr-GS
	for grub-devel@gnu.org; Tue, 23 Jun 2009 07:50:31 -0400
Received: from aybabtu.com ([69.60.117.155]:44048)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MJ4WD-000135-Vg
	for grub-devel@gnu.org; Tue, 23 Jun 2009 07:50:30 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MJ3T9-0005lo-Gv
	for grub-devel@gnu.org; Tue, 23 Jun 2009 12:43:15 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MJ4WB-0006Mb-7d
	for grub-devel@gnu.org; Tue, 23 Jun 2009 13:50:27 +0200
Date: Tue, 23 Jun 2009 13:50:27 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090623115027.GC24028@thorin>
References: <20090622234859.GA16795@thorin> <1245721895.809.18.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1245721895.809.18.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] search -d|--disk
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
X-List-Received-Date: Tue, 23 Jun 2009 11:50:48 -0000

On Mon, Jun 22, 2009 at 09:51:35PM -0400, Pavel Roskin wrote:
> On Tue, 2009-06-23 at 01:48 +0200, Robert Millan wrote:
> 
> > This patch adds an option to the search command to restrict the search of
> > a file to a given disk.  It will then probe for the file in each of its
> > partitions, but not in other disks.
> 
> First of all, it would be great is all proposals to add more code come
> with a possible use case.

QEMU has a feature in which you can specify the boot drive from command
line (-boot parameter).  After i386-qemu port is merged, I plan to add
some code to read this from CMOS and export it to some variable.

When on GRUB, it is up to the user to decide what "boot this drive" means.
An interesting option is to search for a specific file in the disk we're told,
and then act upon it (e.g. configfile /grub.cfg, multiboot /grub.elf,
linux /vmlinuz, whatever).

> We are approaching the point when grub with
> all modules would become too big to some boot partitions.

Yes.  Note that search.mod is not included in i386-pc's core.img, though.

> "VAR" should be "DISK".
> 
> "in this disk" should be "on this disk" (disclaimer: English is not my
> native language).
> 
> "and its partitions" seems excessive to me.  If the disk has partitions,
> of course that where we would look.

Ok.

> The implementation is not working:
> 
> sh:grub> search -d foo -l /
>  hd0,3
> 
> I hope that it would be possible to specify a partition for the disk, so
> that we easily can look e.g. for a partition with label "/" on a disk
> with a partition containing "/boot/grub/grub.cfg".

I implemented it only for files.  It's trivial to do it for labels/uuids
too, but it's annoying because doing so results in code duplication.

In general, there's a lot of code duplication in search.mod.  I recently
tried to diminish that by merging search_label() with search_fs_uuid() but
it's still far from ideal.

Any suggestions on what to do about this?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


