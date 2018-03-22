Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ez1DR-0006Ls-Dp
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2018 10:29:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36912)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ez1DL-00065o-7f
	for grub-devel@gnu.org; Thu, 22 Mar 2018 10:29:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ez1DE-0004GD-5j
	for grub-devel@gnu.org; Thu, 22 Mar 2018 10:29:11 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:56274)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1ez1DD-0004Cz-Q8
	for grub-devel@gnu.org; Thu, 22 Mar 2018 10:29:04 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1833297AbeCVO0J (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 22 Mar 2018 15:26:09 +0100
Date: Thu, 22 Mar 2018 15:26:09 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: pete@akeo.ie, buo.ren.lin@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] F2FS support
Message-ID: <20180322142609.GH7226@router-fw-old.local.net-space.pl>
References: <5123759.DvuYhMxLoT@lin-buo-ren-ssd480>
	<51fc06be-e7d5-a8f1-3dc0-81173bf5578a@akeo.ie>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <51fc06be-e7d5-a8f1-3dc0-81173bf5578a@akeo.ie>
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
X-List-Received-Date: Thu, 22 Mar 2018 14:29:15 -0000

On Sun, Mar 18, 2018 at 08:39:45PM +0000, Pete Batard wrote:
> +1 for F2FS integration, which I also requested a few months back and
> which I know has also been requested by other people before that.
>
> While I understand that the GRUB project's priorities might be
> elsewhere, I'm just going to point out that I am growing a bit tired of
> having had to keep and maintain an additional patch for F2FS in my GRUB
> derived UEFI file system driver project
> (https://github.com/pbatard/efifs), for the past few years now, so I
> really hope F2FS support can be integrated soon.

If somebody is willing to rebase and repost the patches then I am
happy to review them.

Daniel

