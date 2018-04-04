Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f3pBA-0002YA-TV
	for mharc-grub-devel@gnu.org; Wed, 04 Apr 2018 16:38:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44885)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f3pB8-0002XL-VN
	for grub-devel@gnu.org; Wed, 04 Apr 2018 16:38:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f3pB5-0000gT-Cg
	for grub-devel@gnu.org; Wed, 04 Apr 2018 16:38:46 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:53314)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f3pB4-0000f5-WC
	for grub-devel@gnu.org; Wed, 04 Apr 2018 16:38:43 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1834829AbeDDUhr (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 4 Apr 2018 22:37:47 +0200
Date: Wed, 4 Apr 2018 22:37:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: pete@akeo.ie
Cc: arvidjaar@gmail.com, jaegeuk@kernel.org, phcoder@gmail.com,
	grub-devel@gnu.org
Subject: Re: [PATCH] F2FS support
Message-ID: <20180404203747.GC1721@router-fw-old.local.net-space.pl>
References: <76ef281d-68e7-6e0f-5607-ea6eb82c5949@akeo.ie>
	<20180328120452.GB31516@router-fw-old.local.net-space.pl>
	<a9f0a1a6-4dc2-bed2-0bd3-b613e1c0a857@akeo.ie>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a9f0a1a6-4dc2-bed2-0bd3-b613e1c0a857@akeo.ie>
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
X-List-Received-Date: Wed, 04 Apr 2018 20:38:47 -0000

On Thu, Mar 29, 2018 at 05:08:42PM +0100, Pete Batard wrote:
> Hi Daniel,
>
> Thanks for reviewing the patch.
> Here's a v2 that takes your comments into account.

Thanks, LGTM +/- some nitpicks which I fix before committing.
If there are no significant objections I will apply this patch
in a week or so.

Daniel

