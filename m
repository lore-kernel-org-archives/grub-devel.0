Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1adZ8m-0006nU-Dk
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2016 03:06:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57118)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1adZ8k-0006mT-F1
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:06:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1adZ8h-0000eo-74
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:06:42 -0500
Received: from smtp.nue.novell.com ([195.135.221.5]:36320)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1adZ8g-0000ef-TZ
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:06:39 -0500
Received: from nwb-ext-pat.microfocus.com ([10.120.13.103])
	by smtp.nue.novell.com with ESMTP (TLS encrypted);
	Wed, 09 Mar 2016 09:06:36 +0100
Received: from linux-dsax.tai.apac.novell.com (nwb-a10-snat.microfocus.com
	[10.120.13.202])
	by nwb-ext-pat.microfocus.com with ESMTP (TLS encrypted);
	Wed, 09 Mar 2016 08:06:23 +0000
Date: Wed, 9 Mar 2016 15:54:46 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Bugs and tasks for 2.02[~rc1]
Message-ID: <20160309075446.GC26686@linux-dsax.tai.apac.novell.com>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andrey Borzenkov <arvidjaar@gmail.com>,
	Colin Watson <cjwatson@debian.org>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160309063845.GA20621@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20160309063845.GA20621@aepfle.de>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 195.135.221.5
Cc: Andrey Borzenkov <arvidjaar@gmail.com>, Colin Watson <cjwatson@debian.org>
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
X-List-Received-Date: Wed, 09 Mar 2016 08:06:43 -0000

On Wed, Mar 09, 2016 at 07:38:45AM +0100, Olaf Hering wrote:
> On Wed, Mar 02, Vladimir 'phcoder' Serbinenko wrote:
> 
> > I would like to come up with a complete list of 2.02 blockers in one week time,
> > so that we can have a reasonable timeline
> 
> Did anyone took the time to fix btrfs support (convert it from handling
> btrfs as filesystem into that what it really is: a container of subvolumes)?

I think the first thing to decide is the path scheme on a subvolume to
be used in grub config. Currently it's treated as if no subvolume and
use path from topmost tree. It's good to get btrfs handled consistently
as other file systems but sacrificing the abilty to be always boot from
default subvolume.

Thanks,
Michael

> 
> 
> Olaf
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

