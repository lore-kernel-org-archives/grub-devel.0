Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cDv8O-0004q5-NM
	for mharc-grub-devel@gnu.org; Mon, 05 Dec 2016 10:24:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39440)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cDv8M-0004n1-Hl
	for grub-devel@gnu.org; Mon, 05 Dec 2016 10:24:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cDv8H-0003Do-7v
	for grub-devel@gnu.org; Mon, 05 Dec 2016 10:24:50 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:58975)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cDv8G-00038e-TD
	for grub-devel@gnu.org; Mon, 05 Dec 2016 10:24:45 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1684050AbcLEPYk (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 5 Dec 2016 16:24:40 +0100
Date: Mon, 5 Dec 2016 16:24:40 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Ignat Korchagin <ignat@cloudflare.com>
Cc: grub-devel <grub-devel@gnu.org>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2] verify: search keyid in hashed signature subpackets
Message-ID: <20161205152440.GA6024@router-fw-old.local.net-space.pl>
References: <20161122082806.GB4706@router-fw-old.local.net-space.pl>
	<1480697919-23371-1-git-send-email-ignat@cloudflare.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1480697919-23371-1-git-send-email-ignat@cloudflare.com>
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
X-List-Received-Date: Mon, 05 Dec 2016 15:24:51 -0000

On Fri, Dec 02, 2016 at 04:58:39PM +0000, Ignat Korchagin wrote:
> According to RFC 4880 5.2.3 only "Signature Creation Time" subpacket
> "MUST" be present in the hashed area. All other subpacket types may be present
> either in hashed or unhashed areas. Currently GRUB assumes, that the "Issuer"
> subpacket is in unhashed area (by default put there by gpg tool), but other
> PGP implementations (like https://godoc.org/golang.org/x/crypto/openpgp)
> may put it in the hashed area.

In general LGTM. One nitpick, may I add your SOB (Signed-off-by) here?
Otherwise if there are no objections in 2-3 days I will apply it.

Daniel

