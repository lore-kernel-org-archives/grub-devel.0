Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVCSu-00006Z-Tv
	for mharc-grub-devel@gnu.org; Mon, 27 May 2019 06:02:48 -0400
Received: from eggs.gnu.org ([209.51.188.92]:46804)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hVCSt-00006S-Dr
	for grub-devel@gnu.org; Mon, 27 May 2019 06:02:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hVCSs-0004qA-CT
	for grub-devel@gnu.org; Mon, 27 May 2019 06:02:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:47718)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hVCSs-0004lb-2t
	for grub-devel@gnu.org; Mon, 27 May 2019 06:02:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38918 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1833527AbfE0KCj (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 27 May 2019 12:02:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 27 May 2019 12:02:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Neil MacLeod <neil@nmacleod.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: Re: [PATCH] f2fs: Fix gcc9 error -Werror=maybe-uninitialized
Message-ID: <20190527100234.ifojnzcnupmtyttg@tomti.i.net-space.pl>
References: <20190517090019.8357-1-mchang@suse.com>
	<20190517122632.7u5ee25qlcycdxoz@tomti.i.net-space.pl>
	<CAFbqK8nsPKn9M6dRND8JDnPGj3WXwx+NdZDzWAf0HRFuyzzmKw@mail.gmail.com>
	<20190520114923.rbc4nr57uut4cd3h@tomti.i.net-space.pl>
	<CAFbqK8ktoT0Jkk=v6XAOiLD3iqeCCujAo7a0Xy6Rr4QK-bCeJA@mail.gmail.com>
	<20190523074028.GB19758@mazu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190523074028.GB19758@mazu>
User-Agent: NeoMutt/20170113 (1.7.2)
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
X-List-Received-Date: Mon, 27 May 2019 10:02:48 -0000

On Thu, May 23, 2019 at 03:40:28PM +0800, Michael Chang wrote:
> On Wed, May 22, 2019 at 05:35:34PM +0100, Neil MacLeod wrote:
> > > Thanks! I allowed myself to add your Tested-by. I hope this is not a problem for you
> >
> > Not at all!
> >
> > > This and other fixes posted earlier are now in the tree.
> >
> > Latest grub HEAD (53e70d30cf0d18e6c28bab0ab8d223a90d3e1b46) continues
> > to fail when building f2fs.c with gcc-9.1 due to a packed member issue
> > - Adrian (John? - sorry!) proposed a fix[1] and Michael confirmed it
> > is correct, but that fix doesn't yet appear to be in the master tree,
> > any ideas?
> >
> > Thanks
> > Neil
> >
> > 1. http://lists.gnu.org/archive/html/grub-devel/2019-05/msg00096.html
>
> Yes, we need the patch from John to solve reported gcc-9 build issue
> entirely. From the latest update he will do soon. :)
>
> http://lists.gnu.org/archive/html/grub-devel/2019-05/msg00099.html

John, ping? Could you send us the patch soon? IMO this is the last thing
which blocks the release.

Daniel

