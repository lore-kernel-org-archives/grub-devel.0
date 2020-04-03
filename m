Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKOmU-0007cJ-QU
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 12:02:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60497)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jKOmR-0007Xx-SX
 for grub-devel@gnu.org; Fri, 03 Apr 2020 12:02:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jKOmQ-00014b-S4
 for grub-devel@gnu.org; Fri, 03 Apr 2020 12:02:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49782)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jKOmQ-00010O-HH
 for grub-devel@gnu.org; Fri, 03 Apr 2020 12:02:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45884 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1948618AbgDCQCo (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 3 Apr 2020 18:02:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 3 Apr 2020 18:02:41 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCHv2][ 1/6] cryptodisk: luks: unify grub_cryptodisk_dev
 function names
Message-ID: <20200403160241.k7y363dgnsecjb74@tomti.i.net-space.pl>
References: <20200317075740.5430-1-GNUtoo@cyberdimension.org>
 <20200317091002.58d716a1@primarylaptop.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200317091002.58d716a1@primarylaptop.localdomain>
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
X-List-Received-Date: Fri, 03 Apr 2020 16:02:53 -0000

On Tue, Mar 17, 2020 at 09:10:02AM +0100, Denis 'GNUtoo' Carikli wrote:
> I'm sorry to have taken so long.
>
> I ended up being sidetracked with other functionalities I wanted to add
> as well along the way, which I'll probably address another time.

No problem...

> I also forgot to use --compose for sending the patches.
>
> As for the changes between the V1 and this one, beside addressing the
> comments the main changes are that:
> - I've split the patch set between the generic part and the backend
>   specific part (like luks1).
> - I've renamed the GRUB_FILE_TYPE to match the fact that the file type
>   could also be used in geli if it's implemented there.
> - I've also added two tiny patches to unify function names as it makes
>   the code easier to read afterward.

Sorry, this is not 2.06 material for me. However, I am happy to take it
after the release.

Patrick, could you take closer look at the patchset in the mean time?

Daniel

