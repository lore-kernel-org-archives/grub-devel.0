Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kIuAR-0007Bb-QO
	for mharc-grub-devel@gnu.org; Thu, 17 Sep 2020 09:41:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58988)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kIuAP-0007Af-B3
 for grub-devel@gnu.org; Thu, 17 Sep 2020 09:41:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58334)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kIuAM-0006Qz-Fw
 for grub-devel@gnu.org; Thu, 17 Sep 2020 09:41:41 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46934 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1950821AbgIQNlc (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Sep 2020 15:41:32 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Sep 2020 15:41:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/4] travis: Run bootstrap to fix build
Message-ID: <20200917134130.4rjs522tho57c7ic@tomti.i.net-space.pl>
References: <20200909200221.410705-1-pvorel@suse.cz>
 <20200909200221.410705-2-pvorel@suse.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200909200221.410705-2-pvorel@suse.cz>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/17 09:41:33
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
X-List-Received-Date: Thu, 17 Sep 2020 13:41:41 -0000

On Wed, Sep 09, 2020 at 10:02:18PM +0200, Petr Vorel wrote:
> autogen.sh isn't enough:
> $ ./autogen.sh
> Gnulib not yet bootstrapped; run ./bootstrap instead.
> The command "./autogen.sh" exited with 1.
>
> Using bootstrap requires to install autopoint package.
>
> Signed-off-by: Petr Vorel <pvorel@suse.cz>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

