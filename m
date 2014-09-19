Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XUymq-0004Fr-PN
	for mharc-grub-devel@gnu.org; Fri, 19 Sep 2014 10:03:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36287)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1XUyml-0004Fa-9x
	for grub-devel@gnu.org; Fri, 19 Sep 2014 10:03:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1XUymg-00058C-1g
	for grub-devel@gnu.org; Fri, 19 Sep 2014 10:03:43 -0400
Received: from b.a.painless.aa.net.uk ([81.187.30.65]:39675)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1XUymf-00057C-TO
	for grub-devel@gnu.org; Fri, 19 Sep 2014 10:03:38 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by a.painless.aa.net.uk with esmtps (TLSv1:AES128-SHA:128)
	(Exim 4.77) (envelope-from <cjwatson@ubuntu.com>) id 1XUymN-000880-Uf
	for grub-devel@gnu.org; Fri, 19 Sep 2014 15:03:26 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1XUymM-0004Ft-VN
	for grub-devel@gnu.org; Fri, 19 Sep 2014 15:03:19 +0100
Date: Fri, 19 Sep 2014 15:03:17 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC PATCH 2/3] Files reorganization and include some libgcc
	fuctions
Message-ID: <20140919140317.GB9774@riva.ucam.org>
References: <1409255765-3209-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<1409255765-3209-3-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<20140908021620.GA9140@riva.ucam.org>
	<20140917214336.GA13292@beren.chocolate>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20140917214336.GA13292@beren.chocolate>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 81.187.30.65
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
X-List-Received-Date: Fri, 19 Sep 2014 14:03:48 -0000

On Wed, Sep 17, 2014 at 06:43:44PM -0300, Paulo Flabiano Smorigo wrote:
> Colin, I changed the patches following your suggestions and making it
> more likely to the no-libgcc branch from Vladimir. In this branch,
> phcoder added compiler-rt.{c,h,S} with the necessary code in it.
> 
> My approach is very minimalist and only for powerpc. I tried to avoid
> change the behavior for other architecture since we are in code freeze.
> 
> In the future we can think in spread this approach for all archs and use
> all implementation that phcoder is doing in the no-libgcc branch.

Thanks, this looks much better now.  I don't feel comfortable pushing it
to master without Vladimir's signoff, but I'll apply this and patch 1/3
to Debian for the time being so that we can get rid of the
build-dependency on a cross-compiler.

Cheers,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

