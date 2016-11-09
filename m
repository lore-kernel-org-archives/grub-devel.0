Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c4Xtq-00067L-Fl
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2016 13:47:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49815)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c4Xtp-00066N-9A
	for grub-devel@gnu.org; Wed, 09 Nov 2016 13:47:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c4Xtk-00074M-EK
	for grub-devel@gnu.org; Wed, 09 Nov 2016 13:47:05 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:53901)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c4Xtk-00072r-2i
	for grub-devel@gnu.org; Wed, 09 Nov 2016 13:47:00 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1661720AbcKISqy (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 9 Nov 2016 19:46:54 +0100
Date: Wed, 9 Nov 2016 19:46:54 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: aaro.koskinen@iki.fi
Cc: phcoder@gmail.com, grub-devel@gnu.org
Subject: Re: powerpc-ieee1275 and grub-mkfont dependency
Message-ID: <20161109184654.GA30214@router-fw-old.local.net-space.pl>
References: <20161108222359.mf2wanxahhajfwjh@raspberrypi-2.musicnaut.iki.fi>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20161108222359.mf2wanxahhajfwjh@raspberrypi-2.musicnaut.iki.fi>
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
X-List-Received-Date: Wed, 09 Nov 2016 18:47:06 -0000

Hi Aaro,

On Wed, Nov 09, 2016 at 12:23:59AM +0200, Aaro Koskinen wrote:
> Hi,
>
> When upgrading from 2.00 to 2.02~beta3, I noticed that on powerpc it's
> no longer possible to build with --disable-grub-mkfont: ./configure
> forces it and complains about missing fontconfig etc.
>
> However, when I delete those checks from the configure script, I'm able
> to build and install a working bootloader for my G4 & G5 Macs (with the
> same functionality as with 2.00, using either OF console or serial).
>
> So I think those configure checks should be relaxed. I think it's overkill
> to require fontconfig etc. stuff just to build a serial console bootloader
> for G5 server.

No problem. Could you send us a fix for this issue?

Daniel

