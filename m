Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8kP2-0000T6-Kc
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 07:38:00 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50881)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kP0-0000Rt-3r
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:37:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kOy-00010L-K0
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:37:58 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58299)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8kOy-0000xW-7X
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:37:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60548 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1895490AbfCZLhw (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 26 Mar 2019 12:37:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 26 Mar 2019 12:37:50 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: grub-devel@gnu.org, Eric Snowberg <eric.snowberg@oracle.com>
Subject: Re: [PATCH, v6] ieee1275: Include a.out header in assembly of
	sparc64 boot loader
Message-ID: <20190326113750.h372nora7wtksrai@tomti.i.net-space.pl>
References: <20190326094715.17586-1-glaubitz@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190326094715.17586-1-glaubitz@physik.fu-berlin.de>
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
X-List-Received-Date: Tue, 26 Mar 2019 11:37:59 -0000

On Tue, Mar 26, 2019 at 10:47:16AM +0100, John Paul Adrian Glaubitz wrote:
> Recent versions of binutils dropped support for the a.out and COFF
> formats on sparc64 targets. Since the boot loader on sparc64 is
> supposed to be an a.out binary and the a.out header entries are
> rather simple to calculate in our case, we just write the header
> ourselves instead of relying on external tools to do that.
>
> Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Eric, could you test this patch again and provide your RB and Tested-by:?

Daniel

