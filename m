Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g3QGp-0002F6-IP
	for mharc-grub-devel@gnu.org; Fri, 21 Sep 2018 14:35:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46473)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g3QGm-0002EA-AG
	for grub-devel@gnu.org; Fri, 21 Sep 2018 14:35:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g3QGh-00079k-CW
	for grub-devel@gnu.org; Fri, 21 Sep 2018 14:35:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:47351)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g3QGg-000750-Um
	for grub-devel@gnu.org; Fri, 21 Sep 2018 14:35:07 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1870759AbeIUSfD (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 21 Sep 2018 20:35:03 +0200
Date: Fri, 21 Sep 2018 20:35:03 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Chris Murphy <lists@colorremedies.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grubenv on md, Btrfs, LUKS, etc
Message-ID: <20180921183503.GE29978@router-fw-old.i.net-space.pl>
References: <CAJCQCtQwQUuL1McMoLG-SYfuB6ckD5Xxs7ZzcKVXGrV7RWU6jw@mail.gmail.com>
	<CAJCQCtQABdpB17_MG9j5B_e_T7v986aRvvfH0d0KK5JU2nNx4w@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJCQCtQABdpB17_MG9j5B_e_T7v986aRvvfH0d0KK5JU2nNx4w@mail.gmail.com>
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
X-List-Received-Date: Fri, 21 Sep 2018 18:35:13 -0000

On Tue, Sep 18, 2018 at 01:40:06PM -0600, Chris Murphy wrote:
> On Mon, Sep 17, 2018 at 10:59 PM, Chris Murphy <lists@colorremedies.com> wrote:
> > Hi,
> >
> > GRUB code can certainly read files that are on Btrfs, md devices,
> > LUKS, LVM, and so on. But GRUB code can also write to the physical
> > block for grubenv - but are there safe guards that prevent it from
> > doing so if grubenv is on something like Btrfs, mdadm raid5, LUKS?
> >
> > And also what about XFS? This used to be safe, but now with reflink
> > support, grubenv could be reflink copied, meaning any overwrite is
> > disallowed and must be COW'd. How is that handled?
> >
> > I'm pretty sure on Btrfs GRUB knows is can't write to grubenv, I'm
> > just curious about the other cases.
>
> OK so it allows me to create a grubenv on Btrfs without any complaint.
> Will the bootloader actually try to write to this if grub.cfg contains
> save_env?
>
> $ sudo grub2-editenv --verbose grubenv create
> [sudo] password for chris:
> [chris@f29h ~]$ ll
> -rw-r--r--. 1 root  root     1024 Sep 18 13:37 grubenv
> [chris@f29h ~]$ stat -f grubenv
>   File: "grubenv"
>     ID: ac9ba8ecdce5b017 Namelen: 255     Type: btrfs
> Block size: 4096       Fundamental block size: 4096
> Blocks: Total: 46661632   Free: 37479747   Available: 37422535
> Inodes: Total: 0          Free: 0
> [chris@f29h ~]$

There two things here. grub2-editenv should create grubenv properly
and double check that space on disk is reserved. If it is not then
it should complain. GRUB2 during boot should check was grubenv file
properly created. If it was not it should not update grubenv and
complain.

I am not sure is anything like that implemented in GRUB2. If does
not I am happy to see and review the patches.

Daniel

