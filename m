Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f8Ufj-0004fw-Pn
	for mharc-grub-devel@gnu.org; Tue, 17 Apr 2018 13:45:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41437)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f8Ufh-0004f2-CU
	for grub-devel@gnu.org; Tue, 17 Apr 2018 13:45:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f8Ufe-0005wt-Bb
	for grub-devel@gnu.org; Tue, 17 Apr 2018 13:45:37 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:51513)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f8Ufd-0005uX-W0
	for grub-devel@gnu.org; Tue, 17 Apr 2018 13:45:34 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1836490AbeDQRp2 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 17 Apr 2018 19:45:28 +0200
Date: Tue, 17 Apr 2018 19:45:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: olaf@aepfle.de
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: [PATCH v3] grub-install: locale depends on nls
Message-ID: <20180417174528.GF21283@router-fw-old.local.net-space.pl>
References: <20180413213649.5608-1-olaf@aepfle.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180413213649.5608-1-olaf@aepfle.de>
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
X-List-Received-Date: Tue, 17 Apr 2018 17:45:38 -0000

On Fri, Apr 13, 2018 at 11:36:49PM +0200, Olaf Hering wrote:
> With --disable-nls no locales exist.
>
> Avoid runtime error by moving code that copies locales into its own
> function. Return early in case nls was disabled. That way the compiler
> will throw away unreachable code, no need to put preprocessor
> conditionals everywhere to avoid warnings about unused code.
>
> Fix memleak by freeing dstf.

s/dstf/srcf and dstf/?

> Convert tabs to spaces in moved code.
>
> Signed-off-by: Olaf Hering <olaf@aepfle.de>

Otherwise LGTM. If there are no objections I will commit
this patch in a week or so.

Daniel

