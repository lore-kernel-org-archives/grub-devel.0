Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fWn5Y-0002CJ-7J
	for mharc-grub-devel@gnu.org; Sat, 23 Jun 2018 14:16:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43284)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fWn5W-0002CD-Of
	for grub-devel@gnu.org; Sat, 23 Jun 2018 14:16:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fWn5S-0003Eb-N2
	for grub-devel@gnu.org; Sat, 23 Jun 2018 14:16:42 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:35099)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fWn5S-0003Bm-AH
	for grub-devel@gnu.org; Sat, 23 Jun 2018 14:16:38 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1840697AbeFWSQc (ORCPT <rfc822;grub-devel@gnu.org>);
	Sat, 23 Jun 2018 20:16:32 +0200
Date: Sat, 23 Jun 2018 20:16:32 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: jame88fane@gmx.de
Cc: 'Daniel Kiper' <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: Grub2 EFI: compatibility with wimboot
Message-ID: <20180623181632.GA14485@router-fw-old.local.net-space.pl>
References: <001001d3fcfa$a3abb880$eb032980$@gmx.de>
	<20180615120737.GA17811@router-fw-old.local.net-space.pl>
	<005101d404cc$5284c760$f78e5620$@gmx.de>
	<20180620104135.GC4455@router-fw-old.local.net-space.pl>
	<000101d408ab$3052f580$90f8e080$@gmx.de>
	<20180621143917.GD4455@router-fw-old.local.net-space.pl>
	<002901d4097d$c1b58dd0$4520a970$@gmx.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <002901d4097d$c1b58dd0$4520a970$@gmx.de>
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
X-List-Received-Date: Sat, 23 Jun 2018 18:16:43 -0000

On Thu, Jun 21, 2018 at 06:34:41PM +0200, jame88fane@gmx.de wrote:
> Hello,
> the problem is that with this method you can only load a wim file.
> I have several windows ISOs that should boot separately.
> Of course it would be really nice if you could load wimboot EFI with
> parameters directly via grub2 EFI.
>
> So with menutrys

So, I would suggest to take a look at GRUB2/wimboot code and try to
fix it. It should not require a lot of work. As I said earlier I am
happy to review the patches.

> P.S.
> The combination of shim, grub2 EFI and wimboot EFI with the command:
> chainloader /wimboot rawbcd rawwim
> leads to an error: "Could not install security protocol: (0x2) Invalid
> Parameter".

Do you use UEFI secure boot or something like that? Anyway, I would
play with rawbcd and rawwim arguments too.

Daniel

