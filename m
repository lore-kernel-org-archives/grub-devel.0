Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hT1sX-0005Jh-Fq
	for mharc-grub-devel@gnu.org; Tue, 21 May 2019 06:20:17 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50111)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hT1sV-0005Ii-Nc
	for grub-devel@gnu.org; Tue, 21 May 2019 06:20:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hT1sS-00078e-VC
	for grub-devel@gnu.org; Tue, 21 May 2019 06:20:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34580)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hT1sS-00074i-HW
	for grub-devel@gnu.org; Tue, 21 May 2019 06:20:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56096 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1908806AbfEUKUE (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 21 May 2019 12:20:04 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 21 May 2019 12:20:00 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>, cjwatson@debian.org
Cc: grub-devel@gnu.org
Subject: Re: grub.git fails to compiler after gnulib upgrade due to gettext
Message-ID: <20190521102000.rdpje32vhq5ab7ec@tomti.i.net-space.pl>
References: <20190520212638.236752eb.olaf@aepfle.de>
	<20190521092317.4iefbsq3li2544hr@tomti.i.net-space.pl>
	<20190521113218.1f4733e6.olaf@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190521113218.1f4733e6.olaf@aepfle.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 21 May 2019 10:20:16 -0000

Adding Colin who is the original author.

Colin, could you take a look at this thread?

Daniel

On Tue, May 21, 2019 at 11:32:18AM +0200, Olaf Hering wrote:
> Am Tue, 21 May 2019 11:23:17 +0200
> schrieb Daniel Kiper <dkiper@net-space.pl>:
>
> > Could you tell us more? OS version, etc...
>
> Well, SLES11. But most importantly, the old gettext. Does gettext matter at all with --disable-nls?
>
> Olaf

