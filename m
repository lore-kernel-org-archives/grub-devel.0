Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W3u75-0006Vc-Bu
	for mharc-grub-devel@gnu.org; Thu, 16 Jan 2014 16:04:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48785)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W3u6y-0006KW-4A
	for grub-devel@gnu.org; Thu, 16 Jan 2014 16:04:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W3u6s-0003n2-Aq
	for grub-devel@gnu.org; Thu, 16 Jan 2014 16:04:24 -0500
Received: from [50.115.112.57] (port=57305 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W3u6s-0003mR-4F
	for grub-devel@gnu.org; Thu, 16 Jan 2014 16:04:18 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:63914
	helo=[192.168.1.145])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1W3u6l-002jSp-DN
	for grub-devel@gnu.org; Thu, 16 Jan 2014 14:04:11 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: [RFC] Allow separate boot block and core.img location?
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131219102816.110960@gmx.com>
Date: Thu, 16 Jan 2014 14:04:10 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <19101C22-3012-47D8-BFC2-13E1A87CA6BF@colorremedies.com>
References: <20131219102816.110960@gmx.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Jan 2014 21:04:30 -0000



> From: Andrey Borzenkov
> Sent: 12/16/13 02:36 PM
> To: grub-devel@gnu.org
> Subject: [RFC] Allow separate boot block and core.img location?
> =20
> There are many users using dual boot with Windows and Linux. In this=20=

> configuration installing grub in MBR unfortunately breaks at least =
some=20
> updates of Windows 8 (update fails). And installing grub in partition=20=

> has all sort of known problems with blocklists.=20

Is there a good reason why we don't have a separate partition for =
core.img? It doesn't seem like it's an OK idea for anything to be using =
the unallocated MBR gap, it's essentially a free for all. So why not an =
0xEA partition of 1MB that's the MBR equivalent of the GPT BIOS Boot =
partition? I don't know if it even necessarily requires use of a primary =
partition if the boot.img code in the MBR simply points to an LBA to =
load. If that's the case core.img could be in an extended partition. And =
once GRUB is running, it doesn't care about primary or extended =
partitions anyway, right?


Chris Murphy


