Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlchd-00054C-3z
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 13:17:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58693)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dkiper@net-space.pl>) id 1hlchb-000541-Lf
 for grub-devel@gnu.org; Thu, 11 Jul 2019 13:17:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1hlcha-000077-3x
 for grub-devel@gnu.org; Thu, 11 Jul 2019 13:17:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35655)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hlchZ-0008UX-Ob
 for grub-devel@gnu.org; Thu, 11 Jul 2019 13:17:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54936 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1000304AbfGKRRo (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 11 Jul 2019 19:17:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 11 Jul 2019 19:16:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] configure: Add -fno-ident when available
Message-ID: <20190711171642.qaz6nzfazd43eeav@tomti.i.net-space.pl>
References: <CAEaD8JNFYADo-gxoEbE0XuhPTnJ=T6N-WxZKGp2XLOTDc4b5kA@mail.gmail.com>
 <20190711103211.xrltiw5oaeajprqq@tomti.i.net-space.pl>
 <CAEaD8JMZ7uu6G=q-_71Z0X5x8EM8HL3Su=5QYJHeNxWtbQ_p-w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JMZ7uu6G=q-_71Z0X5x8EM8HL3Su=5QYJHeNxWtbQ_p-w@mail.gmail.com>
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
X-List-Received-Date: Thu, 11 Jul 2019 17:17:52 -0000

On Thu, Jul 11, 2019 at 05:43:17PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> From 03707a618d13a67f947833a7752c97ce3dda55a6 Mon Sep 17 00:00:00 2001
> From: Vladimir Serbinenko <phcoder@gmail.com>
> Date: Tue, 9 Jul 2019 17:46:25 +0200
> Subject: [PATCH] configure: Add -fno-ident when available
>
> With mingw for i386-pc without this option mingw generates a
> rdata$zzz symbol that is page-aligned and hence lzma_decompress no
> longer fits in its allocated space.
> With mingw this also saves a bit of space in modules
> With other compilers we already strip the relevant sections,
> so no effect
>
> Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

