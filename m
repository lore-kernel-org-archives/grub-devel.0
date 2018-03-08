Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ettn4-0006L1-GB
	for mharc-grub-devel@gnu.org; Thu, 08 Mar 2018 06:32:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44001)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ettn1-0006KW-Ju
	for grub-devel@gnu.org; Thu, 08 Mar 2018 06:32:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ettmx-0000Qj-1g
	for grub-devel@gnu.org; Thu, 08 Mar 2018 06:32:51 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:44525)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1ettmw-0000Px-N5
	for grub-devel@gnu.org; Thu, 08 Mar 2018 06:32:46 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1830694AbeCHLcm (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 8 Mar 2018 12:32:42 +0100
Date: Thu, 8 Mar 2018 12:32:42 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: [PATCH v2] grub-install: locale depends on nls
Message-ID: <20180308113242.GA25814@router-fw-old.local.net-space.pl>
References: <20180306080526.24617-1-olaf@aepfle.de>
	<20180307213053.GA19421@router-fw-old.local.net-space.pl>
	<20180307225428.06912cd4.olaf@aepfle.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180307225428.06912cd4.olaf@aepfle.de>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Thu, 08 Mar 2018 11:32:52 -0000

On Wed, Mar 07, 2018 at 10:54:28PM +0100, Olaf Hering wrote:
> Am Wed, 7 Mar 2018 22:30:53 +0100
> schrieb Daniel Kiper <dkiper@net-space.pl>:
>
> > Sorry, I do not like it. Please use "__attribute__ ((unused))" for the function
> > arguments and put #if/#endif around its whole body.
>
> It is not just this function body, many more parts will be unneeded.

I am not sure what are you talking about.

> Really polluted the entire file with #if and __attributes__?

I think that you have two choices here. You can add __attribute__ to
grub_install_copy_nls() or #if#endif whole function and its call.
Both are not perfect. However, if you would ask me I probably would
choose the latter.

Daniel

