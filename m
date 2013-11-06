Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VeEdS-0000LD-GW
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2013 20:43:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46788)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <darnok@68k.org>) id 1Ve67h-00047L-E6
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:38:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <darnok@68k.org>) id 1Ve67d-0005z3-3I
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:38:29 -0500
Received: from andromeda.dapyr.net ([206.212.254.10]:35246)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <darnok@68k.org>) id 1Ve67c-0005yD-UG
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:38:25 -0500
Received: from andromeda.dapyr.net (darnok@localhost [127.0.0.1])
	by andromeda.dapyr.net (8.13.4/8.13.4/Debian-3sarge3) with ESMTP id
	rA6GcDN8004943
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT);
	Wed, 6 Nov 2013 11:38:13 -0500
Received: (from darnok@localhost)
	by andromeda.dapyr.net (8.13.4/8.13.4/Submit) id rA6GcCnC004941;
	Wed, 6 Nov 2013 11:38:12 -0500
Date: Wed, 6 Nov 2013 12:38:12 -0400
From: Konrad Rzeszutek Wilk <konrad@darnok.org>
To: "Vladimir '??-coder/phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: [Xen-devel] GRUB2 XEN PV port is able to boot linux
Message-ID: <20131106163812.GA4861@andromeda.dapyr.net>
References: <5278687B.70007@gmail.com> <527868AD.6040306@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <527868AD.6040306@gmail.com>
User-Agent: Mutt/1.5.9i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 206.212.254.10
X-Mailman-Approved-At: Wed, 06 Nov 2013 20:43:49 -0500
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Wed, 06 Nov 2013 16:38:34 -0000

On Tue, Nov 05, 2013 at 04:40:29AM +0100, Vladimir '??-coder/phcoder' Serbinenko wrote:
> On 05.11.2013 04:39, Vladimir '??-coder/phcoder' Serbinenko wrote:
> > For now it's 64-bit only but it works. I've also tested with netbsd and
> > GNU mach. All of them work as well as when launched directly from
> > hypervisor.
> Forgot the most important thing: it's available under
> http://git.savannah.gnu.org/cgit/grub.git/log/?h=phcoder/newports/xen
> 
> 

Fantastic!

I didn't look in details - but will the build of grub2 require
any specific headers, etc to build this binary?

Thanks!


> _______________________________________________
> Xen-devel mailing list
> Xen-devel@lists.xen.org
> http://lists.xen.org/xen-devel


