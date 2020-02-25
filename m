Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j6Z8O-0001fG-DJ
	for mharc-grub-devel@gnu.org; Tue, 25 Feb 2020 07:16:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53990)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j6Z8I-0001V2-8T
 for Grub-devel@gnu.org; Tue, 25 Feb 2020 07:16:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j6Z8D-0000VX-Gq
 for Grub-devel@gnu.org; Tue, 25 Feb 2020 07:16:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:34458)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j6Z8D-0000FS-4s
 for Grub-devel@gnu.org; Tue, 25 Feb 2020 07:16:09 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40616 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S83362AbgBYMP2 (ORCPT <rfc822;Grub-devel@gnu.org>);
 Tue, 25 Feb 2020 13:15:28 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 25 Feb 2020 13:15:25 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Dagnelie <pcd@delphix.com>
Cc: Grub-devel@gnu.org, Matthew Ahrens <mahrens@delphix.com>,
 Brian Behlendorf <behlendorf1@llnl.gov>,
 George Wilson <george.wilson@delphix.com>,
 Sebastien Roy <sebastien.roy@delphix.com>, javierm@redhat.com,
 maciej.pijanowski@3mdeb.com, piotr.krol@3mdeb.com
Subject: Re: [PATCH] ZFS/other CoW FS save_env support
Message-ID: <20200225121525.yyrateqtipcgkjkb@tomti.i.net-space.pl>
References: <CAJ-UWOfwYDB458WdvqEaFqyWt7v7eaSqJ5z58S8VOb9N7=AerA@mail.gmail.com>
 <20200224110247.nxmpvzzsv66ggnqc@tomti.i.net-space.pl>
 <CAJ-UWOeZU1B2TRhE5B7ZbKRQhB_DQN-92WdQ1S6RmsBsRy5UNw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJ-UWOeZU1B2TRhE5B7ZbKRQhB_DQN-92WdQ1S6RmsBsRy5UNw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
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
X-List-Received-Date: Tue, 25 Feb 2020 12:16:18 -0000

On Mon, Feb 24, 2020 at 10:30:36AM -0800, Paul Dagnelie wrote:
> On Mon, Feb 24, 2020 at 3:03 AM Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > Why "root" not "boot"?
> That was a typo on my part; the code uses grub_guess_root_device to
> find the devices backing the default grub directory, but in most
> configurations, this should attempt to locate the boot filesystem
> instead of the root. I was uncertain of a better way to consistently
> determine the boot filesystem, and this portion of the code was copied
> from another GRUB patch
> (https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/grub2-grubenv-in-btrfs-header.patch?expand=1).
>
> > Yes, please split the patch into smaller patches. Please do one logical
> > change per patch.
> >
> > I quickly went through the patch and pointed things which I spotted at
> > first sight. I will provide more comments when you split the patch into
> > separate patches.
> >
> > Next time please CC following people too: javierm@redhat.com,
> > maciej.pijanowski@3mdeb.com and piotr.krol@3mdeb.com.
> Understood! I will post an updated version hopefully today or tomorrow.
>
> >
> > I think that you can drop parenthesis here. And please use NULL instead of 0.
> Will do. In general, this was one of my questions about writing new
> code in this code base. There are several things where I decided to go
> with consistency with surrounding code instead of what would commonly
> be preferred in modern coding standards or by the style guide (see
> also, the block comment style you mentioned further down). Is there a
> preference in this codebase against consistency when other
> considerations are also relevant?

Please try to be consistent with what you see in a given file. Except
some things which are not inline with grub-dev doc. In these cases stick
to grub-dev.

Daniel

