Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1faj3i-0001dA-28
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2018 10:47:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43819)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1faj3f-0001bo-L8
	for grub-devel@gnu.org; Wed, 04 Jul 2018 10:47:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1faj3d-0007mL-3k
	for grub-devel@gnu.org; Wed, 04 Jul 2018 10:47:03 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:41799)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1faj3c-0007ll-MB
	for grub-devel@gnu.org; Wed, 04 Jul 2018 10:47:01 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1848592AbeGDOqg (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 4 Jul 2018 16:46:36 +0200
Date: Wed, 4 Jul 2018 16:46:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Cao jin <caoj.fnst@cn.fujitsu.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl
Subject: Re: [PATCH] grub-setup: debug message cleanup
Message-ID: <20180704144636.GA24799@router-fw-old.local.net-space.pl>
References: <20180703105113.14637-1-caoj.fnst@cn.fujitsu.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180703105113.14637-1-caoj.fnst@cn.fujitsu.com>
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
X-List-Received-Date: Wed, 04 Jul 2018 14:47:04 -0000

On Tue, Jul 03, 2018 at 06:51:13PM +0800, Cao jin wrote:
> variable "root" is initialized after root device probing, and is null in
> current place, so, drop it.
>
> Signed-off-by: Cao jin <caoj.fnst@cn.fujitsu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply this in a week or so.

Daniel

