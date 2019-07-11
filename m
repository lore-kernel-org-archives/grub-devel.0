Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlgZu-0004ob-Aw
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 17:26:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50324)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dkiper@net-space.pl>) id 1hlgZr-0004ii-Hs
 for grub-devel@gnu.org; Thu, 11 Jul 2019 17:26:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1hlgZq-0006Ie-KW
 for grub-devel@gnu.org; Thu, 11 Jul 2019 17:26:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36159)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hlgZp-0006DS-EZ
 for grub-devel@gnu.org; Thu, 11 Jul 2019 17:26:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55426 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1895733AbfGKV0A (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 11 Jul 2019 23:26:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 11 Jul 2019 23:24:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: grub-devel@gnu.org, Jacob Kroon <jacob.kroon@gmail.com>
Subject: Re: [PATCH v7] probe: Support probing for partition UUID with
 --part-uuid
Message-ID: <20190711212458.flv4dz7h6ubp6nsl@tomti.i.net-space.pl>
References: <20190515190443.15702-1-jacob.kroon@gmail.com>
 <20190520113925.cesn6vdum5pa7ek5@tomti.i.net-space.pl>
 <df916ab3-a6e7-5c5b-e0ed-5ac5dd42acf9@molgen.mpg.de>
 <20190520121100.syre4upemcxxelej@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190520121100.syre4upemcxxelej@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Jul 2019 21:26:08 -0000

On Mon, May 20, 2019 at 02:11:00PM +0200, Daniel Kiper wrote:
> On Mon, May 20, 2019 at 01:45:59PM +0200, Paul Menzel wrote:
> > Dear Daniel,
> >
> > On 20.05.19 13:39, Daniel Kiper wrote:
> > > CC-ing Paul.
> > >
> > > On Wed, May 15, 2019 at 09:04:43PM +0200, Jacob Kroon wrote:
> > > > Linux supports root=PARTUUID=<partuuid> boot argument, so add
> > > > support for probing it. Compared to the fs UUID, the partition
> > > > UUID does not change when reformatting a partition.
> > > >
> > > > For now, only disks using a GPT partition table are supported.
> > > >
> > > > Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
> > >
> > > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> > >
> > > Paul, is your RB valid for v7?
> >
> > Yes, it is.
>
> Thanks.
>
> By the way, this is not a release material and it will be take into the
> tree after the release.

Pushed!

Daniel

