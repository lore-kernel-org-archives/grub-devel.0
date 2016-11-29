Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBe3E-0005Q9-0s
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2016 03:46:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33559)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cBe3C-0005Q2-6c
	for grub-devel@gnu.org; Tue, 29 Nov 2016 03:46:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cBe39-0006Fc-L1
	for grub-devel@gnu.org; Tue, 29 Nov 2016 03:46:06 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:35905)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cBe39-0006El-9S
	for grub-devel@gnu.org; Tue, 29 Nov 2016 03:46:03 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1678545AbcK2Ipy (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 29 Nov 2016 09:45:54 +0100
Date: Tue, 29 Nov 2016 09:45:54 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: arvidjaar@gmail.com, grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, xen-devel@lists.xenproject.org,
	jgross@suse.com, eric.snowberg@oracle.com,
	andrew.cooper3@citrix.com, seth.goldberg@oracle.com, phcoder@gmail.com
Subject: Re: [MULTIBOOT2 DOC PATCH v2 01/11] multiboot2: Rename Multiboot to
	Multiboot2
Message-ID: <20161129084554.GB1485@router-fw-old.local.net-space.pl>
References: <1480020010-18421-1-git-send-email-daniel.kiper@oracle.com>
	<1480020010-18421-2-git-send-email-daniel.kiper@oracle.com>
	<f8d18ebf-7244-b51b-bdd3-cbc1ce100508@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f8d18ebf-7244-b51b-bdd3-cbc1ce100508@gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Tue, 29 Nov 2016 08:46:07 -0000

On Mon, Nov 28, 2016 at 09:06:32PM +0300, Andrei Borzenkov wrote:
> 24.11.2016 23:40, Daniel Kiper ?????:
> > Multiboot2 is proper name of the boot protocol. Multiboot is name of older boot
> > protocol. So, rename Multiboot to Multiboot2 to not confuse the reader.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  doc/multiboot.texi |  112 ++++++++++++++++++++++++++--------------------------
>
> What about file name itself? It makes it impossible for multiboot and
> multiboot2 documentation to coexist (or forces every downstream to
> rename it anyway).

I thought about that but decided to not do that as a part of this series.
I would like to remove worst warts and add description of new features
available in GRUB here. No more no less. However, longterm goal (after
2.02 release) is wider spec cleanup and merge with master (currently
Multiboot and Multiboot2 spec exists in separate branches which makes
visibility/availability/maintenance/etc. more difficult). Then I am going
to rename most of the files to multiboot2 and do other needed things.

Daniel

