Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGqf6-0005gm-Fq
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 08:24:20 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52494)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGqf3-0005gP-Ph
	for grub-devel@gnu.org; Wed, 26 Sep 2012 08:24:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGqey-0004yz-44
	for grub-devel@gnu.org; Wed, 26 Sep 2012 08:24:17 -0400
Received: from chiark.greenend.org.uk ([212.13.197.229]:41916)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGqex-0004yt-Ue
	for grub-devel@gnu.org; Wed, 26 Sep 2012 08:24:12 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1TGqew-0000bJ-OJ
	for grub-devel@gnu.org; Wed, 26 Sep 2012 13:24:10 +0100
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGqev-0002Ze-LR
	for grub-devel@gnu.org; Wed, 26 Sep 2012 13:24:09 +0100
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 50C793E4091
	for <grub-devel@gnu.org>; Wed, 26 Sep 2012 13:24:07 +0100 (BST)
Date: Wed, 26 Sep 2012 13:24:06 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: pxe failing on grub 2.00 for files larger than 50KiB
Message-ID: <20120926122405.GA26558@riva.dynamic.greenend.org.uk>
References: <876272dja0.fsf@pip.fifthhorseman.net>
	<alpine.GSO.2.00.1209251200280.1611@oretfbsg>
	<50627598.7000803@fifthhorseman.net> <5062A115.4000600@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <5062A115.4000600@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 212.13.197.229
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
X-List-Received-Date: Wed, 26 Sep 2012 12:24:18 -0000

On Wed, Sep 26, 2012 at 08:30:45AM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> AFAIR it has an endianness bug in tftp code (which was mainly tested on
> ppc). Please try bzr.

Yes, that just occurred to me too. :-)  I'll backport that patch,
thanks.

(Do we have a 2.01 plan of any kind yet?  I'm accumulating a noticeable
enough stack of backports already.)

--=20
Colin Watson                                       [cjwatson@ubuntu.com]

