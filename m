Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hT0zX-0008GI-HT
	for mharc-grub-devel@gnu.org; Tue, 21 May 2019 05:23:27 -0400
Received: from eggs.gnu.org ([209.51.188.92]:37243)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hT0zV-0008FK-Il
	for grub-devel@gnu.org; Tue, 21 May 2019 05:23:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hT0zU-0000l4-Pc
	for grub-devel@gnu.org; Tue, 21 May 2019 05:23:25 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34456)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hT0zU-0000jH-Dg
	for grub-devel@gnu.org; Tue, 21 May 2019 05:23:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56016 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1897259AbfEUJXU (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 21 May 2019 11:23:20 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 21 May 2019 11:23:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: grub-devel@gnu.org
Subject: Re: grub.git fails to compiler after gnulib upgrade due to gettext
Message-ID: <20190521092317.4iefbsq3li2544hr@tomti.i.net-space.pl>
References: <20190520212638.236752eb.olaf@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190520212638.236752eb.olaf@aepfle.de>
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
X-List-Received-Date: Tue, 21 May 2019 09:23:26 -0000

Hi Olaf,

On Mon, May 20, 2019 at 09:26:38PM +0200, Olaf Hering wrote:
> Since the upgrade of gnulib grub.git#master fails to compile if gettext is "too old". This also happens with configure --disable-nls:
>
> + bash bootstrap --gnulib-srcdir=./grub-core/lib/gnulib --skip-po --no-git --no-bootstrap-sync
> bootstrap: Error: 'gettext' version == 0.17 is too old
> bootstrap:        'gettext' version >= 0.18.3 is required
>
> Is there a way to fix this before release?

Could you tell us more? OS version, etc...

Daniel

