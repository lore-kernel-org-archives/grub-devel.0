Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIZ8h-0001ab-5Z
	for mharc-grub-devel@gnu.org; Tue, 15 May 2018 08:33:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44855)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIZ8e-0001Xs-5S
	for grub-devel@gnu.org; Tue, 15 May 2018 08:33:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIZ8a-0005M9-KW
	for grub-devel@gnu.org; Tue, 15 May 2018 08:33:07 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:54824)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fIZ8a-0005LA-9Q
	for grub-devel@gnu.org; Tue, 15 May 2018 08:33:04 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1839576AbeEOMdB (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 May 2018 14:33:01 +0200
Date: Tue, 15 May 2018 14:33:01 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: lists@colorremedies.com
Cc: grub-devel@gnu.org, dkiper@net-space.pl
Subject: Re: xfsprogs 4.16.0 format change, GRUB error unknown filesystem
Message-ID: <20180515123301.GB16845@router-fw-old.local.net-space.pl>
References: <CAJCQCtQVdBXPi-xPeZnCLxZ4phKjcCEBQy4Yd2mGKVobELyjvA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJCQCtQVdBXPi-xPeZnCLxZ4phKjcCEBQy4Yd2mGKVobELyjvA@mail.gmail.com>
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
X-List-Received-Date: Tue, 15 May 2018 12:33:10 -0000

Hi,

On Mon, May 14, 2018 at 01:12:27PM -0600, Chris Murphy wrote:
> Hi,
>
> xfsprogs 4.16.0 defaults to enabling "sparse inode" which is not
> compatible with GRUB.
>
> Downstream bug in Fedora, grub-probe fails so grub-install can't work;
> and on systems with an already properly installed core.img with XFS
> support, it can't read an XFS file system with this feature set.
> https://bugzilla.redhat.com/show_bug.cgi?id=1575797
>
> Make them default
> https://www.spinics.net/lists/linux-xfs/msg16598.html
>
> Change description, page 48
> https://mirrors.edge.kernel.org/pub/linux/utils/fs/xfs/docs/xfs_filesystem_structure.pdf
>
> It'd be helpful to know the approximate time frame for getting this
> fixed, to know whether for Fedora 29 /boot on XFS should be inhibited
> until a proper tested patch for GRUB exists.

Sorry, I do not have resources right now to do that. However,
if somebody will post the patches I am happy to review them.

Daniel

