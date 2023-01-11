Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFgDo-0008Hp-NN
	for mharc-grub-devel@gnu.org; Wed, 11 Jan 2023 13:53:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pFgDn-0008Hf-CF
 for grub-devel@gnu.org; Wed, 11 Jan 2023 13:53:11 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pFgDm-0006VR-39
 for grub-devel@gnu.org; Wed, 11 Jan 2023 13:53:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55118 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2161637AbjAKSxH (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 11 Jan 2023 19:53:07 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 11 Jan 2023 19:53:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] gzio: Remove confusing, out-dated comment
Message-ID: <20230111185305.zmw3ow56o2df6nvd@tomti.i.net-space.pl>
References: <20230110211034.1246198-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230110211034.1246198-1-development@efficientek.com>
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
X-List-Received-Date: Wed, 11 Jan 2023 18:53:11 -0000

On Tue, Jan 10, 2023 at 03:10:34PM -0600, Glenn Washburn wrote:
> The "transparent" parameter to grub_gzio_open was removed in 2010, fc2ef1172c
> (* grub-core/io/gzio.c (grub_gzio_open): Removed "transparent" parameter.)
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

