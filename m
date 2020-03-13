Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jClGt-0007xr-Ex
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 10:26:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49472)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jClGr-0007uI-7g
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:26:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jClGq-00020q-AE
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:26:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35080)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jClGp-0001l6-UX
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:26:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46282 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S187421AbgCMO0g (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 13 Mar 2020 15:26:36 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 13 Mar 2020 15:26:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: grub-devel@gnu.org, phcoder@gmail.com
Subject: Re: avoiding quotes in kernel cmdline
Message-ID: <20200313142633.nm2iggabojsledf2@tomti.i.net-space.pl>
References: <20200313120250.7d0eb886.olaf@aepfle.de>
 <20200313115932.4dgu3plhwdovmy7r@tomti.i.net-space.pl>
 <20200313133212.0671603c.olaf@aepfle.de>
 <20200313140757.jsdm4c66ag6pozir@tomti.i.net-space.pl>
 <20200313152008.52bd938c.olaf@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200313152008.52bd938c.olaf@aepfle.de>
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
X-List-Received-Date: Fri, 13 Mar 2020 14:26:42 -0000

On Fri, Mar 13, 2020 at 03:20:08PM +0100, Olaf Hering wrote:
> Am Fri, 13 Mar 2020 15:07:57 +0100
> schrieb Daniel Kiper <dkiper@net-space.pl>:
>
> >  Anyway, could you check what is going on and prepare a patch if needed?
>
> Sure I can wipe the offending lines from grub_create_loader_cmdline().
> The question is rather what the purpose of the new code added in
> 25953e10553dad2e378541a68686fc094603ec54 is.

Adding Vladimir. There is a chance that he knows why it was added...

Daniel

