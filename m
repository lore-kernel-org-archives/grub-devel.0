Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oDneA-0005db-0c
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2022 09:52:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48676)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oDne8-0005Zj-VD
 for grub-devel@gnu.org; Tue, 19 Jul 2022 09:52:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37072)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oDne6-0002yP-P8
 for grub-devel@gnu.org; Tue, 19 Jul 2022 09:52:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60566 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2151474AbiGSNwQ (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 19 Jul 2022 15:52:16 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 19 Jul 2022 15:52:02 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Lu Ken <ken.lu@intel.com>
Cc: grub-devel@gnu.org, min.m.xu@intel.com
Subject: Re: [PATCH V4 0/3] Enable TDX measurement to RTMR register
Message-ID: <20220719135202.m64rwkzti4i6rqcx@tomti.i.net-space.pl>
References: <cover.1657673336.git.ken.lu@intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1657673336.git.ken.lu@intel.com>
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
X-List-Received-Date: Tue, 19 Jul 2022 13:52:21 -0000

On Wed, Jul 13, 2022 at 10:06:09AM +0800, Lu Ken wrote:
> Intel Trust Domain Extensions(Intel TDX) refers to an Intel technology
> that extends Virtual Machine Extensions(VMX) and Multi-Key Total Memory
> Encryption(MK-TME) with a new kind of virtual machine guest called a
> Trust Domain(TD)[1]. A TD runs in a CPU mode that protects the confidentiality
> of its memory contents and its CPU state from any other software, including
> the hosting Virtual Machine Monitor (VMM).
>
> Trust Domain Virtual Firmware (TDVF) is required to provide TD services to
> the TD guest OS.[2] Its reference code is available at https://github.com/tianocore/edk2-staging/tree/TDVF.
>
> To support TD measurement/attestation, TDs provide 4 RTMR registers like
> TPM/TPM2 PCR as below:
> - RTMR[0] is for TDVF configuration
> - RTMR[1] is for the TD OS loader and kernel
> - RTMR[2] is for the OS application
> - RTMR[3] is reserved for special usage only
>
> This patch adds TD Measurement protocol support along with TPM/TPM2 protocol.
>
> References:
> [1] https://software.intel.com/content/dam/develop/external/us/en/documents/tdx-whitepaper-v4.pdf
> [2] https://software.intel.com/content/dam/develop/external/us/en/documents/tdx-virtual-firmware-design-guide-rev-1.pdf
>
> Lu Ken (3):
>   efi/tpm.c: Refine the status of log event
>   efi/tpm.c: Uses grub_strcpy() to replace grub_memcpy()
>   efi/tpm.c: Enable EFI_CC_MEASUREMENT_PROTOCOL

There are still some nits but I will fix them for you.

Anyway, for all patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

