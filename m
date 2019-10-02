Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iFeWd-000083-J2
	for mharc-grub-devel@gnu.org; Wed, 02 Oct 2019 09:18:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54774)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iFeWb-00007l-1Z
 for grub-devel@gnu.org; Wed, 02 Oct 2019 09:18:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iFeWZ-0003Kx-T7
 for grub-devel@gnu.org; Wed, 02 Oct 2019 09:18:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:47279)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iFeWZ-0003IM-J7
 for grub-devel@gnu.org; Wed, 02 Oct 2019 09:18:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58780 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1927498AbfJBNSF (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 2 Oct 2019 15:18:05 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Oct 2019 15:18:02 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Zhang <zhang_uestc1@163.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: How can I debug the function of malloc_in_range?
Message-ID: <20191002131802.q4gyfuo3gtz4l3qu@tomti.i.net-space.pl>
References: <472760a9.4623.16c69df397f.Coremail.zhang_uestc1@163.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <472760a9.4623.16c69df397f.Coremail.zhang_uestc1@163.com>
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
X-List-Received-Date: Wed, 02 Oct 2019 13:18:38 -0000

On Wed, Aug 07, 2019 at 10:18:52AM +0800, Zhang wrote:
> Hi All,
> I want to study the function malloc_in_range of the grub2.02.
> So I set the followings in the grub.cfg.
>
> serial --unit=0 --speed=115200 --word=8  --parity=no --stop=1
>
> terminal_input serial console
>
> terminal_output serial console
>
> set debug=all
>
> But when I add some  grub_printf to the function of malloc_in_range, the serial and VGA both display messy code.
>
> So how can I debug the function of malloc_in_range

Please try grub_dprintf() instead of grub_printf(). However, be
careful. You are dealing with memory allocators...

Daniel

