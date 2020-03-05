Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9r2l-0002WB-Jf
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2020 09:00:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57417)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j9r2i-0002V8-LK
 for grub-devel@gnu.org; Thu, 05 Mar 2020 09:00:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j9r2h-0003V1-IZ
 for grub-devel@gnu.org; Thu, 05 Mar 2020 09:00:04 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:48019)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j9r2h-0003RN-68
 for grub-devel@gnu.org; Thu, 05 Mar 2020 09:00:03 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57052 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1941580AbgCEOAB (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Mar 2020 15:00:01 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Mar 2020 14:59:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] build: Add soft-float handling for SuperH (sh4)
Message-ID: <20200305135959.vskomzvenvo6nujv@tomti.i.net-space.pl>
References: <20200304133133.1315732-1-glaubitz@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200304133133.1315732-1-glaubitz@physik.fu-berlin.de>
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
X-List-Received-Date: Thu, 05 Mar 2020 14:00:05 -0000

On Wed, Mar 04, 2020 at 02:31:34PM +0100, John Paul Adrian Glaubitz wrote:
> While GRUB has no platform support for SuperH (sh4) yet, this change
> adds the target-specific handling of soft-floats such that the GRUB
> utilities can be built on this target.
>
> Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

