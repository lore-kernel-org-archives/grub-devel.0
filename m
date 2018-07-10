Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fcpY2-0006Be-Ue
	for mharc-grub-devel@gnu.org; Tue, 10 Jul 2018 06:07:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35129)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fcpY1-0006BO-EG
	for grub-devel@gnu.org; Tue, 10 Jul 2018 06:07:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fcpXy-0007Qd-AH
	for grub-devel@gnu.org; Tue, 10 Jul 2018 06:07:05 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:50679)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fcpXx-0007PY-Td
	for grub-devel@gnu.org; Tue, 10 Jul 2018 06:07:02 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1849347AbeGJKG6 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 10 Jul 2018 12:06:58 +0200
Date: Tue, 10 Jul 2018 12:06:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nguy???n T??? <nguyentu.me@outlook.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: V/v: Compatibility with Bootmgr
Message-ID: <20180710100658.GA16871@router-fw-old.local.net-space.pl>
References: <PS1PR01MB1035F00D1D973BAFEF8BBC08FA5B0@PS1PR01MB1035.apcprd01.prod.exchangelabs.com>
	<PS1PR01MB1035386DA4268CBDC3C3EFE5FA5B0@PS1PR01MB1035.apcprd01.prod.exchangelabs.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <PS1PR01MB1035386DA4268CBDC3C3EFE5FA5B0@PS1PR01MB1035.apcprd01.prod.exchangelabs.com>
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
X-List-Received-Date: Tue, 10 Jul 2018 10:07:06 -0000

On Tue, Jul 10, 2018 at 01:09:23AM +0000, Nguy???n T??? wrote:
> Sorry,
>
> Grub2 configfile:
>
> ntldr /bootmgr

What kind of Windows do you use? Which GRUB2 version do you use?
Could you try the latest one from the git tree?

Daniel

