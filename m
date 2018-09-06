Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxuWB-0004WL-DS
	for mharc-grub-devel@gnu.org; Thu, 06 Sep 2018 09:40:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37216)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxuW9-0004V8-Ag
	for grub-devel@gnu.org; Thu, 06 Sep 2018 09:40:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxuW4-0007E7-NR
	for grub-devel@gnu.org; Thu, 06 Sep 2018 09:40:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49077)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fxuW4-0007AN-BA
	for grub-devel@gnu.org; Thu, 06 Sep 2018 09:40:12 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1797020AbeIFNkJ (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 6 Sep 2018 15:40:09 +0200
Date: Thu, 6 Sep 2018 15:40:09 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mihai Moldovan <ionic@ionic.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] osdep/linux: convert partition start to disk sector
	length.
Message-ID: <20180906134009.GC29770@router-fw-old.i.net-space.pl>
References: <20180723065250.8879-1-ionic@ionic.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180723065250.8879-1-ionic@ionic.de>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 06 Sep 2018 13:40:18 -0000

On Mon, Jul 23, 2018 at 08:52:50AM +0200, Mihai Moldovan wrote:
> When reading data off a disk, sector values are based on the disk sector
> length.
>
> Within grub_util_fd_open_device(), the start of the partition was taken
> directly from grub's partition information structure, which uses the
> internal sector length (currently 512b), but never transformed to the
> disk's sector length.
>
> Subsequent calculations were all wrong for devices that have a diverging
> sector length and the functions eventually skipped to the wrong stream
> location, reading invalid data.

Lack of SOB... May I ask you to add it? Otherwise LGTM.

Daniel

