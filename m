Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iVb26-000660-Ri
	for mharc-grub-devel@gnu.org; Fri, 15 Nov 2019 07:49:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:46841)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iVb23-00062J-Hp
 for grub-devel@gnu.org; Fri, 15 Nov 2019 07:49:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iVb22-0001UN-F5
 for grub-devel@gnu.org; Fri, 15 Nov 2019 07:48:59 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:46872)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iVb22-0001U6-44
 for grub-devel@gnu.org; Fri, 15 Nov 2019 07:48:58 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41368 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1915161AbfKOMsz (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 15 Nov 2019 13:48:55 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 15 Nov 2019 13:48:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Toomas Soome via Grub-devel <grub-devel@gnu.org>
Cc: Toomas Soome <tsoome@me.com>
Subject: Re: Transfering Data from GRUB to userspace?
Message-ID: <20191115124853.djpzklwiyoxpu3je@tomti.i.net-space.pl>
References: <20191028105820.GC11778@akamai.com>
 <20191028164613.tfklmvw3k7wxf46l@tomti.i.net-space.pl>
 <20191114102710.GA31359@lon-lp55b.london.corp.akamai.com>
 <FB21746A-ABE3-4C86-A7A5-E2D1B60C9E6D@me.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <FB21746A-ABE3-4C86-A7A5-E2D1B60C9E6D@me.com>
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
X-List-Received-Date: Fri, 15 Nov 2019 12:49:01 -0000

On Thu, Nov 14, 2019 at 12:56:25PM +0200, Toomas Soome via Grub-devel wrote:
> > On 14. Nov 2019, at 12:27, Max Tottenham via Grub-devel <grub-devel@gnu.org> wrote:
> > On 10/28, Daniel Kiper wrote:
> >> Hi Max,
> >
> > ...
> >
> >> Yeah, I think you are right. Additionally, please take a look at [1] and
> >> especially at [2]. The series is about to commit and setup_indirect part
> >> can be very useful for you. And I would like to see similar feature in the
> >> Multiboot2 protocol [3].
> >
> > So it looks to me like setup_data is linux specific, which is fine for
> > me, but would mean that the BSDs wouldn't be able to take advantage of
> > some more generic bootloader <-> userspace interface (like a file in a
> > ramdisk).
>
> multiboot2 already does have modules mechanism, which is pretty
> generic because the identification can be done via module command
> line.
>
> For example, for illumos we are providing boot loader environment
> variables as module (commandline) type=environment, console font as
> type=console-font and so on.

This is another option but I prefer to have separate Multiboot2 type for
"log" thing. This way we will not confuse existing users of module
Multiboot2 type.

Daniel

