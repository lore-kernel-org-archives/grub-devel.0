Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f8D0v-0002rN-Rr
	for mharc-grub-devel@gnu.org; Mon, 16 Apr 2018 18:54:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49928)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1f8D0t-0002pB-IT
	for grub-devel@gnu.org; Mon, 16 Apr 2018 18:54:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1f8D0s-0006SX-QG
	for grub-devel@gnu.org; Mon, 16 Apr 2018 18:54:19 -0400
Received: from hera.aquilenet.fr ([2a0c:e300::1]:56510)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <samuel.thibault@ens-lyon.org>)
	id 1f8D0o-0006ME-CA; Mon, 16 Apr 2018 18:54:14 -0400
Received: from localhost (localhost [127.0.0.1])
	by hera.aquilenet.fr (Postfix) with ESMTP id 1047E123C5;
	Tue, 17 Apr 2018 00:54:12 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at aquilenet.fr
Received: from hera.aquilenet.fr ([127.0.0.1])
	by localhost (hera.aquilenet.fr [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 68b6Umrlje6s; Tue, 17 Apr 2018 00:54:11 +0200 (CEST)
Received: from var.youpi.perso.aquilenet.fr
	(static-176-158-111-12.ftth.abo.bbox.fr [176.158.111.12])
	by hera.aquilenet.fr (Postfix) with ESMTPSA id 75C7512334;
	Tue, 17 Apr 2018 00:54:11 +0200 (CEST)
Received: from samy by var.youpi.perso.aquilenet.fr with local (Exim 4.90_1)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1f8D0k-00058a-Qp; Tue, 17 Apr 2018 00:54:10 +0200
Date: Tue, 17 Apr 2018 00:54:10 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: grub-devel@gnu.org
Cc: bug-hurd@gnu.org
Subject: Re: [PATCHv2] os-prober: Fix translating device to mach format
Message-ID: <20180416225410.e7zeat2xu2ujytkk@var.youpi.perso.aquilenet.fr>
Mail-Followup-To: grub-devel@gnu.org, bug-hurd@gnu.org
References: <20180314131408.20945-1-samuel.thibault@ens-lyon.org>
	<20180322141646.GG7226@router-fw-old.local.net-space.pl>
	<20180322191450.hzekh2q6bsiewf23@var.youpi.perso.aquilenet.fr>
	<20180326144543.GD13283@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180326144543.GD13283@router-fw-old.local.net-space.pl>
Organization: I am not organized
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a0c:e300::1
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
X-List-Received-Date: Mon, 16 Apr 2018 22:54:20 -0000

Well, to be honest, I don't think I'll have the time to dive into
grub-probe to see where the breakage comes from etc. so as far as I'm
concerned, I'll just archive the discussion.

If people really want to see the Hurd work for them, they'll have to do
a bit of the work.  People can't just rely on my finding the time to do
everything, that'll just not work.

Samuel

