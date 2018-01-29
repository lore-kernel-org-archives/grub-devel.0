Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1egCwR-00050i-4o
	for mharc-grub-devel@gnu.org; Mon, 29 Jan 2018 12:09:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60069)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1egCwK-0004zo-4U
	for grub-devel@gnu.org; Mon, 29 Jan 2018 12:09:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1egCwE-0000mZ-5c
	for grub-devel@gnu.org; Mon, 29 Jan 2018 12:09:52 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:52468)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1egCwD-0000ls-QS
	for grub-devel@gnu.org; Mon, 29 Jan 2018 12:09:46 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1825153AbeA2RJk (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 29 Jan 2018 18:09:40 +0100
Date: Mon, 29 Jan 2018 18:09:40 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: pushbx@38.de
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] chainloader: Fix wrong break condition (must be AND not
	OR)
Message-ID: <20180129170940.GE30244@router-fw-old.local.net-space.pl>
References: <1b69cd91-2263-e834-dbba-0af3de3ff0be@38.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1b69cd91-2263-e834-dbba-0af3de3ff0be@38.de>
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
X-List-Received-Date: Mon, 29 Jan 2018 17:09:57 -0000

On Sun, Jan 21, 2018 at 04:02:10PM +0100, C. Masloch wrote:
> The definition of bpb's num_total_sectors_16 and num_total_sectors_32
> is that either the 16-bit field is non-zero and is used (in which case
> eg mkfs.fat sets the 32-bit field to zero), or it is zero and the
> 32-bit field is used. Therefore, a BPB is invalid only if *both*
> fields are zero; having one field as zero and the other as non-zero is
> the case to be expected.

Could you provide reference to the spec which says that?

> This affects all users of grub_chainloader_patch_bpb which are in
> chainloader.c, freedos.c, and ntldr.c

I am happy that you fix that issue but
  https://en.wikipedia.org/wiki/Design_of_the_FAT_file_system#BPB331_OFS_15h
shows that life is more complicated.

Could you take that into account?

> Tested with lDebug booted in qemu via grub2's
> FreeDOS direct loading support, refer to
> https://bitbucket.org/ecm/ldosboot + https://bitbucket.org/ecm/ldebug

Could you put your SOB here?

Daniel

