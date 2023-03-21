Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pefSu-0001dg-Dr
	for mharc-grub-devel@gnu.org; Tue, 21 Mar 2023 13:08:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pefSs-0001ab-OC
 for grub-devel@gnu.org; Tue, 21 Mar 2023 13:08:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pefSr-0006yS-3k
 for grub-devel@gnu.org; Tue, 21 Mar 2023 13:08:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37268 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2181581AbjCUQ72 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 21 Mar 2023 17:59:28 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 21 Mar 2023 17:59:26 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Atish Patra <atishp@rivosinc.com>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, fvogt@suse.de,
 mchang@suse.com, Robbie Harwood <rharwood@redhat.com>
Subject: Re: [v8 PATCH 2/3] efi: Remove arch specific image headers for
 RISC-V, ARM64, ARM
Message-ID: <20230321165926.q2jtekqv3gbhp5ra@tomti.i.net-space.pl>
References: <20230309235953.1882811-1-atishp@rivosinc.com>
 <20230309235953.1882811-3-atishp@rivosinc.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230309235953.1882811-3-atishp@rivosinc.com>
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
X-List-Received-Date: Tue, 21 Mar 2023 17:08:02 -0000

On Thu, Mar 09, 2023 at 03:59:52PM -0800, Atish Patra wrote:
> The arch specific image header details are not very useful as
> most of the grub just looks at the PE/COFF spec parameters (PE32 magic
> and header offset).
>
> Remove the arch specific images headers and define a generic
> arch headers that provide enough PE/COFF fields for grub to parse kernel
> images correctly.
>
> Signed-off-by: Atish Patra <atishp@rivosinc.com>

Now everything builds without any problems...

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for fixing all the issues!

Daniel

