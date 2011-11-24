Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RTdoS-0007RZ-Rb
	for mharc-grub-devel@gnu.org; Thu, 24 Nov 2011 13:14:20 -0500
Received: from eggs.gnu.org ([140.186.70.92]:52424)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Jackson@eu.citrix.com>) id 1RTcZF-0006TZ-AR
	for grub-devel@gnu.org; Thu, 24 Nov 2011 11:54:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Jackson@eu.citrix.com>) id 1RTcZE-0003xX-1U
	for grub-devel@gnu.org; Thu, 24 Nov 2011 11:54:33 -0500
Received: from smtp.eu.citrix.com ([62.200.22.115]:43235)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Jackson@eu.citrix.com>) id 1RTcZD-0003xO-SZ
	for grub-devel@gnu.org; Thu, 24 Nov 2011 11:54:32 -0500
X-IronPort-AV: E=Sophos;i="4.69,565,1315180800"; 
   d="scan'208";a="9117958"
Received: from lonpmailmx01.citrite.net ([10.30.203.162])
	by LONPIPO01.EU.CITRIX.COM with ESMTP/TLS/RC4-MD5;
	24 Nov 2011 16:54:28 +0000
Received: from norwich.cam.xci-test.com (10.80.248.129) by
	smtprelay.citrix.com (10.30.203.162) with Microsoft SMTP Server id
	8.3.213.0; Thu, 24 Nov 2011 16:54:28 +0000
Received: from mariner.cam.xci-test.com	([10.80.2.22]
	helo=mariner.uk.xensource.com ident=Debian-exim)	by
	norwich.cam.xci-test.com
	with esmtp (Exim 4.72)	(envelope-from <Ian.Jackson@eu.citrix.com>)	id
	1RTcZ9-0006w9-VM; Thu, 24 Nov 2011 16:54:28 +0000
Received: from iwj by mariner.uk.xensource.com with local (Exim 4.72)
	(envelope-from <Ian.Jackson@eu.citrix.com>)	id 1RTcZ9-0004TY-Ua;
	Thu, 24 Nov 2011 16:54:27 +0000
From: Ian Jackson <Ian.Jackson@eu.citrix.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20174.30403.935317.872549@mariner.uk.xensource.com>
Date: Thu, 24 Nov 2011 16:54:27 +0000
To: Vladimir =?utf-8?Q?'=CF=86-coder/phcoder'?= Serbinenko <phcoder@gmail.com>
Subject: Re: [Xen-devel] Xen branches
Newsgroups: chiark.mail.xen.devel
In-Reply-To: <m2n.s.1RQqJL-149396@chiark.greenend.org.uk>
References: <m2n.s.1RQqJL-149396@chiark.greenend.org.uk>
X-Mailer: VM 8.1.0 under 23.2.1 (i486-pc-linux-gnu)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 62.200.22.115
X-Mailman-Approved-At: Thu, 24 Nov 2011 13:14:19 -0500
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>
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
X-List-Received-Date: Thu, 24 Nov 2011 16:54:34 -0000

Vladimir 'φ-coder/phcoder' Serbinenko writes ("[Xen-devel] Xen branches"):
> Hello, all. I have push some work for paravirtualised GRUB2 to XEN
> branch: http://bzr.savannah.gnu.org/lh/grub/branches/xen. Currently only
> x86-64 (I'm much less interested in i386). What works:
> - modules, normal mode, console, date, all of the all-platform commands
> (not all are tested though)
> What doesn't (not implemented):
> -network
> -disks
> -loaders
> -most of platform-specific commands (well as expected, xen is a separate
> platforms so its platform-specific commands will be different if any)
> What's kludgy:
> -Finding and checking xen headers (/usr/include hardcoded, no checking,
> also it's so annoying that xen mixes its kernels intended for standalone
> environment with standard userspace headers)
> -Stack. Right now I just allocate space in .bss.
> -Heap. Likewise.

This is exciting.  We've been wanting a pv grub2 for some time.  Do
you think this work will be upstreamable into grub2 master ?

Ian.

