Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eyznr-0007MW-JC
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2018 08:58:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32859)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eyznp-0007MJ-Qd
	for grub-devel@gnu.org; Thu, 22 Mar 2018 08:58:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eyznl-0006xz-Vo
	for grub-devel@gnu.org; Thu, 22 Mar 2018 08:58:45 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:56065)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1eyznl-0006xI-Ju
	for grub-devel@gnu.org; Thu, 22 Mar 2018 08:58:41 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1833246AbeCVM6h (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 22 Mar 2018 13:58:37 +0100
Date: Thu, 22 Mar 2018 13:58:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: nvinson234@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [GRUB PARTUUID PATCH V6 1/4] Centralize guid prints
Message-ID: <20180322125837.GB7226@router-fw-old.local.net-space.pl>
References: <cover.1521398887.git.nvinson234@gmail.com>
	<16cae1be2fd9078738bbb7bf0ace0e82a0895453.1521398887.git.nvinson234@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <16cae1be2fd9078738bbb7bf0ace0e82a0895453.1521398887.git.nvinson234@gmail.com>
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
X-List-Received-Date: Thu, 22 Mar 2018 12:58:47 -0000

On Sun, Mar 18, 2018 at 12:06:00PM -0700, Nicholas Vinson wrote:
> Define print_gpt_guid(), so there is a central function for printing
> GUID strings.  This change is a precursor for later patches which rely
> on this logic.
>
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

