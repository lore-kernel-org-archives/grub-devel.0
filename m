Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PPyEe-0005b3-AS
	for mharc-grub-devel@gnu.org; Tue, 07 Dec 2010 09:09:40 -0500
Received: from [140.186.70.92] (port=53675 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PNdTn-0002OT-7Z
	for grub-devel@gnu.org; Tue, 30 Nov 2010 22:36:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neilb@suse.de>) id 1PNYdV-00061T-P5
	for grub-devel@gnu.org; Tue, 30 Nov 2010 17:25:22 -0500
Received: from cantor.suse.de ([195.135.220.2]:46478 helo=mx1.suse.de)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neilb@suse.de>) id 1PNYdV-0005lp-Fw
	for grub-devel@gnu.org; Tue, 30 Nov 2010 17:25:21 -0500
Received: from relay2.suse.de (charybdis-ext.suse.de [195.135.221.2])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.suse.de (Postfix) with ESMTP id F066393717;
	Tue, 30 Nov 2010 23:25:17 +0100 (CET)
Date: Wed, 1 Dec 2010 09:25:08 +1100
From: Neil Brown <neilb@suse.de>
To: Phillip Susi <psusi@cfl.rr.com>
Message-ID: <20101201092508.7023f974@notabene.brown>
In-Reply-To: <4CF55680.5010703@cfl.rr.com>
References: <AANLkTinhWh4FQ7q=Vkym_fd9aucXLMhgzgFuw23Z9o59@mail.gmail.com>
	<4CF55680.5010703@cfl.rr.com>
X-Mailer: Claws Mail 3.7.7 (GTK+ 2.20.1; x86_64-unknown-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4-2.6
X-Mailman-Approved-At: Tue, 07 Dec 2010 09:09:38 -0500
Cc: linux-raid@vger.kernel.org,
	The development of GNU GRUB <grub-devel@gnu.org>,
	John Sheu <john.sheu@gmail.com>
Subject: Re: Software RAID and Fakeraid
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
X-List-Received-Date: Wed, 01 Dec 2010 03:36:03 -0000

On Tue, 30 Nov 2010 14:54:40 -0500 Phillip Susi <psusi@cfl.rr.com> wrote:

> On 11/25/2010 5:26 AM, John Sheu wrote:
> > What's the preferred way to differentiate BIOS fakeraid from regular
> > software mdraid?
> 
> The only way I know of is detecting that it is a dmraid device as
> opposed to md, which is why grub does it that way.  This worked well in
> the past when each tool exclusively handled one type of raid.
> 
> > I ask this as I'm booting with GRUB2 off a system that has one of those
> > Intel fakeraid chipsets.  As of a few months ago, the mdadm package has
> > supported these fakeraid setups, so the RAID array comes up as a /dev/md###
> > device.  This is unfortunate, as GRUB2 assumes that any device of the type
> > /dev/md### must be a pure software RAID device, and in
> > util/grub-setup.c:939, tries to install itself to the RAID members
> > individually:
> 
> For grub to support fakeraids activated by the md driver, it needs some
> way to find out that it is actually a fake raid, and not a software
> raid.  Adding linux-raid to Cc list to see if they can suggest a way of
> doing that.

My feeling is that grub just needs to be a bit more careful.

If the members of the md array are partitions, then installing itself in the
boot blocks of the devices holding those partitions always makes sense.

If the members of the md array are whole devices, then installing grub in
those devices might make sense depending on specific details of the
metadata.  The default should be that it doesn't make sense, but specific
cases do.
e.g. if the metadata (/sys/block/mdX/md/metadata_version) is 0.90 or 1.0, and
the array is RAID1, then grub should install itself in the *array*, not in
the devices.
If the metadata is 1.1, then grub cannot install itself
If the metadata is 1.2, then grub can install itself at the start
If the metadata is external:imsm then (I think) grub should install itself in
the array ... though there are some complexities there.

I often wonder why people who add knowledge of md to grub etc don't at least
let me know what they are doing in case I can see something obviously wrong
with their approach..

NeilBrown

