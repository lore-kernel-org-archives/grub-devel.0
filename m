Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gj1bX-0003yW-Kf
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2019 07:44:35 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58081)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gj1bW-0003wZ-Eg
	for grub-devel@gnu.org; Mon, 14 Jan 2019 07:44:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gj1bV-0004CJ-RH
	for grub-devel@gnu.org; Mon, 14 Jan 2019 07:44:34 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:33606)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gj1bT-00048w-Lw
	for grub-devel@gnu.org; Mon, 14 Jan 2019 07:44:33 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36306 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1001019AbfANMo1 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 14 Jan 2019 13:44:27 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 14 Jan 2019 13:44:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix emu build and tests after pgp module renaming
Message-ID: <20190114124424.fissi4icuq3vvswk@tomti.i.net-space.pl>
References: <20190109145439.lcocktabe26qn23g@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190109145439.lcocktabe26qn23g@riva.ucam.org>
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
X-List-Received-Date: Mon, 14 Jan 2019 12:44:35 -0000

On Wed, Jan 09, 2019 at 02:54:39PM +0000, Colin Watson wrote:
> Commit b07feb8746c3bb845e3f0d33d37c0bded704d14d renamed the "verify"
> module to "pgp", but the GRUB_MOD_INIT and GRUB_MOD_FINI macros were
> left as "verify", which broke the emu target build; and file_filter_test
> still referred to the now non-existent "verify" module.  Fix both of
> these.
>
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>

Pushed. Thanks!

Daniel

