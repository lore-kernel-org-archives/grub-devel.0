Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j57bK-0003ZB-Qm
	for mharc-grub-devel@gnu.org; Fri, 21 Feb 2020 07:40:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50453)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j57bI-0003YW-Hs
 for grub-devel@gnu.org; Fri, 21 Feb 2020 07:40:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j57bG-0004zv-ES
 for grub-devel@gnu.org; Fri, 21 Feb 2020 07:40:11 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:48810)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j57bE-0004u5-Sf
 for grub-devel@gnu.org; Fri, 21 Feb 2020 07:40:09 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45050 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1944064AbgBUMkA (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 21 Feb 2020 13:40:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 21 Feb 2020 13:39:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 gmazyland@gmail.com, leif@nuviainc.com, agraf@csgraf.de,
 pjones@redhat.com, mjg59@google.com, phcoder@gmail.com
Subject: Re: [PATCH v2 3/6] argon2: Import Argon2 from cryptsetup
Message-ID: <20200221123957.j7pvl6pbhvie2hvq@tomti.i.net-space.pl>
References: <cover.1580998938.git.ps@pks.im> <cover.1582221462.git.ps@pks.im>
 <50aff9670cd3df268075f0fcbe19df8ddb201db7.1582221462.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <50aff9670cd3df268075f0fcbe19df8ddb201db7.1582221462.git.ps@pks.im>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 21 Feb 2020 12:40:13 -0000

On Thu, Feb 20, 2020 at 07:00:51PM +0100, Patrick Steinhardt wrote:
> In order to support the Argon2 key derival function for LUKS2, we
> obviously need to implement Argon2. It doesn't make a lot of sense to
> hand-code any crypto, which is why this commit instead imports Argon2
> from the cryptsetup project. This commit thus imports the code from the
> official reference implementation located at [1]. The code is licensed
> under CC0 1.0 Universal/Apache 2.0. Given that both LGPLv2.1+ and Apache
> 2.0 are compatible with GPLv3, it should be fine to import that code.
>
> The code is imported from commit 62358ba (Merge pull request #270 from
> bitmark-property-system/master, 2019-05-20). To make it work for GRUB,
> several adjustments were required that have beed documented in
> "grub-dev.texi".
>
> [1]: https://github.com/P-H-C/phc-winner-argon2
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>

LGTM, however, I will give my RB when legal things are resolved...

Daniel

