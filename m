Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j1dCv-0005hN-DU
	for mharc-grub-devel@gnu.org; Tue, 11 Feb 2020 16:36:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:48461)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j1dCq-0005hD-BR
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:36:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j1dCo-0006hm-3E
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:36:32 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:33768)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j1dCn-0006ZZ-N2
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:36:30 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56240 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1938649AbgBKVgY (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 11 Feb 2020 22:36:24 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 11 Feb 2020 22:36:22 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 3/5] disk: luks2: Add missing newline to debug message
Message-ID: <20200211213622.4zwhjm5gzcarls7b@tomti.i.net-space.pl>
References: <cover.1580998938.git.ps@pks.im>
 <c17cd219785e947bdc9010a546d2aaf58b553f10.1580998938.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c17cd219785e947bdc9010a546d2aaf58b553f10.1580998938.git.ps@pks.im>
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
X-List-Received-Date: Tue, 11 Feb 2020 21:36:36 -0000

On Thu, Feb 06, 2020 at 03:27:31PM +0100, Patrick Steinhardt wrote:
> The debug message printed when decryption with a keyslot fails is
> missing its trailing newline. Add it to avoid mangling it with
> subsequent output.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

I will take it as a separate patch.

By the way, please use "luks2:" instead of "disk: luks2:" in the subject.

Daniel

