Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kf1Oq-0007wT-8j
	for mharc-grub-devel@gnu.org; Tue, 17 Nov 2020 08:52:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53856)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kf1Oo-0007so-NR
 for grub-devel@gnu.org; Tue, 17 Nov 2020 08:51:58 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:59953)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kf1On-00030n-3h
 for grub-devel@gnu.org; Tue, 17 Nov 2020 08:51:58 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49566 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1114390AbgKQNvy (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 17 Nov 2020 14:51:54 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 17 Nov 2020 14:51:51 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org
Subject: Re: [PATCH v4 09/15] luks2: Improve error messages in
 luks2_get_keyslot.
Message-ID: <20201117135151.vrocjb35z2kedj4j@tomti.i.net-space.pl>
References: <cover.1603148098.git.development@efficientek.com>
 <cover.1604723348.git.development@efficientek.com>
 <8ac7af9194177c3d5bd6d3c4c6d483bc9735ea24.1604723348.git.development@efficientek.com>
 <X7D6Q/q5trrMz2wx@ncase>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <X7D6Q/q5trrMz2wx@ncase>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/11/17 08:47:46
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 17 Nov 2020 13:51:59 -0000

On Sun, Nov 15, 2020 at 10:52:03AM +0100, Patrick Steinhardt wrote:
> On Fri, Nov 06, 2020 at 10:44:29PM -0600, Glenn Washburn wrote:
> > Error messages now distinguish between indexes and keys.  The former
> > include "index" in the error string, and the later are surrounded in quotes.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
>
> Reviewed-by: Patrick Steinhardt <ps@pks.im>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

