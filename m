Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g3Psz-0001Ls-3W
	for mharc-grub-devel@gnu.org; Fri, 21 Sep 2018 14:10:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40453)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g3Psx-0001Ks-6y
	for grub-devel@gnu.org; Fri, 21 Sep 2018 14:10:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g3Psu-0005AF-Cs
	for grub-devel@gnu.org; Fri, 21 Sep 2018 14:10:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:47312)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g3Pst-000598-QM
	for grub-devel@gnu.org; Fri, 21 Sep 2018 14:10:32 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1870757AbeIUSK0 (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 21 Sep 2018 20:10:26 +0200
Date: Fri, 21 Sep 2018 20:10:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: terrelln@fb.com
Cc: grub-devel@gnu.org, kernel-team@fb.com,
	David Sterba <dsterba@suse.cz>, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 1/3] btrfs: Import kernel zstd
Message-ID: <20180921181025.GB29978@router-fw-old.i.net-space.pl>
References: <20180828013654.1627080-1-terrelln@fb.com>
	<20180828013654.1627080-2-terrelln@fb.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180828013654.1627080-2-terrelln@fb.com>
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
X-List-Received-Date: Fri, 21 Sep 2018 18:10:36 -0000

On Mon, Aug 27, 2018 at 06:36:52PM -0700, Nick Terrell wrote:
> Import xxhash and zstd from the upstream kernel as-is. This will not
> compile. The next patch in the series contains all the changes needed to
> make zstd compile in grub. Only the files needed for decompression are
> imported from zstd.
>
> The files are copied from these locations:
> include/linux/{xxhash,zstd}.h
> lib/xxhash.c
> lib/zstd/

First of all, may I ask you to import zstd from original repository
(https://github.com/facebook/zstd) instead of Linux kernel?

Please do not forget to give a commit id and name of the latest patch
in it. If they have stable releases please use the latest one.

Daniel

