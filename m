Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NanYy-000688-BL
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2010 04:54:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NanYx-00067e-1F
	for grub-devel@gnu.org; Fri, 29 Jan 2010 04:54:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NanYs-00065u-3P
	for grub-devel@gnu.org; Fri, 29 Jan 2010 04:54:50 -0500
Received: from [199.232.76.173] (port=42469 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NanYr-00065p-T8
	for grub-devel@gnu.org; Fri, 29 Jan 2010 04:54:45 -0500
Received: from lo.gmane.org ([80.91.229.12]:52240)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1NanYr-00084X-De
	for grub-devel@gnu.org; Fri, 29 Jan 2010 04:54:45 -0500
Received: from list by lo.gmane.org with local (Exim 4.69)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1NanYi-0006HT-84
	for grub-devel@gnu.org; Fri, 29 Jan 2010 10:54:38 +0100
Received: from cpe-98-14-168-185.nyc.res.rr.com ([98.14.168.185])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 29 Jan 2010 10:54:36 +0100
Received: from wsmithgnu by cpe-98-14-168-185.nyc.res.rr.com with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 29 Jan 2010 10:54:36 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Wesley Smith <wsmithgnu@gmail.com>
Date: Fri, 29 Jan 2010 09:54:13 +0000 (UTC)
Message-ID: <loom.20100129T103510-963@post.gmane.org>
References: <loom.20100128T041511-405@post.gmane.org>	<20100128114547.GI4409@riva.ucam.org>
	<loom.20100129T063831-47@post.gmane.org> <4B627DE0.90902@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: sea.gmane.org
User-Agent: Loom/3.14 (http://gmane.org/)
X-Loom-IP: 98.14.168.185 (Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.7) Gecko/20100106 Ubuntu/9.10 (karmic) Firefox/3.5.7)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Is it possible to have grub2's boot.img as my MBR, but have	it
	look in a separate partition for core.img?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 29 Jan 2010 09:54:51 -0000

Bruce Dubbs <bruce.dubbs <at> gmail.com> writes:

> ...
> I'm not a core GRUB developer, but how would you do it?  Let's see, you 
> have 512 bytes minus some space for the partition table.  You want to 
> access the file system in the space.  Lets see, is that fat, ext, 
> reiser, jfs, xfs, ntfs, lvm, raid, or something else?  Do you want a 
> splash screen with that?  Somebody will.  Are you booting over a serial 
> line? A network card?  Do you want that for linux, one of the bsd's, 
> windows, solaris, or beos?  Is that for intel, sparc, or powerpc?

Yes, I think I see your point, Bruce, but I am still not convinced that what I
am describing is infeasible. If you can create a bootable partition with a PBR
that knows how to find and assemble its core.img from the same partition, you
could conceivably create an MBR that just loads and hands off control to that
partition's PBR.

Anyway, I have a solution now that is close enough and still indirectly lets me
use Grub2, so I guess I am satisfied.

Thank you to all who replied.


> Remember, you have about 448 bytes...
> 
>    -- Bruce
> 






