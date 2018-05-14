Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIHYF-0003TC-MM
	for mharc-grub-devel@gnu.org; Mon, 14 May 2018 13:46:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46565)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIHYD-0003SL-HA
	for grub-devel@gnu.org; Mon, 14 May 2018 13:46:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIHYA-0000vZ-FL
	for grub-devel@gnu.org; Mon, 14 May 2018 13:46:21 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:53315)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fIHYA-0000t9-4O
	for grub-devel@gnu.org; Mon, 14 May 2018 13:46:18 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1839455AbeENRND (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 14 May 2018 19:13:03 +0200
Date: Mon, 14 May 2018 19:13:03 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: mcpain@basealt.ru
Cc: grub-devel@gnu.org, dkiper@net-space.pl
Subject: Re: [PATCH] Enable /dev/mapper/dm-[0-9]-* scanning
Message-ID: <20180514171303.GA8760@router-fw-old.local.net-space.pl>
References: <6ef0e108-9b3c-0bb8-bf28-7fa013f01963@basealt.ru>
	<20180510193551.GL25320@router-fw-old.local.net-space.pl>
	<37013391-18cb-f1f7-6b7a-c6960f77c84b@basealt.ru>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <37013391-18cb-f1f7-6b7a-c6960f77c84b@basealt.ru>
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
X-List-Received-Date: Mon, 14 May 2018 17:46:22 -0000

On Fri, May 11, 2018 at 02:32:48PM +0300, Oleg Solovyov wrote:
> Thanks for review
> New version is attached
>
> From 19e3f13632a20a0b1be12b6d6ff4c52ba4f3b4d6 Mon Sep 17 00:00:00 2001
> From: Oleg Solovyov <mcpain@altlinux.org>
> Date: Fri, 11 May 2018 13:55:46 +0300
> Subject: [PATCH] Don't skip /dev/mapper/dm-* devices
>
> This patch ensures that grub-probe will find the root device placed in
> /dev/mapper/dm-[0-9]+-.*
> e.g. device named /dev/mapper/dm-0-luks will be found and grub.cfg will
> be updated properly, enabling the system to boot.
>
> Signed-off-by: Oleg Solovyov <mcpain@altlinux.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply this patch in a week or so.

Next time please use "git send-email" to send the patches.

Daniel

