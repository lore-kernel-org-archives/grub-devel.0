Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP3rl-0008AR-Mp
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 07:39:05 -0400
Received: from eggs.gnu.org ([209.51.188.92]:40288)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3rj-00089r-5O
	for grub-devel@gnu.org; Fri, 10 May 2019 07:39:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3rh-0006cU-3J
	for grub-devel@gnu.org; Fri, 10 May 2019 07:39:03 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38908)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hP3rb-0006Zo-E5
	for grub-devel@gnu.org; Fri, 10 May 2019 07:38:57 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34114 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1906288AbfEJLiv (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 10 May 2019 13:38:51 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 10 May 2019 13:38:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mathieu Trudel-Lapierre <mathieu.tl@gmail.com>
Cc: grub-devel@gnu.org,
	Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
Subject: Re: [PATCH] video: skip 'text' gfxpayload if not supported, to
	fallback to default
Message-ID: <20190510113849.uqz2x6uhjsvkbn3l@tomti.i.net-space.pl>
References: <20190429175702.4010-1-mathieu.trudel-lapierre@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190429175702.4010-1-mathieu.trudel-lapierre@canonical.com>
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
X-List-Received-Date: Fri, 10 May 2019 11:39:04 -0000

On Mon, Apr 29, 2019 at 01:57:02PM -0400, Mathieu Trudel-Lapierre wrote:
> On UEFI, 'text' gfxpayload is not supported, but we still reach parse_modespec
> with it, which will obviously fail. Fortunately, whatever gfxpayload is set,
> we still still have the 'auto' default to fall back to. Allow getting to this
> fallback by not trying to parse 'text' as a modespec.
>
> This is because 'text' correctly doesn't parse as a modespec, and ought to have
> been ignored before we got to that point, just like it is immediately picked if
> we're running on a system where 'text' is a supported video mode.
>
> Bug: https://savannah.gnu.org/bugs/index.php?56217
>
> Signed-off-by: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will push it next week.

Daniel

