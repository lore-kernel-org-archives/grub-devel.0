Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h6aA1-0005T0-F2
	for mharc-grub-devel@gnu.org; Wed, 20 Mar 2019 08:17:36 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58267)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h6a9z-0005Jh-5m
	for grub-devel@gnu.org; Wed, 20 Mar 2019 08:17:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h6Zzw-0004Gr-0n
	for grub-devel@gnu.org; Wed, 20 Mar 2019 08:07:08 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:46969)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h6Zzs-00044t-20
	for grub-devel@gnu.org; Wed, 20 Mar 2019 08:07:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51856 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1899037AbfCTMG5 (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 20 Mar 2019 13:06:57 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 20 Mar 2019 13:06:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org, "Hao, Xudong" <xudong.hao@intel.com>,
	"Chen, Farrah" <farrah.chen@intel.com>
Subject: Re: [PATCH] Flesh out posix_wrap/limits.h a little more
Message-ID: <20190320120653.qriieje2itt5feuv@tomti.i.net-space.pl>
References: <20190319102601.tulz4cwnwyrvoy4s@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190319102601.tulz4cwnwyrvoy4s@riva.ucam.org>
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
X-List-Received-Date: Wed, 20 Mar 2019 12:17:32 -0000

On Tue, Mar 19, 2019 at 10:26:18AM +0000, Colin Watson wrote:
> In addition to what was already there, Gnulib's <intprops.h> needs
> SCHAR_MIN, SCHAR_MAX, SHRT_MIN, INT_MIN, LONG_MIN, and LONG_MAX.  Fixes
> build on CentOS 7.
>
> Reported-by: "Chen, Farrah" <farrah.chen@intel.com>
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Patch have been pushed. Thank you for fixing that.

Daniel

