Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxCE7-0003Xj-Id
	for mharc-grub-devel@gnu.org; Tue, 04 Sep 2018 10:22:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55009)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxCE0-0003Cu-Ri
	for grub-devel@gnu.org; Tue, 04 Sep 2018 10:22:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxCDw-0007FF-NR
	for grub-devel@gnu.org; Tue, 04 Sep 2018 10:22:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43429)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fxCDw-0007CV-AD
	for grub-devel@gnu.org; Tue, 04 Sep 2018 10:22:32 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1864909AbeIDOW3 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 4 Sep 2018 16:22:29 +0200
Date: Tue, 4 Sep 2018 16:22:29 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests: Fix qemu options for UHCI test
Message-ID: <20180904142229.GC3761@router-fw-old.i.net-space.pl>
References: <20180730113742.ilbmuqgkdurd2ejj@riva.ucam.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180730113742.ilbmuqgkdurd2ejj@riva.ucam.org>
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
X-List-Received-Date: Tue, 04 Sep 2018 14:22:41 -0000

On Mon, Jul 30, 2018 at 12:37:42PM +0100, Colin Watson wrote:
> qemu 2.12 removed the -usbdevice option.  Use a more modern spelling
> instead, in line with other USB-related tests.
>
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

