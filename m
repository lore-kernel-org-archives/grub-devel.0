Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mqHUU-0004K8-L1
	for mharc-grub-devel@gnu.org; Thu, 25 Nov 2021 11:20:55 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57056)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mqHUS-0004Je-Dl
 for grub-devel@gnu.org; Thu, 25 Nov 2021 11:20:52 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:45333)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mqHUN-00030V-CZ
 for grub-devel@gnu.org; Thu, 25 Nov 2021 11:20:49 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45682 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2091809AbhKYQUc (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 25 Nov 2021 17:20:32 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 25 Nov 2021 17:20:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nikita Ermakov <arei@altlinux.org>
Cc: GRUB development mailing list <grub-devel@gnu.org>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Leif Lindholm <leif.lindholm@linaro.org>, Fu Wei <tekkamanninja@gmail.com>
Subject: Re: [PATCH v3 5/7] loader: Move arm64 linux loader to common code
Message-ID: <20211125162029.ag5dxgxk77wg2eyt@tomti.i.net-space.pl>
References: <20211028203118.7908-1-arei@altlinux.org>
 <20211028203118.7908-6-arei@altlinux.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211028203118.7908-6-arei@altlinux.org>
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
X-List-Received-Date: Thu, 25 Nov 2021 16:20:52 -0000

On Thu, Oct 28, 2021 at 11:31:18PM +0300, Nikita Ermakov wrote:
> From: Atish Patra <atish.patra@wdc.com>
>
> ARM64 linux loader code is written in such a way that it can be reused
> across different architectures without much change. Move it to common
> code so that RISC-V doesn't have to define a separate loader.
>
> Signed-off-by: Atish Patra <atish.patra@wdc.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

