Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwpc6-0005hA-9Z
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 09:46:14 -0500
Received: from eggs.gnu.org ([209.51.188.92]:50752)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gwpbz-0005dF-Aw
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:46:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gwpby-0006SV-JP
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:46:07 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:51062)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gwpby-0006Oe-6f
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:46:06 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34686 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1271241AbfBUOpz (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 21 Feb 2019 15:45:55 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 21 Feb 2019 15:45:52 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Steve McIntyre <93sam@debian.org>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org
Subject: Re: [PATCH] arm64/efi: fix grub_efi_get_ram_base()
Message-ID: <20190221144552.wlsn7l7huvehddel@tomti.i.net-space.pl>
References: <20190221101508.17399-1-leif.lindholm@linaro.org>
	<20190221111029.ksuhn7rpbsisoq5w@tack.einval.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190221111029.ksuhn7rpbsisoq5w@tack.einval.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 21 Feb 2019 14:46:13 -0000

On Thu, Feb 21, 2019 at 11:10:35AM +0000, Steve McIntyre wrote:
> On Thu, Feb 21, 2019 at 10:15:08AM +0000, Leif Lindholm wrote:
> >grub_efi_get_ram_base() looks for the lowest available RAM address by
> >traversing the memory map, comparing lowest address found so far.
> >Due to a brain glitch, that "so far" was initialized to GRUB_UINT_MAX -
> >completely preventing boot on systems without RAM below 4GB.
> >
> >Change the initial value to GRUB_EFI_MAX_USABLE_ADDRESS, as originally
> >intended.
> >
> >Reported-by: Steve McIntyre <93sam@debian.org>
> >Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
>
> Tested-by: Steve McIntyre <93sam@debian.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

