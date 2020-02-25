Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j6ZAl-0006WW-EE
	for mharc-grub-devel@gnu.org; Tue, 25 Feb 2020 07:18:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54813)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j6ZAi-0006Qv-Vn
 for grub-devel@gnu.org; Tue, 25 Feb 2020 07:18:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j6ZAh-0002c5-QR
 for grub-devel@gnu.org; Tue, 25 Feb 2020 07:18:44 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:34473)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j6ZAh-0002b8-FV
 for grub-devel@gnu.org; Tue, 25 Feb 2020 07:18:43 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40624 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S83362AbgBYMS1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 25 Feb 2020 13:18:27 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 25 Feb 2020 13:18:26 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Matthew Ahrens <mahrens@delphix.com>,
 Brian Behlendorf <behlendorf1@llnl.gov>,
 George Wilson <george.wilson@delphix.com>,
 Sebastien Roy <sebastien.roy@delphix.com>, javierm@redhat.com,
 maciej.pijanowski@3mdeb.com, piotr.krol@3mdeb.com
Subject: Re: [PATCH] ZFS/other CoW FS save_env support
Message-ID: <20200225121826.ofavrfdj25zqrau5@tomti.i.net-space.pl>
References: <CAJ-UWOfwYDB458WdvqEaFqyWt7v7eaSqJ5z58S8VOb9N7=AerA@mail.gmail.com>
 <20200224110247.nxmpvzzsv66ggnqc@tomti.i.net-space.pl>
 <CAJ-UWOeZU1B2TRhE5B7ZbKRQhB_DQN-92WdQ1S6RmsBsRy5UNw@mail.gmail.com>
 <20200225103309.GA14273@mazu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200225103309.GA14273@mazu>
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
X-List-Received-Date: Tue, 25 Feb 2020 12:18:46 -0000

On Tue, Feb 25, 2020 at 06:33:09PM +0800, Michael Chang wrote:
> On Mon, Feb 24, 2020 at 10:30:36AM -0800, Paul Dagnelie wrote:
> > On Mon, Feb 24, 2020 at 3:03 AM Daniel Kiper <dkiper@net-space.pl> wrote:
> > >
> > >
> > > Why "root" not "boot"?
> > That was a typo on my part; the code uses grub_guess_root_device to
> > find the devices backing the default grub directory, but in most
> > configurations, this should attempt to locate the boot filesystem
> > instead of the root. I was uncertain of a better way to consistently
> > determine the boot filesystem, and this portion of the code was copied
> > from another GRUB patch
> > (https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/grub2-grubenv-in-btrfs-header.patch?expand=1).
>
> I used to have the same confusion as well. But I tend to interpret that
> as "root device/filesystem for grub" and thus not from the viewpoint of
> a linux system. Essentially we have been using "root" as the name for
> the environment variable pointing to the grub device in which /boot
> resides and the concept just carried over from it to the description.
>
> So in my opinion it certainly not a typo but rather a common expression
> mentioned by the source code. Although it would become misleading at
> times when people have to take in with the linux system, I still prefer
> to keep it as it wasn't that much a mistake by itself. :)

Maybe it would help if you use "(root)" instead of "root". The former is
closer to proper GRUB syntax for devices. This way you will make aware
the reader that you think about GRUB's (root).

Daniel

