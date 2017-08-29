Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dmodb-0007qE-QC
	for mharc-grub-devel@gnu.org; Tue, 29 Aug 2017 18:05:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39105)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dmodZ-0007pt-VW
	for grub-devel@gnu.org; Tue, 29 Aug 2017 18:05:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dmodV-0001LZ-1z
	for grub-devel@gnu.org; Tue, 29 Aug 2017 18:05:33 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:36508)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dmodU-0001KV-Kk
	for grub-devel@gnu.org; Tue, 29 Aug 2017 18:05:29 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1804156AbdH2WFY (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 30 Aug 2017 00:05:24 +0200
Date: Wed, 30 Aug 2017 00:05:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, elliott@hpe.com, mchang@suse.com,
	Daniel Kiper <dkiper@net-space.pl>, phcoder@gmail.com,
	Leif Lindholm <leif.lindholm@linaro.org>
Subject: Re: [PATCH v5 0/2] efi: Free memory on exit
Message-ID: <20170829220524.GA19370@router-fw-old.local.net-space.pl>
References: <20170829192648.55830-1-agraf@suse.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170829192648.55830-1-agraf@suse.de>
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
X-List-Received-Date: Tue, 29 Aug 2017 22:05:34 -0000

On Tue, Aug 29, 2017 at 09:26:46PM +0200, Alexander Graf wrote:
> When exiting grub, we currently leave the heap allocated. This means that if we
> exit and rerun grub, after a few iterations we can run into memory shortage.

Hmmm... Which one should I review? v3, v4, v5 or maybe I should wait for v6?

Daniel

