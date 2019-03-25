Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8PX3-0004Yv-04
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 09:20:53 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57090)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8PX0-0004Wz-SB
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:20:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8PWz-0005ee-Vl
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:20:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56228)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8PWz-0005d9-GM
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:20:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59316 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1900759AbfCYNQ0 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 25 Mar 2019 14:16:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 25 Mar 2019 14:16:23 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] Support R_PPC_PLTREL24
Message-ID: <20190325131623.7bhpvgowbc2cajyy@tomti.i.net-space.pl>
References: <CAEaD8JMmaMR23fvraQ+8yM=q27UCJboFFM05E9a-jz_Ej4iYXA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JMmaMR23fvraQ+8yM=q27UCJboFFM05E9a-jz_Ej4iYXA@mail.gmail.com>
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
X-List-Received-Date: Mon, 25 Mar 2019 13:20:51 -0000

On Fri, Mar 22, 2019 at 09:29:01PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> From 1a12f50ba9a32d616bcf6d6f4091dc4adc7ee74a Mon Sep 17 00:00:00 2001
> From: Vladimir Serbinenko <phcoder@gmail.com>
> Date: Fri, 22 Mar 2019 21:24:24 +0100
> Subject: [PATCH] Support R_PPC_PLTREL24
>
> It's emitted by clang 7. It's the same as R_PPC_REL24.

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

And please add SOB to your patches.

Daniel

