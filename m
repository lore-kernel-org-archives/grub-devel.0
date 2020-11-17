Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kf24L-0007OI-48
	for mharc-grub-devel@gnu.org; Tue, 17 Nov 2020 09:34:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37044)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kf24J-0007MF-8P
 for grub-devel@gnu.org; Tue, 17 Nov 2020 09:34:51 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:60058)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kf24H-00019E-E0
 for grub-devel@gnu.org; Tue, 17 Nov 2020 09:34:50 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49682 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1115836AbgKQOep (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 17 Nov 2020 15:34:45 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 17 Nov 2020 15:34:43 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 00/15] Cryptodisk fixes for v2.06 redux
Message-ID: <20201117143443.zdvfxlm7rwtyltav@tomti.i.net-space.pl>
References: <cover.1603148098.git.development@efficientek.com>
 <cover.1604723348.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1604723348.git.development@efficientek.com>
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
X-List-Received-Date: Tue, 17 Nov 2020 14:34:51 -0000

Hey,

On Fri, Nov 06, 2020 at 10:44:20PM -0600, Glenn Washburn wrote:
> Here we go again. I have not added RB sigs to any patches since I've had to
> modify them in moving them earlier in the patch set.  This would be the first
> three rename patches. The first two patches of v3 have been reworked into 5
> patches (05-09) which combine to be equivalent. Most of the changes since v3 are
> added error handling around luks2 cryptodisk setup. Also, I addressed an IV
> alignment issue in grub_cryptodisk_endecrypt for the
> GRUB_CRYPTODISK_MODE_IV_PLAIN* case, found by Daniel. I'm not sure it works
> (I can't reproduce the build error) or that its the desired way of doing it.

I will take all the patches which got Patrick's and my RB (probably by
the end of this week). Additionally, I will do test build of this whole
patch series and get back to you when I have results in hand. The other
patches still require some rework but it is going in good direction
right now.

Thanks,

Daniel

