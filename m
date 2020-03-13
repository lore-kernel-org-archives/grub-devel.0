Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCjl4-0004TX-5h
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 08:49:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53268)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jCjl1-0004TM-Sn
 for grub-devel@gnu.org; Fri, 13 Mar 2020 08:49:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jCjl1-00079d-1R
 for grub-devel@gnu.org; Fri, 13 Mar 2020 08:49:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34905)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jCjl0-00076C-NS
 for grub-devel@gnu.org; Fri, 13 Mar 2020 08:49:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46114 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1946204AbgCMMti (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 13 Mar 2020 13:49:38 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 13 Mar 2020 13:49:35 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Leif Lindholm <leif@nuviainc.com>,
 agraf@csgraf.de, pjones@redhat.com, mjg59@google.com,
 phcoder@gmail.com, Milan Broz <gmazyland@gmail.com>
Subject: Re: [PATCH v3 2/5] types.h: add UINT-related macros needed for Argon2
Message-ID: <20200313124935.tdsqauqthh3m5twg@tomti.i.net-space.pl>
References: <cover.1583866610.git.ps@pks.im>
 <724713a8b7e33b8ea3869888c9f1651d1c5dbb9d.1583866610.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <724713a8b7e33b8ea3869888c9f1651d1c5dbb9d.1583866610.git.ps@pks.im>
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
X-List-Received-Date: Fri, 13 Mar 2020 12:49:44 -0000

On Tue, Mar 10, 2020 at 07:58:29PM +0100, Patrick Steinhardt wrote:
> For the upcoming import of the Argon2 library, we need the macros
> GRUB_UINT32_MAX, GRUB_UINT32_C and GRUB_UINT64_C. Add them as a
> preparatory step.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

