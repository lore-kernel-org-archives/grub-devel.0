Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gOqMN-0001SU-Lp
	for mharc-grub-devel@gnu.org; Mon, 19 Nov 2018 15:41:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48935)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gOqMM-0001SD-4l
	for grub-devel@gnu.org; Mon, 19 Nov 2018 15:41:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gOqMJ-0007hm-0W
	for grub-devel@gnu.org; Mon, 19 Nov 2018 15:41:30 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49976)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gOqMI-0007gh-Jx
	for grub-devel@gnu.org; Mon, 19 Nov 2018 15:41:26 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55224 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1872332AbeKSUeQ (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 19 Nov 2018 21:34:16 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 19 Nov 2018 21:34:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nick Terrell <terrelln@fb.com>
Cc: David Sterba <dsterba@suse.cz>, kernel-team@fb.com,
	linux-btrfs@vger.kernel.org, grub-devel@gnu.org
Subject: Re: [PATCH v7 0/2] btrfs: Add zstd support to grub btrfs
Message-ID: <20181119203412.rsd2wbx7nc7enpax@tomti.i.net-space.pl>
References: <20181119192008.3496427-1-terrelln@fb.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181119192008.3496427-1-terrelln@fb.com>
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
X-List-Received-Date: Mon, 19 Nov 2018 20:41:30 -0000

On Mon, Nov 19, 2018 at 11:20:06AM -0800, Nick Terrell wrote:
> Hi all,
>
> This patch set imports the upstream zstd library, adds zstd support to the
> btrfs module, and adds a test case. I've also tested the patch set by storing
> my boot partition in btrfs with and without zstd compression and rebooting.

LGTM. I will apply both patches in a week or so.

Thank you for doing the work.

Daniel

