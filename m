Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcN7n-0004v2-NV
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 14:37:35 -0400
Received: from [140.186.70.92] (port=58153 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcN7l-0004tB-82
	for grub-devel@gnu.org; Fri, 23 Jul 2010 14:37:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcN65-0007gA-6x
	for grub-devel@gnu.org; Fri, 23 Jul 2010 14:35:50 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:58929)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcN65-0007fz-3v
	for grub-devel@gnu.org; Fri, 23 Jul 2010 14:35:49 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 4544AC50C
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 14:35:48 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 3A21EC96B; Fri, 23 Jul 2010 14:35:48 -0400 (EDT)
Date: Fri, 23 Jul 2010 14:35:48 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100723183548.GQ2632@caffeine.csclub.uwaterloo.ca>
References: <20100722212326.GJ2632@caffeine.csclub.uwaterloo.ca>
	<4C492F0B.6020701@gmail.com>
	<20100723135737.GK2632@caffeine.csclub.uwaterloo.ca>
	<20100723153925.GL2632@caffeine.csclub.uwaterloo.ca>
	<4C49CB17.5040307@gmail.com>
	<20100723173608.GM2632@caffeine.csclub.uwaterloo.ca>
	<20100723175634.GO2632@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100723175634.GO2632@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub2 on power6 box.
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
X-List-Received-Date: Fri, 23 Jul 2010 18:37:34 -0000

On Fri, Jul 23, 2010 at 01:56:34PM -0400, Lennart Sorensen wrote:
> Now we are getting somewhere.  So it seems even with a fat12 partition,
> the open firmware on the IBM box still won't boot from a file.
> 
> Unfortunately on reboot, my devalias is gone.  How do I make it remember it?

Turns out using nvalias instead of devalias makes it permanent.

So I now boot to grub directly with an nvalias hd /pci.... set and
boot-device set to hd (which means boot the PReP boot partition).

I now have to set root manually to (md0) and then load /boot/grub/grub.cfg
as a configfile.  Then I can boot.  The fat partition is now needed
at all.  The grub image has mdraid, raid and ext modules included in it
and then dd'd to the PReP partition.

So how do I convince grub where to look for the config, or should I
create a small config file that sets the root and loads a config file
and embed that in the image perhaps?

-- 
Len Sorensen

