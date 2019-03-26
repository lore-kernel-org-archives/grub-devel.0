Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8kex-0003Ip-Bq
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 07:54:27 -0400
Received: from eggs.gnu.org ([209.51.188.92]:52827)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kev-0003Bv-51
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:54:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kZJ-00062R-O3
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:48:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58350)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8kZJ-00062F-B8
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:48:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60570 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1900921AbfCZLs0 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 26 Mar 2019 12:48:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 26 Mar 2019 12:48:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org, Steve McIntyre <93sam@debian.org>,
	Matthew Garrett <matthewgarrett@google.com>
Subject: Re: [PATCH v3 1/2] Add %X to grub_vsnprintf_real and friends
Message-ID: <20190326114824.ewl37o55lhu7ly4q@tomti.i.net-space.pl>
References: <20190323134146.cg5qptgyyhdemm74@riva.ucam.org>
	<20190323134208.4mgomlrrdthjcsvn@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190323134208.4mgomlrrdthjcsvn@riva.ucam.org>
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
X-List-Received-Date: Tue, 26 Mar 2019 11:54:26 -0000

On Sat, Mar 23, 2019 at 01:42:08PM +0000, Colin Watson wrote:
> This is needed for UEFI Boot* variables, which the standard says are
> named using upper-case hexadecimal.
>
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

