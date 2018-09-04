Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxCP8-0001Fm-Pu
	for mharc-grub-devel@gnu.org; Tue, 04 Sep 2018 10:34:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58044)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxCP6-0001Ff-Uj
	for grub-devel@gnu.org; Tue, 04 Sep 2018 10:34:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxCP2-00068s-OS
	for grub-devel@gnu.org; Tue, 04 Sep 2018 10:34:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43443)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fxCP2-00064K-Az
	for grub-devel@gnu.org; Tue, 04 Sep 2018 10:34:00 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1864920AbeIDOd6 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 4 Sep 2018 16:33:58 +0200
Date: Tue, 4 Sep 2018 16:33:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests: Disable sercon in SeaBIOS
Message-ID: <20180904143358.GD3761@router-fw-old.i.net-space.pl>
References: <20180730113722.vgvdtpqwoe5xyn3w@riva.ucam.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180730113722.vgvdtpqwoe5xyn3w@riva.ucam.org>
User-Agent: Mutt/1.3.28i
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
X-List-Received-Date: Tue, 04 Sep 2018 14:34:05 -0000

On Mon, Jul 30, 2018 at 12:37:22PM +0100, Colin Watson wrote:
> SeaBIOS 1.11.0 added support for VGA emulation over a serial port, which
> interferes with grub-shell.  Turn it off.
>
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

