Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h96rM-0003wW-4U
	for mharc-grub-devel@gnu.org; Wed, 27 Mar 2019 07:36:44 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58820)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h96rK-0003wM-Dh
	for grub-devel@gnu.org; Wed, 27 Mar 2019 07:36:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h96rJ-0003IT-9w
	for grub-devel@gnu.org; Wed, 27 Mar 2019 07:36:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60521)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h96rI-0003Hp-NZ
	for grub-devel@gnu.org; Wed, 27 Mar 2019 07:36:41 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34024 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1900959AbfC0Lgj (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 27 Mar 2019 12:36:39 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 27 Mar 2019 12:36:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH, v6] ieee1275: Include a.out header in assembly of
	sparc64 boot loader
Message-ID: <20190327113637.t6k2ercs2z4wkhme@tomti.i.net-space.pl>
References: <20190326094715.17586-1-glaubitz@physik.fu-berlin.de>
	<51E5FE1B-006E-4EC9-AF4E-2C3013E1E243@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <51E5FE1B-006E-4EC9-AF4E-2C3013E1E243@oracle.com>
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
X-List-Received-Date: Wed, 27 Mar 2019 11:36:43 -0000

On Tue, Mar 26, 2019 at 09:45:02AM -0600, Eric Snowberg wrote:
> > On Mar 26, 2019, at 3:47 AM, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:
> > Recent versions of binutils dropped support for the a.out and COFF
> > formats on sparc64 targets. Since the boot loader on sparc64 is
> > supposed to be an a.out binary and the a.out header entries are
> > rather simple to calculate in our case, we just write the header
> > ourselves instead of relying on external tools to do that.
> >
> > Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
>
> Reviewed-by: Eric Snowberg <eric.snowberg@oracle.com>

John, Eric, thank you for doing the work. If there are no objections
I will push it tomorrow.

Daniel

