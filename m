Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fNyIb-0006Mb-Qy
	for mharc-grub-devel@gnu.org; Wed, 30 May 2018 06:25:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50634)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fNyIa-0006MF-Gt
	for grub-devel@gnu.org; Wed, 30 May 2018 06:25:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fNyIV-0005r0-KH
	for grub-devel@gnu.org; Wed, 30 May 2018 06:25:44 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:42922)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fNyIV-0005oX-AO
	for grub-devel@gnu.org; Wed, 30 May 2018 06:25:39 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1841728AbeE3KZh (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 30 May 2018 12:25:37 +0200
Date: Wed, 30 May 2018 12:25:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: Re: [PATCH 3/9] btrfs: move the error logging from find_device() to
	its callee.
Message-ID: <20180530102536.GC27874@router-fw-old.local.net-space.pl>
References: <20180516184819.23736-1-kreijack@inwind.it>
	<20180516184819.23736-4-kreijack@inwind.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180516184819.23736-4-kreijack@inwind.it>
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
X-List-Received-Date: Wed, 30 May 2018 10:25:45 -0000

On Wed, May 16, 2018 at 08:48:13PM +0200, Goffredo Baroncelli wrote:
> This is a preparatory patch. The callee knows better if this

s/callee/caller/

> error is fatal or not, i.e. another available disk.

s/i.e. another available disk./e.g. another disk is available or not./

And I think that you can reverse order of the sentences above.

WRT the subject:
  s/Move the error logging logic from find_device() to the callee./
    Move the error logging from find_device() to its caller/

Otherwise LGTM.

Daniel

