Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osRG5-0002Yu-Mb
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2022 11:15:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osRFz-0002YV-W0
 for grub-devel@gnu.org; Tue, 08 Nov 2022 11:15:25 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osRFy-0000Ql-Hx
 for grub-devel@gnu.org; Tue, 08 Nov 2022 11:15:23 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53560 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2165435AbiKHQPN (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 8 Nov 2022 17:15:13 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 8 Nov 2022 17:15:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Damian Szuberski <szuberskidamian@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Correct `GRUB_DISABLE_LINUX_PARTUUID` documentation
Message-ID: <20221108161511.o3ensdrlnwbyiqwf@tomti.i.net-space.pl>
References: <CAJcaKZTyetuW_We8eqffyaQo2bvDkhcSSzGX0BKgDcdFnPZ1pg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJcaKZTyetuW_We8eqffyaQo2bvDkhcSSzGX0BKgDcdFnPZ1pg@mail.gmail.com>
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
X-List-Received-Date: Tue, 08 Nov 2022 16:15:25 -0000

On Tue, Nov 08, 2022 at 07:44:50PM +1000, Damian Szuberski wrote:
> Signed-off-by: szubersk <szuberskidamian@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

