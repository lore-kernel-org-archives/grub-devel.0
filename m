Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dujbd-000437-1X
	for mharc-grub-devel@gnu.org; Wed, 20 Sep 2017 14:20:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48480)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dujba-00042q-VO
	for grub-devel@gnu.org; Wed, 20 Sep 2017 14:20:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dujbX-000351-Oa
	for grub-devel@gnu.org; Wed, 20 Sep 2017 14:20:14 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:37825)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1dujbX-00034D-Jx
	for grub-devel@gnu.org; Wed, 20 Sep 2017 14:20:11 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 5B42BC157B; Wed, 20 Sep 2017 14:20:10 -0400 (EDT)
Date: Wed, 20 Sep 2017 14:20:10 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub-devel Digest, Vol 163, Issue 18
Message-ID: <20170920182010.becmjh5ovfq7py5g@csclub.uwaterloo.ca>
References: <mailman.29.1505923208.29565.grub-devel@gnu.org>
	<CAFgOgh+aBnWtpxViumefOHbFjJGFcVCEND-_VxAQTYcR8mH8pg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFgOgh+aBnWtpxViumefOHbFjJGFcVCEND-_VxAQTYcR8mH8pg@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Wed, 20 Sep 2017 18:20:15 -0000

On Wed, Sep 20, 2017 at 04:59:58PM +0000, Oleksii Kurochko wrote:
> After all there is only one interrupt controller, keyboard, PCI bus,
> video card, etc (at least usually).
> 
> Generally this is not problem because of each CPU has own APIC and we can
> handle some interrupts in one OS and some in other OS.

Still have to coordinate who owns what memory, firmware accesses (the
firmware only expects one OS to be running at a time), etc.

PCs were not designed to be hardware partitioned.

This is clearly not a normal thing, not supported by generic OSs, and
certainly not by generic boot loaders (and since the OSs need to agree
on it, you might as well have one OS load the other in that case and
not have the boot loader involved in the first place).

-- 
Len Sorensen

