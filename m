Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RHN5T-0003vh-VP
	for mharc-grub-devel@gnu.org; Fri, 21 Oct 2011 17:57:11 -0400
Received: from eggs.gnu.org ([140.186.70.92]:49286)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1RHN5Q-0003v3-O0
	for grub-devel@gnu.org; Fri, 21 Oct 2011 17:57:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1RHN5P-0007JC-MW
	for grub-devel@gnu.org; Fri, 21 Oct 2011 17:57:08 -0400
Received: from mta6.srv.hcvlny.cv.net ([167.206.4.212]:59111)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1RHN5P-0007J0-Ji
	for grub-devel@gnu.org; Fri, 21 Oct 2011 17:57:07 -0400
Received: from pavo.local (ool-457596d4.dyn.optonline.net [69.117.150.212])
	by mta6.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-9.20 (built Jul 15 2010))
	with ESMTP id <0LTF00D26RN5YLB0@mta6.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Fri, 21 Oct 2011 17:57:05 -0400 (EDT)
Received: from gavron by pavo.local with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1RHN5N-0007xk-3i	for grub-devel@gnu.org;
	Fri, 21 Oct 2011 17:57:05 -0400
Date: Fri, 21 Oct 2011 17:57:05 -0400
From: Chris Jones <cjns1989@gmail.com>
Subject: Re: Resizing moving & deleting partitions
In-reply-to: <4E9B6038.3060807@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20111021215705.GB3422@pavo.local>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: quoted-printable
Content-disposition: inline
References: <20111016224002.GB3402@pavo.local> <4E9B6038.3060807@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
X-Received-From: 167.206.4.212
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
X-List-Received-Date: Fri, 21 Oct 2011 21:57:10 -0000

On Sun, Oct 16, 2011 at 06:52:40PM EDT, Vladimir '=CF=86-coder/phcoder' Ser=
binenko wrote:
> On 17.10.2011 00:40, Chris Jones wrote:

> > Lately, I had to increase the size of the partition where grub-pc is
> > managed. Upon rebooting, the grub menu had become inaccessible, all
> > I could see was an "Error: file not found". As far as I can
> > remember, there was also a shell-like prompt with "rescue" or "grub
> > rescue" followed by the greater than ">" sign but I wasn't able to
> > make much of that.
> >

> Unless the UUID was changed (in which case the partitioning tool is to
> blame), number of /boot was changed, embed area was affected or it was
> a blocklist install to begin with (in which case you've been warned)
> it shouldn't happen. If you can provide a way to recreate it on
> loopback (in preference a script), please file a bug report. Using
> UUIDs to locate /boot is currently done only on cross-disk installs as
> it eats valuable embedding space.

Apologies, I should've made it clear I wasn't reporting a bug, just
giving a general idea of the =E2=80=98context=E2=80=99.

This type of question should probably been asked on a grub user list,
anyway.

> > Backing up everything and reinstalling on top of LVM would probably
> > make it easier to move stuff around, but since grub.cfg config files
> > appear to point to bootable partitions via their ordinal numbers
> > - i.e. msdos3, msdos7, etc. - I doubt this would make much
> > difference (?).

> Read better. grub.cfg uses UUIDs, partition ids are only a fallback.

ibid.

[..]

Something that I could have put to excellent use is the internal SD
adapter on this laptop, so that I wouldn't have a silly USB key sticking
out like a sore thumb (more like an accident waiting to happen), but it
doesn't seem my BIOS allows booting off of whatever's in it.

If it did, I could then have my boot loader =E2=80=98on a chip=E2=80=99 so-=
to-speak.

I would always know where my boot loader lives, where it is managed, and
never have to worry about having a live CD handy to address situations
that require one - partition maintenance, reinstalling/repairing the
boot loader.. but also cold back ups, restores, replacing a hard drive,
etc.=20

All the same, thanks for your comments.

CJ





