Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCjOO-00013L-0f
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 08:26:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56418)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jCjOL-00012r-Cw
 for grub-devel@gnu.org; Fri, 13 Mar 2020 08:26:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jCjOK-0001aB-Hd
 for grub-devel@gnu.org; Fri, 13 Mar 2020 08:26:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34836)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jCjOK-0001WD-4Z
 for grub-devel@gnu.org; Fri, 13 Mar 2020 08:26:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46070 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S168261AbgCMM0O (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 13 Mar 2020 13:26:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 13 Mar 2020 13:26:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/2] docs: Document notes on LVM cache booting
Message-ID: <20200313122612.u2qsrnoddr3i65x7@tomti.i.net-space.pl>
References: <20200304064453.20973-1-mchang@suse.com>
 <20200304064453.20973-2-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200304064453.20973-2-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Mar 2020 12:26:18 -0000

On Wed, Mar 04, 2020 at 02:44:53PM +0800, Michael Chang wrote:
> Add notes on LVM cache booting to the GRUB manual to help user understanding
> the outstanding issue and status.
>
> Signed-off-by: Michael Chang <mchang@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

