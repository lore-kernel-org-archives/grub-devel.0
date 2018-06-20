Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fVaMF-0007L5-Vl
	for mharc-grub-devel@gnu.org; Wed, 20 Jun 2018 06:29:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37515)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fVaMC-0007JC-Um
	for grub-devel@gnu.org; Wed, 20 Jun 2018 06:28:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fVaM8-00035C-0q
	for grub-devel@gnu.org; Wed, 20 Jun 2018 06:28:56 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:33545)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fVaM7-00033H-IY
	for grub-devel@gnu.org; Wed, 20 Jun 2018 06:28:51 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1845454AbeFTK2q (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 20 Jun 2018 12:28:46 +0200
Date: Wed, 20 Jun 2018 12:28:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: alexander.boettcher@genode-labs.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4] mbi: use per segment a separate relocator chunk
Message-ID: <20180620102846.GB4455@router-fw-old.local.net-space.pl>
References: <586325ce-6906-0c85-4f9d-5aac41531575@genode-labs.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <586325ce-6906-0c85-4f9d-5aac41531575@genode-labs.com>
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
X-List-Received-Date: Wed, 20 Jun 2018 10:28:58 -0000

On Thu, Jun 14, 2018 at 08:29:14PM +0200, Alexander Boettcher wrote:
> Instead of setting up a all comprising relocator chunk for all segments,
> use per segment a separate relocator chunk.
>
> Currently, if the ELF is non-relocatable, a single relocator chunk will
> comprise memory (between the segments) which gets overridden by the relst()
> invocation of the movers code in grub_relocator16/32/64_boot().
>
> The overridden memory may contain reserved ranges like VGA memory or ACPI
> tables, which may lead to crashes or at least to strange boot behaviour.
>
> Signed-off-by: Alexander Boettcher <alexander.boettcher@genode-labs.com>

LGTM. If there are no objections I will apply this patch by the end of this week.

Thank you for doing the work.

Daniel

