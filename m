Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbUZL-00034a-3Z
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 13:30:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54335)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fbUZI-00033N-Jj
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:30:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fbUZE-0002OZ-JM
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:30:52 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:45213)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fbUZE-0002Ls-1d
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:30:48 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1848998AbeGFRaq (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 6 Jul 2018 19:30:46 +0200
Date: Fri, 6 Jul 2018 19:30:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: nguyentu.me@outlook.com
Cc: grub-devel@gnu.org
Subject: Re: Compatibility with Bootmgr
Message-ID: <20180706173046.GB14342@router-fw-old.local.net-space.pl>
References: <HK2PR01MB1027792BCE6CAC54F8367422FA470@HK2PR01MB1027.apcprd01.prod.exchangelabs.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <HK2PR01MB1027792BCE6CAC54F8367422FA470@HK2PR01MB1027.apcprd01.prod.exchangelabs.com>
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
X-List-Received-Date: Fri, 06 Jul 2018 17:30:53 -0000

On Fri, Jul 06, 2018 at 08:44:15AM +0000, Nguy?n T? wrote:
> Hi,
>
> Some users have reported that they have problems booting WinPE from
> Grub2. Specifically, you will not see anything other than the current
> background image. In the most recent case, the screen shows ripples
> when booting Windows VHD on PCs using MSI H81M-P33 motherboards. This
> problem does not occur if WinPE and Windows VHD are booted from
> Grub4dos.

We need more info to help. GRUB2 config file, system config (legacy
BIOS or UEFI), etc. In general more info then better.

Daniel

