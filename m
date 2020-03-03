Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j97zS-0006Do-96
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 08:53:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58515)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j97zP-0006DX-Gu
 for grub-devel@gnu.org; Tue, 03 Mar 2020 08:53:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j97zL-0000Zj-Vx
 for grub-devel@gnu.org; Tue, 03 Mar 2020 08:53:39 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44547)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j97zL-0000YU-Lw
 for grub-devel@gnu.org; Tue, 03 Mar 2020 08:53:35 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52836 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1944318AbgCCNxd (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 3 Mar 2020 14:53:33 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 3 Mar 2020 14:53:31 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Restore patches to po/Makefile.in.in
Message-ID: <20200303135331.kh47lqepk75iworl@tomti.i.net-space.pl>
References: <20200301175904.GA17435@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200301175904.GA17435@riva.ucam.org>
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
X-List-Received-Date: Tue, 03 Mar 2020 13:53:40 -0000

On Sun, Mar 01, 2020 at 05:59:04PM +0000, Colin Watson wrote:
> These were inadvertently lost during the conversion to Gnulib.  The
> files in po/gettext-patches/ can be imported using "git am" on top of
> the gettext tag corresponding to AM_GNU_GETTEXT_VERSION in configure.ac
> (currently 0.18.3).  They handle translation of messages in shell files,
> make msgfmt output in little-endian format, and arrange to use @SHELL@
> rather than /bin/sh.
>
> There were some changes solely for the purpose of distributing extra
> files; for ease of maintenance, I've added these to
> conf/Makefile.extra-dist instead.
>
> Fixes: https://savannah.gnu.org/bugs/?57298
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

