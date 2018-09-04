Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fx7lq-0004Z8-Qh
	for mharc-grub-devel@gnu.org; Tue, 04 Sep 2018 05:37:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52675)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fx7lo-0004Qa-Bz
	for grub-devel@gnu.org; Tue, 04 Sep 2018 05:37:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fx7lk-0006fF-3V
	for grub-devel@gnu.org; Tue, 04 Sep 2018 05:37:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42655)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fx7lj-0006eF-M9
	for grub-devel@gnu.org; Tue, 04 Sep 2018 05:37:08 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1864875AbeIDJgw (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 4 Sep 2018 11:36:52 +0200
Date: Tue, 4 Sep 2018 11:36:52 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Cao jin <caoj.fnst@cn.fujitsu.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl
Subject: Re: [PATCH] linux16 module: code cleanup
Message-ID: <20180904093652.GA3271@router-fw-old.i.net-space.pl>
References: <20180807065753.3956-1-caoj.fnst@cn.fujitsu.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180807065753.3956-1-caoj.fnst@cn.fujitsu.com>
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
X-List-Received-Date: Tue, 04 Sep 2018 09:37:13 -0000

On Tue, Aug 07, 2018 at 02:57:53PM +0800, Cao jin wrote:
> 1. move relocator related code more close to each other
> 2. use variable "len" since it has correct assignment, and keep coding
> style with upper code
>
> Signed-off-by: Cao jin <caoj.fnst@cn.fujitsu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

