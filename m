Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nFzo3-0001k4-HH
	for mharc-grub-devel@gnu.org; Fri, 04 Feb 2022 09:43:24 -0500
Received: from eggs.gnu.org ([209.51.188.92]:46034)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nFznv-0001jG-JU
 for grub-devel@gnu.org; Fri, 04 Feb 2022 09:43:19 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:46522)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nFzns-0003yN-UV
 for grub-devel@gnu.org; Fri, 04 Feb 2022 09:43:15 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55778 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1963786AbiBDOnI (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 4 Feb 2022 15:43:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 4 Feb 2022 15:43:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 GRUB development <grub-devel@gnu.org>
Subject: Re: [PATCH] riscv: adjust -march flags for binutils 2.38
Message-ID: <20220204144306.qu5tjnkbyhig3ayz@tomti.i.net-space.pl>
References: <20220129123655.190636-1-heinrich.schuchardt@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220129123655.190636-1-heinrich.schuchardt@canonical.com>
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
X-List-Received-Date: Fri, 04 Feb 2022 14:43:19 -0000

On Sat, Jan 29, 2022 at 01:36:55PM +0100, Heinrich Schuchardt wrote:
> As of version 2.38 binutils defaults to ISA specification version
> 2019-12-13. This version of the specification has has separated the
> the csr read/write (csrr*/csrw*) instructions and the fence.i from
> the I extension and put them into separate Zicsr and Zifencei
> extensions.
>
> This implies that we have to adjust the -march flag passed to the
> compiler accordingly.
>
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

