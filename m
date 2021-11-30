Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ms6a3-0004Un-VQ
	for mharc-grub-devel@gnu.org; Tue, 30 Nov 2021 12:06:11 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55542)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ms6a1-0004Sr-WC
 for grub-devel@gnu.org; Tue, 30 Nov 2021 12:06:10 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52650)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ms6Zy-0008FE-Jl
 for grub-devel@gnu.org; Tue, 30 Nov 2021 12:06:09 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53606 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2122799AbhK3RFx (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 30 Nov 2021 18:05:53 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 30 Nov 2021 18:05:51 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Nikita Ermakov <arei@altlinux.org>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <atishp04@gmail.com>,
 Leif Lindholm <leif.lindholm@linaro.org>,
 Andreas Schwab <schwab@linux-m68k.org>,
 GRUB development mailing list <grub-devel@gnu.org>
Subject: Re: [PATCH v2 0/2] efinet: correct closing of SNP protocol
Message-ID: <20211130170551.px3gatpz6yrpobf2@tomti.i.net-space.pl>
References: <20211129150029.152010-1-heinrich.schuchardt@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211129150029.152010-1-heinrich.schuchardt@canonical.com>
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
X-List-Received-Date: Tue, 30 Nov 2021 17:06:10 -0000

On Mon, Nov 29, 2021 at 04:00:27PM +0100, Heinrich Schuchardt wrote:
> In the context of the implementation of the EFI_LOAD_FILE2_PROTOCOL for
> the initial ramdisk it was observed that opening the SNP protocol failed
> (https://lists.gnu.org/archive/html/grub-devel/2021-10/msg00020.html).
> This is due to an incorrect call to CloseProtocol().
>
> This is corrected in the first patch.
>
> The second patch provides a new function grub_efi_close_protocol() to
> simplify the coding.
>
> v2:
> 	do not open SNP protocol non-exclusively
> 	adjust code style
>
> Heinrich Schuchardt (2):
>   efinet: correct closing of SNP protocol
>   efi: library function grub_efi_close_protocol()

For both Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for fixing this issue.

Daniel

