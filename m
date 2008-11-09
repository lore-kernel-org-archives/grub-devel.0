Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KzIYO-0008T7-Dn
	for mharc-grub-devel@gnu.org; Sun, 09 Nov 2008 17:14:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KzIYN-0008SX-6u
	for grub-devel@gnu.org; Sun, 09 Nov 2008 17:14:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KzIYL-0008Ru-S3
	for grub-devel@gnu.org; Sun, 09 Nov 2008 17:14:42 -0500
Received: from [199.232.76.173] (port=58130 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KzIYL-0008Rn-K3
	for grub-devel@gnu.org; Sun, 09 Nov 2008 17:14:41 -0500
Received: from willie.n0ano.com ([64.66.241.76]:43615 helo=xolotl.n0ano.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <n0ano@n0ano.com>) id 1KzIYL-0007Dj-6g
	for grub-devel@gnu.org; Sun, 09 Nov 2008 17:14:41 -0500
Received: from xolotl.n0ano.com (xolotl.n0ano.com [127.0.0.1])
	by xolotl.n0ano.com (8.13.4/8.13.4) with ESMTP id mA9MEcG3031142
	for <grub-devel@gnu.org>; Sun, 9 Nov 2008 15:14:38 -0700
Received: (from n0ano@localhost)
	by xolotl.n0ano.com (8.13.4/8.13.4/Submit) id mA9MEcMT031141
	for grub-devel@gnu.org; Sun, 9 Nov 2008 15:14:38 -0700
From: n0ano@n0ano.com
X-Authentication-Warning: xolotl.n0ano.com: n0ano set sender to
	n0ano@n0ano.com using -f
Date: Sun, 9 Nov 2008 15:14:38 -0700
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081109221438.GE17223@xolotl.n0ano.com>
References: <20081106160641.GA26883@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C1AF@orsmsx501.amr.corp.intel.com>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C29D@orsmsx501.amr.corp.intel.com>
	<20081107160725.GD17223@xolotl.n0ano.com>
	<49147245.6080105@nic.fi> <20081108112536.GA11583@thorin>
	<491584C4.5020407@nic.fi> <20081108124544.GA25958@thorin>
	<20081109015819.GA4022@xolotl.n0ano.com>
	<20081109215730.GA26330@thorin>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20081109215730.GA26330@thorin>
User-Agent: Mutt/1.4.2.1i
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] PCI serial card support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 09 Nov 2008 22:14:43 -0000

On Sun, Nov 09, 2008 at 10:57:30PM +0100, Robert Millan wrote:
>... 
> Nice!  Aside from base baud and configuration function, I assume we'd also
> want to specify the I/O port?

Yep, I/O port and base baud are the only two device specific items
we need since we don't do interrupts.  Doing a table for base baud
is easy, unfortunately identifying the I/O port is hard, that's the
one we'll have to develop over time.

-- 
Don Dugger
"Censeo Toto nos in Kansa esse decisse." - D. Gale
n0ano@n0ano.com
Ph: 303/443-3786


