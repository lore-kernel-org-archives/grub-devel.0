Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fBi9P-0007mY-2q
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2018 10:45:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39651)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fBi9M-0007m3-Dr
	for grub-devel@gnu.org; Thu, 26 Apr 2018 10:45:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fBi92-0008Ke-3t
	for grub-devel@gnu.org; Thu, 26 Apr 2018 10:45:32 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:48791)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fBi91-0008I8-Of
	for grub-devel@gnu.org; Thu, 26 Apr 2018 10:45:12 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1837827AbeDZOpG (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 26 Apr 2018 16:45:06 +0200
Date: Thu, 26 Apr 2018 16:45:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: lists@colorremedies.com
Cc: grub-devel@gnu.org, dkiper@net-space.pl
Subject: Re: grub-mkconfig does not fsync() or sync() - can result in boot
	failure
Message-ID: <20180426144506.GD2406@router-fw-old.local.net-space.pl>
References: <CAJCQCtS9vaFy6DmnGZQ8V6G4zMtnOAfzqLuwwjy_=9FcLyYa2A@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJCQCtS9vaFy6DmnGZQ8V6G4zMtnOAfzqLuwwjy_=9FcLyYa2A@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Thu, 26 Apr 2018 14:45:34 -0000

On Tue, Apr 24, 2018 at 08:48:05PM -0600, Chris Murphy wrote:
> Hi,
>
> I've done a 'UB's docs then it would be perfect. -ff -o stracegrub.out grub-mkconfig' and there is no
> fsync() or sync() at all, so this does not seem crash safe for either
> non-journaled or journaled file systems.
>
> The most typical result is the grub.cfg is stale, the grub.cfg.new is
> truncated. This isn't in a state a lot of users will even understand, it's
> going to be a silent failure by booting an older kernel. And many distros
> hide the menu by default so a user would not know unless they go looking
> for a problem.
>
> Note that fsync() is not adequate for journaled file systems, changes might
> only be in the journal which GRUB does not read, so it can still see stale
> data until kernel code does log replay and fixes up the file system for
> GRUB to read at the next reboot.
>
> And there's a further adorable aspect of XFS where sync() behaves the same
> way, only log replay makes the file system consistent. ext4 and Btrfs
> appear to flush everything on sync().
>
> XFS devs have insisted this is correct behavior, that the file system
> metadata is all on disk, and it's not their problem GRUB can't do log
> replay, if GRUB requires the log flushed, then it needs to call
> FIFREEZE/FITHAW. No joke.
>
> Hence I filed this bug a few months ago.
> https://savannah.gnu.org/bugs/index.php?52657
>
> Anyway, in my limited testing, just adding sync on the 3rd to last line of
> grub-mkconfig, right above
>
> gettext "done" >&2
>
> fixes this problem on all file systems except XFS, which is a lot better
> than nothing. I really don't think it's ok for grub-mkconfig to assume
> something else is going to properly sync, unmount, or remount-ro whatever
> file system the grub.cfg is being written to. grub-mkconfig needs to take
> responsibility for its own action, and ensure complete and full commit of
> its changes before exit.

May I ask you to post a patch here? If you could add this nice description
into GRUB's docs then it would be perfect.

Daniel

