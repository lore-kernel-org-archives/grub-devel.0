Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dXQft-0005KA-OD
	for mharc-grub-devel@gnu.org; Tue, 18 Jul 2017 07:28:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37317)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1dXQfr-0005Iw-Ke
	for grub-devel@gnu.org; Tue, 18 Jul 2017 07:28:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1dXQfn-0007z8-Mn
	for grub-devel@gnu.org; Tue, 18 Jul 2017 07:28:19 -0400
Received: from b-painless.mh.aa.net.uk ([81.187.30.52]:42030)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1dXQfn-0007ym-Fl
	for grub-devel@gnu.org; Tue, 18 Jul 2017 07:28:15 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by b-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.84_2)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1dXQfi-0000kb-Gc; Tue, 18 Jul 2017 12:28:14 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1dXQff-0002W5-Mr; Tue, 18 Jul 2017 12:28:07 +0100
Date: Tue, 18 Jul 2017 12:28:07 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: "ingegneriaforense@alice.it" <ingegneriaforense@alice.it>
Cc: grub-devel@gnu.org
Subject: Re: R: Re: R: Re: CAN GRUB DO WRITING OPERATIONS ON ATTACHED DRIVES ?
Message-ID: <20170718112807.3nxvj7mzht4a3tv7@riva.ucam.org>
References: <15d554729bb.ingegneriaforense@alice.it>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <15d554729bb.ingegneriaforense@alice.it>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Painless-Spam-Score: 0.6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 81.187.30.52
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
X-List-Received-Date: Tue, 18 Jul 2017 11:28:20 -0000

On Tue, Jul 18, 2017 at 12:38:33PM +0200, ingegneriaforense@alice.it wrote:
> I've read with interest your reply and i gave a look at the grub code.
> 
> You wrote an important assertion: "GRUB intentionally has no filesystem writing support".
> 
> So, the writing operations that grub can do, only be sent to a pre-allocated memory regions of the disk different in any case from that allocated by the OS for the filesystem, where the user data are stored.
> 
> This means that grub never can corrupt the user data.
> 
> Please, can you confirm if this my conclusion is right ?   Because is this the crucial question i need to solve.

I would never want to rule out the possibility of strange bugs, but that
is certainly the design.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

