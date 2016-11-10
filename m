Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c4oRt-0002p7-FQ
	for mharc-grub-devel@gnu.org; Thu, 10 Nov 2016 07:27:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34840)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c4oRq-0002nj-LW
	for grub-devel@gnu.org; Thu, 10 Nov 2016 07:27:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c4oRn-00043H-Hu
	for grub-devel@gnu.org; Thu, 10 Nov 2016 07:27:18 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:57696)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c4oRn-00042x-5h
	for grub-devel@gnu.org; Thu, 10 Nov 2016 07:27:15 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1662384AbcKJM1N (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 10 Nov 2016 13:27:13 +0100
Date: Thu, 10 Nov 2016 13:27:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: agraf@suse.de
Cc: leif.lindholm@linaro.org, grub-devel@gnu.org
Subject: Re: [PATCH 2/2] arm efi: Use fdt from firmware when available
Message-ID: <20161110122713.GA8924@router-fw-old.local.net-space.pl>
References: <1456701744-202295-1-git-send-email-agraf@suse.de>
	<1456701744-202295-2-git-send-email-agraf@suse.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1456701744-202295-2-git-send-email-agraf@suse.de>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Thu, 10 Nov 2016 12:27:19 -0000

On Mon, Feb 29, 2016 at 12:22:24AM +0100, Alexander Graf wrote:
> If EFI is nice enough to pass us an FDT using configuration tables on 32bit
> ARM, we should really try and make use of it.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>

Both patches are applied. Sorry for delay.

Daniel

