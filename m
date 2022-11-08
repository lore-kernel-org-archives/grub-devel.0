Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osR14-0004V3-PW
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2022 10:59:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osR13-0004Us-RN
 for grub-devel@gnu.org; Tue, 08 Nov 2022 10:59:57 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osR12-0007Tc-JA
 for grub-devel@gnu.org; Tue, 08 Nov 2022 10:59:57 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53534 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2166159AbiKHP61 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 8 Nov 2022 16:58:27 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 8 Nov 2022 16:58:25 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Atish Patra <atishp@rivosinc.com>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>,
 Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [v6 PATCH 3/3] RISC-V: Use common linux loader
Message-ID: <20221108155825.kmf27eeutdb6ystw@tomti.i.net-space.pl>
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-4-atishp@rivosinc.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221104232607.1938285-4-atishp@rivosinc.com>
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
X-List-Received-Date: Tue, 08 Nov 2022 15:59:58 -0000

On Fri, Nov 04, 2022 at 04:26:07PM -0700, Atish Patra wrote:
> RISC-V doesn't have to do anything very different from other architectures
> to loader EFI stub linux kernel. As a result, just use the common linux
> loader instead of defining a RISC-V specific linux loader.
>
> Signed-off-by: Atish Patra <atishp@rivosinc.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

