Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UE6NV-0003rc-H4
	for mharc-grub-devel@gnu.org; Fri, 08 Mar 2013 18:07:05 -0500
Received: from eggs.gnu.org ([208.118.235.92]:57163)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scameron@beardog.cce.hp.com>) id 1UE6NM-0003rP-VN
	for grub-devel@gnu.org; Fri, 08 Mar 2013 18:07:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scameron@beardog.cce.hp.com>) id 1UE6NF-0000AK-So
	for grub-devel@gnu.org; Fri, 08 Mar 2013 18:06:56 -0500
Received: from g5t0009.atlanta.hp.com ([15.192.0.46]:47867)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scameron@beardog.cce.hp.com>) id 1UE6NF-0000AG-Nu
	for grub-devel@gnu.org; Fri, 08 Mar 2013 18:06:49 -0500
Received: from g5t0029.atlanta.hp.com (g5t0029.atlanta.hp.com [16.228.8.141])
	by g5t0009.atlanta.hp.com (Postfix) with ESMTP id AE6AC30262;
	Fri,  8 Mar 2013 23:06:48 +0000 (UTC)
Received: from beardog.cce.hp.com (beardog.cce.hp.com [16.84.84.24])
	by g5t0029.atlanta.hp.com (Postfix) with ESMTP id 8DC2C202F4;
	Fri,  8 Mar 2013 23:06:48 +0000 (UTC)
Received: from beardog.cce.hp.com (beardog.cce.hp.com [127.0.0.1])
	by beardog.cce.hp.com (8.13.8/8.13.8) with ESMTP id r28N5X10001235;
	Fri, 8 Mar 2013 17:05:33 -0600
Received: (from scameron@localhost)
	by beardog.cce.hp.com (8.13.8/8.13.8/Submit) id r28N5Xwj001234;
	Fri, 8 Mar 2013 17:05:33 -0600
Date: Fri, 8 Mar 2013 17:05:33 -0600
From: scameron@beardog.cce.hp.com
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: Best practice for new linux block driver device naming?
Message-ID: <20130308230533.GM28545@beardog.cce.hp.com>
References: <20130308200718.GK28545@beardog.cce.hp.com>
	<20130308215632.GA11989@csclub.uwaterloo.ca>
	<20130308223428.GL28545@beardog.cce.hp.com>
	<20130308224911.GB11989@csclub.uwaterloo.ca>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20130308224911.GB11989@csclub.uwaterloo.ca>
User-Agent: Mutt/1.4.2.2i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 15.192.0.46
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dab@hp.com,
	scameron@beardog.cce.hp.com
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
X-List-Received-Date: Fri, 08 Mar 2013 23:07:04 -0000

On Fri, Mar 08, 2013 at 05:49:11PM -0500, Lennart Sorensen wrote:
> On Fri, Mar 08, 2013 at 04:34:28PM -0600, scameron@beardog.cce.hp.com wrote:
> > I get ~4x the IOPSs with a block driver vs. scsi driver due to contention
> > for locks in the scsi mid layer (in scsi_request_fn).  It's the
> > difference between the device being worth manufacturing vs. not.
> 
> Well that starts to qualify as a good reason I suppose.  Of course it
> also makes you wonder if perhaps some work on optimizing that part of
> the scsi stack is oin order (I have no idea if that's even plausible).
> 
> > See this thread: http://marc.info/?l=linux-scsi&m=135518042125008&w=2
> > 
> > Driver is similar to nvme (also a new block driver), but this one is
> > for SCSI over PCIe, basically highly parallelized access to very low
> > latency devices and trying to use the SCSI midlayer kills the IOPS.
> 
> Some nifty hardware that's for sure.
> 
> > There were reasons back then for doing that one as a block driver
> > which are no longer extant (hence the existence of the hpsa driver
> > which supplanted cciss for new smart array devices.)
> > 
> > All other things being equal, I would also prefer a scsi driver.
> > Heck, it's called SCSI over PCIe -- I tried like hell to get it 
> > to perform adequately as a SCSI driver but all other things are
> > not equal, not even close, the block driver was ~4x as fast.
> > 
> > So we reluctantly go with a block driver, just like nvme did.
> 
> Makes sense.  Perhaps that does mean having to teach grub about it then.

We are not expecting to be able to boot from the device in the first iteration,
so it's not as if we would need support instantly (not that I imagine we could
get it instantly anyway), and it's not clear that it makes sense for such a high
IOPS device to be used as a boot device in most imaginable use cases anyway, but
OTOH, we would prefer not to rule out booting from it.

So, that being said, are there any best practices for naming new block device nodes?
Or is any scheme like /dev/sop[0-9a-z] about as good/bad as any other?

And, is it a worthwhile idea to pursue adding some sort of shared device namespace
for block devices to the kernel (maintaining backwards compatibility of device node
names would of course be required) so that block devices could have some shared
namespace as scsi devices do?

Typically the block devices themselves don't care what the device nodes are named, 
only the userland apps do, though it falls to the block drivers to specify a device
name via struct gendisk's ->disk_name member being set prior to calling add_disk().

If there were some kernel interface the block driver could use to get a disk name
assigned from a shared name space, something like blk_get_new_disk_name(disk->disk_name);
that could hand out device names like b%s, so you'd get all the block devices which use
this interface having device names like /dev/bda, /dev/bdb, /dev/bdc, analogous to
/dev/sda, /dev/sdb, etc. -- the specifics here don't matter to me, the above is just
an idea off the top of my head -- then, we teach grub about this new block device
namespace *once*, and force all new block drivers to use it.  Thereafter, adding a
block driver to the kernel causes no more grub related pain to grub and distro
developers and users than adding a new scsi hba driver -- i.e. none. 

Would such a thing be worth pursuing?  Or is there some good reason such a thing
doesn't already exist?  (Maybe this is more a question for lkml.)

-- steve

 

