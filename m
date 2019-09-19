Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAtDL-0005sG-9W
	for mharc-grub-devel@gnu.org; Thu, 19 Sep 2019 05:59:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48574)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iAtDI-0005pq-Gg
 for grub-devel@gnu.org; Thu, 19 Sep 2019 05:59:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iAtDH-0003vp-F2
 for grub-devel@gnu.org; Thu, 19 Sep 2019 05:59:00 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39991)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iAtDH-0003uC-40
 for grub-devel@gnu.org; Thu, 19 Sep 2019 05:58:59 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52874 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1925109AbfISJ6t (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 19 Sep 2019 11:58:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 19 Sep 2019 11:58:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Andreas Schwab <schwab@suse.de>
Cc: agraf@csgraf.de, eric.snowberg@oracle.com, grub-devel@gnu.org
Subject: Re: [PATCH v2] riscv64-emu: add __clzdi2 symbol
Message-ID: <20190919095845.krc2p7gt6s2m3jxv@tomti.i.net-space.pl>
References: <mvmk1ahsl66.fsf@suse.de>
 <20190918182326.q65de75r6ucy5hca@tomti.i.net-space.pl>
 <mvmpnjwohuv.fsf_-_@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <mvmpnjwohuv.fsf_-_@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Thu, 19 Sep 2019 09:59:01 -0000

On Thu, Sep 19, 2019 at 09:39:04AM +0200, Andreas Schwab wrote:
> This is needed for the zstd module.
>
> Signed-off-by: Andreas Schwab <schwab@suse.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

