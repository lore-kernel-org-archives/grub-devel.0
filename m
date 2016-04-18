Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1as178-0004TR-Gu
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 00:48:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49538)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1as175-0004Nf-F4
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:48:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1as172-00031z-90
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:48:43 -0400
Received: from smtp.nue.novell.com ([195.135.221.5]:41179)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1as172-0002yu-0d
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:48:40 -0400
Received: from nwb-ext-pat.microfocus.com ([10.120.13.103])
	by smtp.nue.novell.com with ESMTP (TLS encrypted);
	Mon, 18 Apr 2016 06:48:38 +0200
Received: from linux-9gqx.suse (nwb-a10-snat.microfocus.com [10.120.13.202])
	by nwb-ext-pat.microfocus.com with ESMTP (TLS encrypted);
	Mon, 18 Apr 2016 05:48:24 +0100
Date: Mon, 18 Apr 2016 12:48:16 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Andrey Borzenkov <arvidjaar@gmail.com>, Colin Watson <cjwatson@debian.org>
Subject: Re: btrfs subvolumes [was Re: Bugs and tasks for 2.02[~rc1] ]
Message-ID: <20160418044816.GA3747@linux-9gqx.suse>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andrey Borzenkov <arvidjaar@gmail.com>,
	Colin Watson <cjwatson@debian.org>
References: <CAEaD8JNMkst6sOsk3YQZ39QVHyiwvqs9F8gCqBqn9rWtAokxnQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JNMkst6sOsk3YQZ39QVHyiwvqs9F8gCqBqn9rWtAokxnQ@mail.gmail.com>
User-Agent: Mutt/1.5.24 (2015-08-30)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 195.135.221.5
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Apr 2016 04:48:44 -0000

On Mon, Apr 18, 2016 at 06:22:10AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Wednesday, April 13, 2016, Olaf Hering <olaf@aepfle.de> wrote:
> 
> > On Fri, Mar 11, Vladimir 'phcoder' Serbinenko wrote:
> >
> > > On Wednesday, March 9, 2016, Olaf Hering <olaf@aepfle.de <javascript:;>>
> > wrote:
> > >     On Wed, Mar 02, Vladimir 'phcoder' Serbinenko wrote:
> > >     > I would like to come up with a complete list of 2.02 blockers in
> > one week
> > >     > time, so that we can have a reasonable timeline
> > >     Did anyone took the time to fix btrfs support (convert it from
> > handling
> > >     btrfs as filesystem into that what it really is: a container of
> > >     subvolumes)?
> > > What is the problem with current approach? subvolume is little more than
> > a
> > > directory from a point of view of read-only implementation
> >
> > A root filesystem in a subvolume is kind of a chroot. For example
> > grub.cfg within that subvolume references /boot/initrd. But upstream
> > grub can not use such grub.cfg via 'configfile ($root)$subvol/grub.cfg'
> > because the referenced path '/boot/initrd' does not take the subvolume
> > path into account.  This breaks at least in pvgrub, and makes testing
> > upstream grub with SLE12 or Leap impossible.
> >
> > Why does it break pvgrub? Both grub on BIOS and xen use the same
> convention

It won't. But we have been using relative patch schemes to support booting
subvolumes via btrfs set-default to rollback changes.

> 
> > The changes made by SUSE tweak grub2 enough to take subvolumes into
> > account. Not sure why these changes are missing upstream.

Because there's could only be one path scheme at a time and upstream has
decided to settle on absolute path. I think unless in config level could
provide means to deal with subvolumes and its mount point information there
couldn't be a clean solution for that.

Thanks,
Michael

> >
> > Olaf
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org <javascript:;>
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> 
> 
> -- 
> Regards
> Vladimir 'phcoder' Serbinenko

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


