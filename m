Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gOlDc-0005Is-BN
	for mharc-grub-devel@gnu.org; Mon, 19 Nov 2018 10:12:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59248)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gOlDV-0005GP-GG
	for grub-devel@gnu.org; Mon, 19 Nov 2018 10:12:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gOlDR-0004aV-RO
	for grub-devel@gnu.org; Mon, 19 Nov 2018 10:12:01 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49445)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gOlDQ-0004ZI-0k
	for grub-devel@gnu.org; Mon, 19 Nov 2018 10:11:57 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55096 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1798336AbeKSPJR (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 19 Nov 2018 16:09:17 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 19 Nov 2018 16:09:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nick Terrell <terrelln@fb.com>
Cc: David Sterba <dsterba@suse.cz>, kernel-team@fb.com,
	linux-btrfs@vger.kernel.org, grub-devel@gnu.org
Subject: Re: [PATCH v6 2/2] btrfs: Add zstd support to grub btrfs
Message-ID: <20181119150915.ktbaun6pu5uswgic@tomti.i.net-space.pl>
References: <20181115223603.3806542-1-terrelln@fb.com>
	<20181115223603.3806542-3-terrelln@fb.com>
	<20181119142251.xo3xmkbbpr6l22xu@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181119142251.xo3xmkbbpr6l22xu@tomti.i.net-space.pl>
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
X-List-Received-Date: Mon, 19 Nov 2018 15:12:07 -0000

On Mon, Nov 19, 2018 at 03:22:51PM +0100, Daniel Kiper wrote:
> On Thu, Nov 15, 2018 at 02:36:03PM -0800, Nick Terrell wrote:
> > - Adds zstd support to the btrfs module.
> > - Adds a test case for btrfs zstd support.
> > - Changes top_srcdir to srcdir in the btrfs module's lzo include
> >   following comments from Daniel Kiper about the zstd include.
> >
> > Tested on Ubuntu-18.04 with a btrfs /boot partition with and without zstd
> > compression. A test case was also added to the test suite that fails before
> > the patch, and passes after.
> >
> > Signed-off-by: Nick Terrell <terrelln@fb.com>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> If there are no objections I will apply this patch series in a week or so.

Errr... I have just realized that there are two many spaces just at the
beginning of most lines. There should be 2 instead of 4. Please take
a look at currently existing functions. Anyway, I can fix this before
committing. However, if you could repost whole patch series that would
be much easier for me.

Daniel

