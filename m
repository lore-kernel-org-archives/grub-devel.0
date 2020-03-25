Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jH9vz-0005hs-DI
	for mharc-grub-devel@gnu.org; Wed, 25 Mar 2020 13:35:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60979)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jH9vw-0005f6-P2
 for grub-devel@gnu.org; Wed, 25 Mar 2020 13:35:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jH9vq-0005Su-QH
 for grub-devel@gnu.org; Wed, 25 Mar 2020 13:35:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34351)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jH9vq-0005QK-Dg
 for grub-devel@gnu.org; Wed, 25 Mar 2020 13:35:10 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55224 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1947506AbgCYRfH (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 25 Mar 2020 18:35:07 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 Mar 2020 18:35:00 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Subject: Re: [PATCH] efi/tpm: Fix memory leak in grub_tpm1/2_log_event()
Message-ID: <20200325173500.ueritvdt4o3qfarz@tomti.i.net-space.pl>
References: <20200323115251.5827-1-tianjia.zhang@linux.alibaba.com>
 <7d92a74c-3ffe-70b1-62f5-3c867cc6ccfe@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7d92a74c-3ffe-70b1-62f5-3c867cc6ccfe@redhat.com>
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
X-List-Received-Date: Wed, 25 Mar 2020 17:35:17 -0000

On Mon, Mar 23, 2020 at 07:22:43PM +0100, Javier Martinez Canillas wrote:
> Hello Tianjia,
>
> On 3/23/20 12:52 PM, Tianjia Zhang wrote:
> > The memory requested for the event is not released here,
> > causing memory leaks. This patch fixes this problem.
> >
> > Signed-off-by: Jia Zhang <zhang.jia@linux.alibaba.com>
> > Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
> > ---
>
> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

