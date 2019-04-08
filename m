Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDRBl-0002Gw-BJ
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2019 06:07:41 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51996)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hDRBj-0002Go-UQ
	for grub-devel@gnu.org; Mon, 08 Apr 2019 06:07:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hDRBi-0002OI-AC
	for grub-devel@gnu.org; Mon, 08 Apr 2019 06:07:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:55890)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hDRBg-0002KR-0z
	for grub-devel@gnu.org; Mon, 08 Apr 2019 06:07:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54642 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1898542AbfDHKHX (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 8 Apr 2019 12:07:23 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 8 Apr 2019 12:07:19 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] Change fs functions to add fs_ prefix
Message-ID: <20190408100719.6pjufya2gpnkr3vp@tomti.i.net-space.pl>
References: <CAEaD8JN6NhbCJauH_sVsm=_eX8todc7tjyqBMVsjUe5Yejmd=A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JN6NhbCJauH_sVsm=_eX8todc7tjyqBMVsjUe5Yejmd=A@mail.gmail.com>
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
X-List-Received-Date: Mon, 08 Apr 2019 10:07:40 -0000

On Mon, Apr 08, 2019 at 03:28:48PM +1000, Vladimir 'phcoder' Serbinenko wrote:
> commit 820906d7b1e68559bcf1b3e0cb56e46cded3e84b
> Author: Vladimir Serbinenko <phcoder@gmail.com>
> Date:   Mon Apr 8 07:24:24 2019 +0200
>
>     Change fs functions to add fs_ prefix
>
>     This avoid conflict with gnulib
>
>     Signed-off-by: Vladimir Serbinenko <phcoder@google.com>

Is it at least build tested for all supported platforms?
If yes you can add Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

