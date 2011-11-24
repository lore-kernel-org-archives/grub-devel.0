Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RTdoT-0007SD-2G
	for mharc-grub-devel@gnu.org; Thu, 24 Nov 2011 13:14:21 -0500
Received: from eggs.gnu.org ([140.186.70.92]:52518)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Jackson@eu.citrix.com>) id 1RTca6-0006YX-1c
	for grub-devel@gnu.org; Thu, 24 Nov 2011 11:55:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Jackson@eu.citrix.com>) id 1RTca4-00046J-TQ
	for grub-devel@gnu.org; Thu, 24 Nov 2011 11:55:25 -0500
Received: from smtp.eu.citrix.com ([62.200.22.115]:2995)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Jackson@eu.citrix.com>) id 1RTca4-00046C-P5
	for grub-devel@gnu.org; Thu, 24 Nov 2011 11:55:24 -0500
X-IronPort-AV: E=Sophos;i="4.69,565,1315180800"; 
   d="scan'208";a="9117980"
Received: from lonpmailmx01.citrite.net ([10.30.203.162])
	by LONPIPO01.EU.CITRIX.COM with ESMTP/TLS/RC4-MD5;
	24 Nov 2011 16:55:24 +0000
Received: from norwich.cam.xci-test.com (10.80.248.129) by
	smtprelay.citrix.com (10.30.203.162) with Microsoft SMTP Server id
	8.3.213.0; Thu, 24 Nov 2011 16:55:24 +0000
Received: from mariner.cam.xci-test.com	([10.80.2.22]
	helo=mariner.uk.xensource.com ident=Debian-exim)	by
	norwich.cam.xci-test.com
	with esmtp (Exim 4.72)	(envelope-from <Ian.Jackson@eu.citrix.com>)	id
	1RTca3-0006wa-PF; Thu, 24 Nov 2011 16:55:23 +0000
Received: from iwj by mariner.uk.xensource.com with local (Exim 4.72)
	(envelope-from <Ian.Jackson@eu.citrix.com>)	id 1RTca3-0004Tn-Oc;
	Thu, 24 Nov 2011 16:55:23 +0000
From: Ian Jackson <Ian.Jackson@eu.citrix.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20174.30459.750301.824392@mariner.uk.xensource.com>
Date: Thu, 24 Nov 2011 16:55:23 +0000
To: Vladimir =?utf-8?Q?'=CF=86-coder/phcoder'?= Serbinenko <phcoder@gmail.com>
Subject: [Xen-devel] Re: [Grub2] Xen branches
Newsgroups: chiark.mail.xen.devel
In-Reply-To: <m2n.s.1RR00M-272707@chiark.greenend.org.uk>
References: <4EC45B57.80602@gmail.com>
	<20111117005949.GR4275@type.famille.thibault.fr>
	<m2n.s.1RR00M-272707@chiark.greenend.org.uk>
X-Mailer: VM 8.1.0 under 23.2.1 (i486-pc-linux-gnu)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 62.200.22.115
X-Mailman-Approved-At: Thu, 24 Nov 2011 13:14:19 -0500
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>,
	xen-devel@lists.xensource.com,
	The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 24 Nov 2011 16:55:27 -0000

Vladimir 'φ-coder/phcoder' Serbinenko writes ("[Xen-devel] Re: [Grub2] Xen branches"):
> On 17.11.2011 01:59, Samuel Thibault wrote:
> > It can be useful to just re-use the drivers from Mini-OS, but you may
> > want to reimplement them.
> 
> They don't seem to be difficult to implement judging from the spec. On
> the other hand making MiniOS building system work nicely with ours
> sounds like hell.

Yes.  I would avoid the minios build system; it's awful.  Feel free to
lift any code that looks useful though.

Ian.

