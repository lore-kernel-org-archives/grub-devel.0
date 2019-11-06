Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSK4m-0005GU-9m
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2019 07:06:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:48794)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iSK4j-0005C4-CL
 for grub-devel@gnu.org; Wed, 06 Nov 2019 07:06:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iSK4i-00030T-C0
 for grub-devel@gnu.org; Wed, 06 Nov 2019 07:06:13 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:54777)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iSK4i-0002zh-0z
 for grub-devel@gnu.org; Wed, 06 Nov 2019 07:06:12 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52280 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1930813AbfKFMGK (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Nov 2019 13:06:10 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Nov 2019 13:06:09 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 4/6] afsplitter: Move into its own module
Message-ID: <20191106120609.bjspgd26hfqozdrd@tomti.i.net-space.pl>
References: <cover.1572717208.git.ps@pks.im> <cover.1572936505.git.ps@pks.im>
 <b147f9e088c1839da296819b88e3639c93a62e13.1572936505.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b147f9e088c1839da296819b88e3639c93a62e13.1572936505.git.ps@pks.im>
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
X-List-Received-Date: Wed, 06 Nov 2019 12:06:14 -0000

On Tue, Nov 05, 2019 at 07:58:38AM +0100, Patrick Steinhardt wrote:
> While the AFSplitter code is currently used only by the luks module,
> upcoming support for luks2 will add a second module that depends on it.
> To avoid any linker errors when adding the code to both modules because
> of duplicated symbols, this commit moves it into its own standalone
> module "afsplitter" as a preparatory step.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

