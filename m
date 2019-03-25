Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8PQi-0001gI-6B
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 09:14:20 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55836)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8PQg-0001fS-U6
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:14:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8PQd-0001fJ-Tp
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:14:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56209)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8PQb-0001Xf-Tc
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:14:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59302 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1896541AbfCYNI1 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 25 Mar 2019 14:08:27 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 25 Mar 2019 14:08:25 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>, phcoder@gmail.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] kern/emu/misc.c: Don't include config-util.h when
	running as GRUB_BUILD
Message-ID: <20190325130825.kdcvkugsbq6kysdt@tomti.i.net-space.pl>
References: <CAEaD8JOv8Z26BPLwP2Fmm7hthKaSfhSt2_dMmDywboFs+Pnvsg@mail.gmail.com>
	<20190322235445.sa7gpf2t7okrrxqt@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190322235445.sa7gpf2t7okrrxqt@riva.ucam.org>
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
X-List-Received-Date: Mon, 25 Mar 2019 13:14:19 -0000

On Fri, Mar 22, 2019 at 11:54:45PM +0000, Colin Watson wrote:
> Ah, this explains some strangeness I was seeing.  Thanks.
>
> Reviewed-by: Colin Watson <cjwatson@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

