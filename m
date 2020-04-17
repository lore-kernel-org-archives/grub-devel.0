Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jPRRi-0007Ep-Ij
	for mharc-grub-devel@gnu.org; Fri, 17 Apr 2020 09:54:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39716)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jPRRg-0007Ej-Ow
 for grub-devel@gnu.org; Fri, 17 Apr 2020 09:54:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jPRRf-00026j-Oe
 for grub-devel@gnu.org; Fri, 17 Apr 2020 09:54:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:45289)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jPRRf-000229-DU
 for grub-devel@gnu.org; Fri, 17 Apr 2020 09:54:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34352 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S167166AbgDQNyJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 17 Apr 2020 15:54:09 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 17 Apr 2020 15:54:04 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/2] Improve LUKS2 error reporting
Message-ID: <20200417135404.ipeldmdctdsoyany@tomti.i.net-space.pl>
References: <af9432230fb85ee7c3b12b6115f860eaa1b16485.1587032245.git.ps@pks.im>
 <cover.1587057064.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1587057064.git.ps@pks.im>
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
X-List-Received-Date: Fri, 17 Apr 2020 13:54:17 -0000

On Thu, Apr 16, 2020 at 07:15:06PM +0200, Patrick Steinhardt wrote:
> Hi,
>
> this is the second version of my patch that has the aim of improving
> error reporting for LUKS2 in case decryption of the disk fails. There's
> no functional changes, but I've split up the single patch into two as
> proposed by Daniel.
>
> @Daniel: Note that I've added your Reviewed-by to the second patch, but
> not to the first one as it's message is completely new.

LGTM, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> for both...

Thanks,

Daniel

