Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gAefT-0006fX-Ut
	for mharc-grub-devel@gnu.org; Thu, 11 Oct 2018 13:22:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38961)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gAefR-0006d1-Ub
	for grub-devel@gnu.org; Thu, 11 Oct 2018 13:22:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gAefK-0003Y5-L7
	for grub-devel@gnu.org; Thu, 11 Oct 2018 13:22:32 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:55254)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gAefK-0003WS-86
	for grub-devel@gnu.org; Thu, 11 Oct 2018 13:22:26 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1869268AbeJKRWT (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 11 Oct 2018 19:22:19 +0200
Date: Thu, 11 Oct 2018 19:22:19 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nick Terrell <terrelln@fb.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>, Kernel Team <Kernel-team@fb.com>,
	David Sterba <dsterba@suse.cz>,
	"linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
Subject: Re: [PATCH v3 0/2] btrfs: Add zstd support to grub btrfs
Message-ID: <20181011172219.GD30679@router-fw-old.i.net-space.pl>
References: <20181009232137.1941290-1-terrelln@fb.com>
	<c00853f9-bc05-fe91-4e58-bf77f3da8583@molgen.mpg.de>
	<C0415AB7-FD1E-4026-8AEF-02B3F7FEABC5@fb.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <C0415AB7-FD1E-4026-8AEF-02B3F7FEABC5@fb.com>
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
X-List-Received-Date: Thu, 11 Oct 2018 17:22:34 -0000

On Wed, Oct 10, 2018 at 08:28:27PM +0000, Nick Terrell wrote:
> > On Oct 10, 2018, at 12:34 AM, Paul Menzel <pmenzel@molgen.mpg.de> wrote:
> >
> > Sorry for being ignorant, but you explain, why the library needs to be imported and it is not enough to use that library as an external dependency?
> >
> > Importing the library means, it has to be maintained in the GRUB repository, which will result in some maintenance burden.
>
> I've imported zstd because thats the way the rest of the decompressors are imported.
>
> We could potentially use libzstd as an external dependency, since its only dependency is libc
> and GRUB provides the definitions of the libc functions that zstd needs to decompress
> (memcpy, and memmove). Theres some other stuff in the library that requires libc functionality
> that GRUB doesn't provide, but that isn't used during decompression. We strip those files
> out in the import.
>
> Let me know if you want me to switch to an external dependency.

I do not think it is possible. Or it can be at least difficult. Even if
it is possible it would require a major rework of GRUB build machine.
So, even if current solution is not perfect I would like to stick to it.
And zstd library integration is not very difficult. So, I do not think
it will add a lot of burden in the future.

Daniel

