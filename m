Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dakEE-000708-D0
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2017 10:57:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55884)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dakEC-0006yg-11
	for grub-devel@gnu.org; Thu, 27 Jul 2017 10:57:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dakE8-000815-5o
	for grub-devel@gnu.org; Thu, 27 Jul 2017 10:57:28 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:45389)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dakE7-0007zk-PE
	for grub-devel@gnu.org; Thu, 27 Jul 2017 10:57:24 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1799322AbdG0O5W (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 27 Jul 2017 16:57:22 +0200
Date: Thu, 27 Jul 2017 16:57:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: leif.lindholm@linaro.org, grub-devel@gnu.org
Cc: ard.biesheuvel@linaro.org, lersek@redhat.com, agraf@suse.de,
	kraxel@redhat.com
Subject: Re: [PATCH 4/7] arm64: make efi linux loader more generic
Message-ID: <20170727145722.GF25491@router-fw-old.local.net-space.pl>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-5-leif.lindholm@linaro.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170612145341.3351-5-leif.lindholm@linaro.org>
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
X-List-Received-Date: Thu, 27 Jul 2017 14:57:28 -0000

On Mon, Jun 12, 2017 at 03:53:38PM +0100, Leif Lindholm wrote:
> In order to enable reuse of the arm64 efi linux loader for arm,
> change a few function names and macros. Add a global definition
> of GRUB_PE32_MAGIC in grub/efi/pe32.h.
>
> Make the arm64 efi loader (and fdt helpers) 32/64-bit safe.
>
> Also update the arm64 xen loader, since it depends on some of the
> functions in the linux loader.

Please, please, please one logical change in the patch. Otherwise
this does not parse.

Daniel

