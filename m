Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1obPiY-0005WE-M8
	for mharc-grub-devel@gnu.org; Thu, 22 Sep 2022 13:10:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39966)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1obPiQ-0005Sh-Pq
 for grub-devel@gnu.org; Thu, 22 Sep 2022 13:10:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33585)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1obPiO-0003vi-O8
 for grub-devel@gnu.org; Thu, 22 Sep 2022 13:10:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55612 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2159261AbiIVRKM (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 Sep 2022 19:10:12 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 Sep 2022 19:10:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Christian Hesse <list@eworm.de>
Cc: grub-devel <grub-devel@gnu.org>, Christian Hesse <mail@eworm.de>
Subject: Re: [PATCH 1/1] templates: filter C.UTF-8 locale for translation
Message-ID: <20220922171008.v3vwwmzmkj3btcfj@tomti.i.net-space.pl>
References: <20220919133128.67173-1-list@eworm.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220919133128.67173-1-list@eworm.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 22 Sep 2022 17:10:28 -0000

On Mon, Sep 19, 2022 at 03:31:28PM +0200, Christian Hesse wrote:
> From: Christian Hesse <mail@eworm.de>
>
> In addition to C locale there is also C.UTF-8 locale now. Filter that as
> well, by using ${grub_lang}, which contains a stripped value.
> This fixes the following message and resulting boot failure:
>
>     error: file `/boot/grub/locale/C.gmo' not found.
>
> Signed-off-by: Christian Hesse <mail@eworm.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

