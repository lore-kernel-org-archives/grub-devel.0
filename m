Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gzgU2-0006gw-QL
	for mharc-grub-devel@gnu.org; Fri, 01 Mar 2019 06:37:42 -0500
Received: from eggs.gnu.org ([209.51.188.92]:36343)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gzgU0-0006gn-Ln
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:37:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gzgU0-0003nP-1w
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:37:40 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:38573)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gzgTz-0003h6-Mf
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:37:39 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45664 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1271504AbfCALfR (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 1 Mar 2019 12:35:17 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 1 Mar 2019 12:35:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org, 922741-forwarded@bugs.debian.org,
	George Caswell <tetsujin@scope-eye.net>
Subject: Re: [PATCH] util: Detect more I/O errors
Message-ID: <20190301113515.tycov4wywipna7t4@tomti.i.net-space.pl>
References: <155065044692.1778.10181739878482866355.reportbug@frontier>
	<20190227091008.ley2ngnc5lbvr4ox@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190227091008.ley2ngnc5lbvr4ox@riva.ucam.org>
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
X-List-Received-Date: Fri, 01 Mar 2019 11:37:41 -0000

On Wed, Feb 27, 2019 at 09:10:08AM +0000, Colin Watson wrote:
> Many of GRUB's utilities don't check anywhere near all the possible
> write errors.  For example, if grub-install runs out of space when
> copying a file, it won't notice.  There were missing checks for the
> return values of write, fflush, fsync, and close (or the equivalents on
> other OSes), all of which must be checked.
>
> I tried to be consistent with the existing logging practices of the
> various hostdisk implementations, but they weren't entirely consistent
> to start with so I used my judgement.  The result at least looks
> reasonable on GNU/Linux when I provoke a write error:
>
>   Installing for x86_64-efi platform.
>   grub-install: error: cannot copy `/usr/lib/grub/x86_64-efi-signed/grubx64.efi.signed' to `/boot/efi/EFI/debian/grubx64.efi': No space left on device.
>
> There are more missing checks in other utilities, but this should fix
> the most critical ones.
>
> Fixes Debian bug #922741.

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

