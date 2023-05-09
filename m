Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pwO1M-0000Xx-Hc
	for mharc-grub-devel@gnu.org; Tue, 09 May 2023 10:08:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pwO1K-0000Xg-A2
 for grub-devel@gnu.org; Tue, 09 May 2023 10:08:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pwO1I-0001mQ-I4
 for grub-devel@gnu.org; Tue, 09 May 2023 10:08:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36148 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183834AbjEIOIo (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 9 May 2023 16:08:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 9 May 2023 16:08:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?=C1kos?= Nagy <nagyakos@outlook.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-install-common: Fix the key of the --core-compress
 option
Message-ID: <20230509140843.2wdclokbbygldhyb@tomti.i.net-space.pl>
References: <VI1P191MB0624A518342BDC5F186C36A8DB729@VI1P191MB0624.EURP191.PROD.OUTLOOK.COM>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <VI1P191MB0624A518342BDC5F186C36A8DB729@VI1P191MB0624.EURP191.PROD.OUTLOOK.COM>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 09 May 2023 14:08:50 -0000

On Fri, May 05, 2023 at 02:04:28PM +0200, Ákos Nagy wrote:
> Commit f23bc6510 ("Transform -C option to grub-mkstandalone to
> --core-compress available in all grub-install flavours.") declared a new
> long option for specifying the compression method to use for the core
> image.
>
> However, the option key has not been replaced in the parser function, it
> still expects the old one formerly used by grub-mkstandalone. Because of
> this the option is not recognized by any of the utils for which it is
> listed as supported.
>
> Signed-off-by: Ákos Nagy <nagyakos@outlook.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

