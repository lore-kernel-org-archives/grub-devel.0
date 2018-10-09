Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g9xVq-00059M-NF
	for mharc-grub-devel@gnu.org; Tue, 09 Oct 2018 15:17:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54809)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g9xVo-00058e-Jo
	for grub-devel@gnu.org; Tue, 09 Oct 2018 15:17:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g9xVl-0007o9-IR
	for grub-devel@gnu.org; Tue, 09 Oct 2018 15:17:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52033)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g9xVl-0007lA-5t
	for grub-devel@gnu.org; Tue, 09 Oct 2018 15:17:41 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1874694AbeJISkM (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 9 Oct 2018 20:40:12 +0200
Date: Tue, 9 Oct 2018 20:40:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nick Terrell <terrelln@fb.com>
Cc: David Sterba <dsterba@suse.cz>, kernel-team@fb.com,
	linux-btrfs@vger.kernel.org, grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2 1/2] Import upstream zstd-1.3.6
Message-ID: <20181009184012.GE11162@router-fw-old.i.net-space.pl>
References: <20181008230621.2185884-1-terrelln@fb.com>
	<20181008230621.2185884-2-terrelln@fb.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181008230621.2185884-2-terrelln@fb.com>
User-Agent: Mutt/1.3.28i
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
X-List-Received-Date: Tue, 09 Oct 2018 19:17:45 -0000

On Mon, Oct 08, 2018 at 04:06:20PM -0700, Nick Terrell wrote:
> Import zstd-1.3.6 from upstream [1]. Only the files need for decompression
> are imported.
>
> I used the latest zstd release, which includes patches [2] to build cleanly
> in GRUB.
>
> Upstream zstd commit hash: 4fa456d7f12f8b27bd3b2f5dfd4f46898cb31c24
> Upstream zstd commit name: Merge pull request #1354 from facebook/dev
>
> I've included the script used to import zstd-1.3.6 below.
>
> [1] https://github.com/facebook/zstd/releases/tag/v1.3.6
> [2] https://github.com/facebook/zstd/pull/1344
>
> ---
> #!/bin/sh

It seems to me that "-e" is missing here. Now you will see "SUCCESS!"
even if an error occurs.

> curl -L -O https://github.com/facebook/zstd/releases/download/v1.3.6/zstd-1.3.6.tar.gz
> curl -L -O https://github.com/facebook/zstd/releases/download/v1.3.6/zstd-1.3.6.tar.gz.sha256
> sha256sum --check zstd-1.3.6.tar.gz.sha256
> tar xzf zstd-1.3.6.tar.gz
>
> SRC_LIB="zstd-1.3.6/lib"
> DST_LIB="grub-core/lib/zstd"
> rm -rf $DST_LIB
> mkdir -p $DST_LIB
> cp $SRC_LIB/zstd.h $DST_LIB/
> cp $SRC_LIB/common/*.[hc] $DST_LIB/
> cp $SRC_LIB/decompress/*.[hc] $DST_LIB/
> rm $DST_LIB/{pool.[hc],threading.[hc]}
> rm -rf zstd-1.3.6*
> echo SUCCESS!
> ---
>
> Signed-off-by: Nick Terrell <terrelln@fb.com>
> ---
> v1 -> v2:
> - Switch to upstream zstd-1.3.6 rather than using the kernel zstd.
>
>  grub-core/lib/zstd/bitstream.h       |  458 ++++
>  grub-core/lib/zstd/compiler.h        |  133 ++
>  grub-core/lib/zstd/cpu.h             |  215 ++
>  grub-core/lib/zstd/debug.c           |   44 +
>  grub-core/lib/zstd/debug.h           |  123 +
>  grub-core/lib/zstd/entropy_common.c  |  236 ++
>  grub-core/lib/zstd/error_private.c   |   48 +
>  grub-core/lib/zstd/error_private.h   |   76 +
>  grub-core/lib/zstd/fse.h             |  708 ++++++
>  grub-core/lib/zstd/fse_decompress.c  |  309 +++
>  grub-core/lib/zstd/huf.h             |  334 +++
>  grub-core/lib/zstd/huf_decompress.c  | 1096 +++++++++
>  grub-core/lib/zstd/mem.h             |  374 ++++
>  grub-core/lib/zstd/up                |    1 +

I do not think that we need this file.

Otherwise LGTM.

Daniel

