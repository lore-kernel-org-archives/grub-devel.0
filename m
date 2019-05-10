Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP3jt-0003x8-BH
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 07:30:57 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38852)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3jr-0003vs-1x
	for grub-devel@gnu.org; Fri, 10 May 2019 07:30:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3jq-0001pk-6L
	for grub-devel@gnu.org; Fri, 10 May 2019 07:30:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38876)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hP3jp-0001nA-SZ
	for grub-devel@gnu.org; Fri, 10 May 2019 07:30:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34092 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1272185AbfEJLZw (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 10 May 2019 13:25:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 10 May 2019 13:25:51 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@csgraf.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/8] Travis fixes
Message-ID: <20190510112551.4q426zzgdgzifrsy@tomti.i.net-space.pl>
References: <20190502065537.25636-1-agraf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190502065537.25636-1-agraf@csgraf.de>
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
X-List-Received-Date: Fri, 10 May 2019 11:30:56 -0000

On Thu, May 02, 2019 at 08:55:29AM +0200, Alexander Graf wrote:
> This patch set collects a few fixes for Travis CI since the initial
> commit was applied:
>
>   - catch up with the tree
>   - fix targets that need a board specified
>   - make mkimage loop more robust
>   - add QEMU tests for ARM and AArch64 EFI targets
>   - add ARM Thumb mode tests
>   - verify that on demand module and config loading from TFTP works
>
> That way we should hopefully catch even more problems going forward.
>
> v1 -> v2:
>
>   - add ARM Thumb mode tests
>   - verify that on demand module and config loading from TFTP works
>   - use local gnulib (saves ~3m git checkout time)
>
> Alexander Graf (8):
>   travis: Run bootstrap instead of autogen.sh
>   travis: Fix sparc64 test
>   travis: Fix mips QEMU target
>   travis: Fix arm coreboot test and make loop more robus
>   arm coreboot: Use common directory path
>   travis: Add smoke tests for arm and aarch64
>   travis: Add ARM thumb target to tests
>   travis: Test module loading from tftp as well
>
>  .travis.yml    | 45 +++++++++++++++++++++++++++++++++++++--------
>  util/mkimage.c |  4 ++--
>  2 files changed, 39 insertions(+), 10 deletions(-)

Except two patches you can add Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

