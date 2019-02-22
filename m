Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gxAp2-0000qr-HQ
	for mharc-grub-devel@gnu.org; Fri, 22 Feb 2019 08:25:00 -0500
Received: from eggs.gnu.org ([209.51.188.92]:40514)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gxAp0-0000qA-DI
	for grub-devel@gnu.org; Fri, 22 Feb 2019 08:24:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gxAnp-00015i-PM
	for grub-devel@gnu.org; Fri, 22 Feb 2019 08:23:46 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:53107)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gxAnp-0000fM-9Q
	for grub-devel@gnu.org; Fri, 22 Feb 2019 08:23:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36880 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1272142AbfBVNWC (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 22 Feb 2019 14:22:02 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 22 Feb 2019 14:22:00 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, leif.lindholm@linaro.org,
	Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH v4] Add travis-ci config file
Message-ID: <20190222132200.r52rwgrhpxl6p2dv@tomti.i.net-space.pl>
References: <20190222081746.13035-1-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190222081746.13035-1-agraf@suse.de>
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
X-List-Received-Date: Fri, 22 Feb 2019 13:24:59 -0000

On Fri, Feb 22, 2019 at 09:17:46AM +0100, Alexander Graf wrote:
> There is a really convenient service for open source project from Travis
> CI: They allow for free CI testing using their infrastructure.
>
> Grub has had issues with broken builds for various targets for a long time
> already. The main reason is a lack of CI to just do smoke tests on whether
> all targets still at least compile.
>
> This patch adds a travis config file which builds (almost) all currently
> available targets.
>
> On top of that, this travis config also runs a small execution test on the
> x86_64-efi target.
>
> All of this config file can easily be extended further on. It probably makes
> sense to do something similar to the u-boot test infrastructure that
> communicates with the payload properly. Going forward, we also will want to
> do more qemu runtime checks for other targets.
>
> Currently, with this config alone, I already see about half of the available
> targets as broken. So it's definitely desperately needed :).
>
> Signed-off-by: Alexander Graf <agraf@suse.de>

In general Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

But...

> ---
>
> v1 -> v2:
>
>   - Fix comment about toolchain variable
>
> v2 -> v3:
>
>   - s/grub/GRUB/
>   - remove unneeded packages
>   - comment fixes
>   - determine number of jobs dynamically
>   - sort targets alphabetically
>
> v3 -> v4:
>
>   - reduce package list futher
>   - sort package list alphabetically
> ---
>  .travis.yml | 109 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 109 insertions(+)
>  create mode 100644 .travis.yml
>
> diff --git a/.travis.yml b/.travis.yml
> new file mode 100644
> index 000000000..a66143cba
> --- /dev/null
> +++ b/.travis.yml
> @@ -0,0 +1,109 @@
> +# SPDX-License-Identifier: GPL-3.0+
> +# Originally Copyright Roger Meier <r.meier@siemens.com>
> +# Adapted for GRUB by Alexander Graf <agraf@suse.de>
> +
> +# build GRUB on Travis CI - https://travis-ci.org/
> +
> +dist: xenial
> +
> +language: c
> +
> +addons:
> +  apt:
> +    packages:
> +    - build-essential
> +    - device-tree-compiler

Out of curiosity, are build-essential and device-tree-compiler needed to
test GRUB or just leftovers by mistake?

Daniel

