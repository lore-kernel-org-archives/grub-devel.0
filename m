Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WAolU-0005E1-78
	for mharc-grub-devel@gnu.org; Tue, 04 Feb 2014 17:46:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60237)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mmu@grummel.net>) id 1WAolL-0005Ax-83
	for grub-devel@gnu.org; Tue, 04 Feb 2014 17:46:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mmu@grummel.net>) id 1WAolD-0002tN-Mo
	for grub-devel@gnu.org; Tue, 04 Feb 2014 17:46:39 -0500
Received: from mail1.bytemine.net ([91.212.95.17]:59554)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mmu@grummel.net>) id 1WAolD-0002rg-HW
	for grub-devel@gnu.org; Tue, 04 Feb 2014 17:46:31 -0500
Received: from [88.217.180.30] (port=39888 helo=[192.168.178.20])
	by mail1.bytemine.net with esmtpsa (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <mmu@grummel.net>) id 1WAol6-00016n-1j
	for grub-devel@gnu.org; Tue, 04 Feb 2014 23:46:24 +0100
Message-ID: <1391553977.26994.28.camel@keks>
Subject: Re: Fix serial output for OpenBSD current
From: Markus =?ISO-8859-1?Q?M=FCller?= <mmu@grummel.net>
To: grub-devel@gnu.org
Date: Tue, 04 Feb 2014 23:46:17 +0100
In-Reply-To: <52EFCBED.9020007@gmail.com>
References: <1391338082.19518.4.camel@keks> <52EFCBED.9020007@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.8.4-0ubuntu1 
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 91.212.95.17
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
X-List-Received-Date: Tue, 04 Feb 2014 22:46:46 -0000

Am Montag, den 03.02.2014, 18:03 +0100 schrieb Vladimir
'φ-coder/phcoder' Serbinenko:
> On 02.02.2014 11:48, Markus Müller wrote:
> > Hi all,
> > 
> > attached is a patch that fixes serial console output with OpenBSD
> > current (will be 5.5). Grub uses an old struct for providing the kernel
> > with information about the serial console that is now gone [1]. Since
> > the new way is in OpenBSD since 5.2, even older versions are still
> > supported with this patch.
> > 
> Could you try this patch instead?

Seems to be working fine. I'm getting serial output with all releases
and custom kernels I've tested before.

Regards,
Markus


