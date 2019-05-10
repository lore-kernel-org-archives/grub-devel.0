Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP2pu-0000xS-M9
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 06:33:06 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57530)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP2ps-0000wu-5J
	for grub-devel@gnu.org; Fri, 10 May 2019 06:33:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP2pr-0005Do-B1
	for grub-devel@gnu.org; Fri, 10 May 2019 06:33:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38747)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hP2pq-0005Ci-Vn
	for grub-devel@gnu.org; Fri, 10 May 2019 06:33:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34030 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1895378AbfEJKdA (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 10 May 2019 12:33:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 10 May 2019 12:32:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Jacob Kroon <jacob.kroon@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] probe: Support probing for GPT partition uuid with -q
Message-ID: <20190510103258.4fxls7xn5rvnemxt@tomti.i.net-space.pl>
References: <20190508065140.27635-1-jacob.kroon@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190508065140.27635-1-jacob.kroon@gmail.com>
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
X-List-Received-Date: Fri, 10 May 2019 10:33:05 -0000

On Wed, May 08, 2019 at 08:51:40AM +0200, Jacob Kroon wrote:
> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
> ---
>  grub-core/commands/probe.c | 32 ++++++++++++++++++++++++++++++++
>  1 file changed, 32 insertions(+)

Could you explain in the commit message why this patch is needed?

Daniel

