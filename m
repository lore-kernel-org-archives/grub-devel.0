Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osQeY-0002XH-Le
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2022 10:36:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osQeX-0002X2-94
 for grub-devel@gnu.org; Tue, 08 Nov 2022 10:36:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osQeV-0002XU-Kg
 for grub-devel@gnu.org; Tue, 08 Nov 2022 10:36:40 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53482 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2166148AbiKHPYc (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 8 Nov 2022 16:24:32 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 8 Nov 2022 16:24:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Atish Patra <atishp@rivosinc.com>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>,
 Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [v6 PATCH 1/3] loader: Move arm64 linux loader to common code
Message-ID: <20221108152429.yiadbtjiq2nzbzw4@tomti.i.net-space.pl>
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-2-atishp@rivosinc.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221104232607.1938285-2-atishp@rivosinc.com>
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
X-List-Received-Date: Tue, 08 Nov 2022 15:36:41 -0000

On Fri, Nov 04, 2022 at 04:26:05PM -0700, Atish Patra wrote:
> ARM64 linux loader code is written in such a way that it can be reused
> across different architectures without much change. Move it to common
> code so that RISC-V doesn't have to define a separate loader.
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

This line should go...

> Signed-off-by: Atish Patra <atishp@rivosinc.com>

... here...

Daniel

