Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UE66R-0007kj-DO
	for mharc-grub-devel@gnu.org; Fri, 08 Mar 2013 17:49:27 -0500
Received: from eggs.gnu.org ([208.118.235.92]:53603)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UE66J-0007kW-4E
	for grub-devel@gnu.org; Fri, 08 Mar 2013 17:49:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UE66D-0002nN-Oj
	for grub-devel@gnu.org; Fri, 08 Mar 2013 17:49:19 -0500
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:38079)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UE66D-0002nI-KL
	for grub-devel@gnu.org; Fri, 08 Mar 2013 17:49:13 -0500
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id EC454212F5;
	Fri,  8 Mar 2013 17:49:11 -0500 (EST)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Fri, 08 Mar 2013 17:49:11 -0500
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Fri, 8 Mar 2013 17:49:11 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Best practice for new linux block driver device naming?
Message-ID: <20130308224911.GB11989@csclub.uwaterloo.ca>
References: <20130308200718.GK28545@beardog.cce.hp.com>
	<20130308215632.GA11989@csclub.uwaterloo.ca>
	<20130308223428.GL28545@beardog.cce.hp.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20130308223428.GL28545@beardog.cce.hp.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
Cc: dab@hp.com, scameron@beardog.cce.hp.com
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
X-List-Received-Date: Fri, 08 Mar 2013 22:49:26 -0000

On Fri, Mar 08, 2013 at 04:34:28PM -0600, scameron@beardog.cce.hp.com wrote:
> I get ~4x the IOPSs with a block driver vs. scsi driver due to contention
> for locks in the scsi mid layer (in scsi_request_fn).  It's the
> difference between the device being worth manufacturing vs. not.

Well that starts to qualify as a good reason I suppose.  Of course it
also makes you wonder if perhaps some work on optimizing that part of
the scsi stack is oin order (I have no idea if that's even plausible).

> See this thread: http://marc.info/?l=linux-scsi&m=135518042125008&w=2
> 
> Driver is similar to nvme (also a new block driver), but this one is
> for SCSI over PCIe, basically highly parallelized access to very low
> latency devices and trying to use the SCSI midlayer kills the IOPS.

Some nifty hardware that's for sure.

> There were reasons back then for doing that one as a block driver
> which are no longer extant (hence the existence of the hpsa driver
> which supplanted cciss for new smart array devices.)
> 
> All other things being equal, I would also prefer a scsi driver.
> Heck, it's called SCSI over PCIe -- I tried like hell to get it 
> to perform adequately as a SCSI driver but all other things are
> not equal, not even close, the block driver was ~4x as fast.
> 
> So we reluctantly go with a block driver, just like nvme did.

Makes sense.  Perhaps that does mean having to teach grub about it then.

-- 
Len Sorensen

