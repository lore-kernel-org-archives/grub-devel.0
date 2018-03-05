Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1estOF-0006gW-Oh
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2018 11:55:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34102)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1estOD-0006f6-Oj
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:55:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1estO9-0003Re-Tn
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:55:05 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:38803)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1estO9-0003Q8-Jl
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:55:01 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1830294AbeCEQy5 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 5 Mar 2018 17:54:57 +0100
Date: Mon, 5 Mar 2018 17:54:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: pushbx@38.de
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] chainloader: patch in BPB's sectors_per_track and
	num_heads
Message-ID: <20180305165457.GE27749@router-fw-old.local.net-space.pl>
References: <6708981a-8de3-8b88-d3e9-e75f75f5849e@38.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6708981a-8de3-8b88-d3e9-e75f75f5849e@38.de>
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
X-List-Received-Date: Mon, 05 Mar 2018 16:55:06 -0000

On Thu, Feb 01, 2018 at 03:51:55PM +0100, C. Masloch wrote:
>
> These fields must reflect the ROM-BIOS's geometry for CHS-based
> loaders to correctly load their next stage. Most loaders do not
> query the ROM-BIOS (Int13.08), relying on the BPB fields to hold
> the correct values already.
>
> Tested with lDebug booted in qemu via grub2's
> FreeDOS direct loading support, refer to
> https://bitbucket.org/ecm/ldosboot + https://bitbucket.org/ecm/ldebug
> (For this test, lDebug's iniload.asm must be assembled with
> -D_QUERY_GEOMETRY=0 to leave the BPB values provided by grub.)
>
> Signed-off-by: C. Masloch <pushbx@38.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply this in a week or so.

Daniel

PS Please CC me next time.

