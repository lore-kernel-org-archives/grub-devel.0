Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dZa6v-0007z9-3G
	for mharc-grub-devel@gnu.org; Mon, 24 Jul 2017 05:57:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41790)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1dZa6s-0007ym-Gm
	for grub-devel@gnu.org; Mon, 24 Jul 2017 05:57:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1dZa6p-00044f-AC
	for grub-devel@gnu.org; Mon, 24 Jul 2017 05:57:06 -0400
Received: from a-painless.mh.aa.net.uk ([81.187.30.51]:36429)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1dZa6p-00044T-3a
	for grub-devel@gnu.org; Mon, 24 Jul 2017 05:57:03 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by a-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.84_2)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1dZa6k-00010c-7p; Mon, 24 Jul 2017 10:57:02 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1dZa6f-0002fI-IT; Mon, 24 Jul 2017 10:56:53 +0100
Date: Mon, 24 Jul 2017 10:56:53 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: "ingegneriaforense@alice.it" <ingegneriaforense@alice.it>
Cc: grub-devel@gnu.org
Subject: Re: R: Re: R: Re: R: Re: CAN BIOS/UEFI DO WRITING OPERATIONS ON
	ATTACHED DRIVES BY MEANS OF INT 13 H INTERRUPT ?
Message-ID: <20170724095653.umlrpst2wqgxu4v5@riva.ucam.org>
References: <15d73ea68d8.ingegneriaforense@alice.it>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <15d73ea68d8.ingegneriaforense@alice.it>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Painless-Spam-Score: 0.6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 81.187.30.51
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
X-List-Received-Date: Mon, 24 Jul 2017 09:57:07 -0000

On Mon, Jul 24, 2017 at 11:25:31AM +0200, ingegneriaforense@alice.it wrote:
> You has been very clear about the GRUB design.
> 
> Please, let me pose another question, because i see you have a solid experience and you are precise.
> 
> Do you know if the Ubuntu kernel uses BIOS services, in particular the INT 13H interrupt, or if it is BIOS indipendent ? In this last case in which a way Ubuntu treats the low-level disk services ?
> 
> If I well understood Ubuntu should intercept the call and passes it to the operating system's native disk I/O mechanism, bypassing BIOS routines for the low-level disk reading/writing access.

I'm afraid that I'm not a kernel developer and can't answer this with
any authority.

My understanding is that the Linux kernel typically doesn't use BIOS
services for disk I/O since it's running in protected mode, but it's
possible that there are some edge cases where this isn't true.  You'd
need to find an actual kernel developer to be authoritative about this,
though.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

