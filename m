Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fZxzv-00073r-Un
	for mharc-grub-devel@gnu.org; Mon, 02 Jul 2018 08:32:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58687)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fZxzs-00073b-Ty
	for grub-devel@gnu.org; Mon, 02 Jul 2018 08:32:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fZxzn-0006tC-Vz
	for grub-devel@gnu.org; Mon, 02 Jul 2018 08:32:00 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:38133)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fZxzn-0006qg-JG
	for grub-devel@gnu.org; Mon, 02 Jul 2018 08:31:55 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1848188AbeGBMbt (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 2 Jul 2018 14:31:49 +0200
Date: Mon, 2 Jul 2018 14:31:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: alexander.boettcher@genode-labs.com, GNUtoo@no-log.org,
	ignat@cloudflare.com, yanvasilij@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: GRUB multiboot_elfxx.c issue
Message-ID: <20180702123149.GA1111@router-fw-old.local.net-space.pl>
References: <CAATv5WbNhYWf6kGLwBOfo1QD9ifqttCAN1y0drn_EUURGb4Z+w@mail.gmail.com>
	<20180702133932.332897a8@second-laptop.localdomain>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180702133932.332897a8@second-laptop.localdomain>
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
X-List-Received-Date: Mon, 02 Jul 2018 12:32:02 -0000

On Mon, Jul 02, 2018 at 01:39:32PM +0200, Denis 'GNUtoo' Carikli wrote:
> On Mon, 2 Jul 2018 15:21:05 +0500
> yanvasilij yan <yanvasilij@gmail.com> wrote:
>
> > Hello!
> Hi,
>
> > I suppose there is error
> > in ./grub-core/loader/multiboot_elfxx.c in 130 line. Becose of it I
> > get a error:
> >
> > loader/multiboot_elfxx.c: In function ???grub_multiboot_load_elf64???:
> > loader/multiboot_elfxx.c:130:28: error: ???relocatable??? undeclared
> > (first use in this function)
> >    "load_base_addr=0x%x\n", relocatable,
> You the patch I just sent for fixing that:
> https://lists.gnu.org/archive/html/grub-devel/2018-06/msg00102.html
>
> As I didn't have any comments on it yet, I don't know if it's the
> proper way to fix it though.

This is the proper way. Thanks for doing that. Patch pushed and build tested.
Starting from now I will push only at least build tested patches.

Alex, next time please do full testing of your patches.

Daniel

