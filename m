Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jABpG-0000HJ-38
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 07:11:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38077)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jABpD-0000G6-QM
 for grub-devel@gnu.org; Fri, 06 Mar 2020 07:11:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jABpC-0000xF-Th
 for grub-devel@gnu.org; Fri, 06 Mar 2020 07:11:31 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:50079)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jABpC-0000w7-Hj
 for grub-devel@gnu.org; Fri, 06 Mar 2020 07:11:30 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58814 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1945239AbgCFMC3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 6 Mar 2020 13:02:29 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 6 Mar 2020 13:02:26 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: David Michael <fedora.dm0@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/2] exfat: Save the matching directory entry when
 iterating
Message-ID: <20200306120226.5dl2bzguqxwvo4vc@tomti.i.net-space.pl>
References: <87v9nl8bw9.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87v9nl8bw9.fsf@gmail.com>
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
X-List-Received-Date: Fri, 06 Mar 2020 12:11:32 -0000

On Tue, Mar 03, 2020 at 02:40:54PM -0500, David Michael wrote:
> This provides the node's attributes outside the search function.
>
> Signed-off-by: David Michael <fedora.dm0@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

...except one nit...

> ---
>
> I had to copy an extra struct to support exfat mtimes, so I put it in a
> separate patch for readability.

Next time please add explanation why, like above one, to the proper
commit message. This time I will move it for you.

Daniel

