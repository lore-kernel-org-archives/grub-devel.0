Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ped5Z-0007ub-1O
	for mharc-grub-devel@gnu.org; Tue, 21 Mar 2023 10:35:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ped5X-0007uR-Rs
 for grub-devel@gnu.org; Tue, 21 Mar 2023 10:35:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ped5W-0005Sa-Bj
 for grub-devel@gnu.org; Tue, 21 Mar 2023 10:35:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35580 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2181812AbjCUOfl (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 21 Mar 2023 15:35:41 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 21 Mar 2023 15:35:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4] tpm: Disable tpm verifier if tpm is not present
Message-ID: <20230321143533.3ch6pna3cnkfv65p@tomti.i.net-space.pl>
References: <20230320101826.8539-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230320101826.8539-1-mchang@suse.com>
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
X-List-Received-Date: Tue, 21 Mar 2023 14:35:48 -0000

On Mon, Mar 20, 2023 at 06:18:26PM +0800, Michael Chang via Grub-devel wrote:
> When the TPM module is loaded, the verifier reads the entire file into
> memory, measures and extends the hash, and uses the verified content as
> a backing buffer for disk files. However, this process can result in a
> high memory utilization cost per file operation, sometimes causing the
> system to run out of memory, which can lead to boot failure. To address
> this issue, previous patches have optimized memory management by

I would mention at least commit 887f98f0d (mm: Allow dynamically
requesting additional memory regions) here.

> dynamically allocating heap space to maximize memory usage and reduce
> the threat of memory exhaustion. But in some cases, problems may still
> arise, such as when large ISO images are mounted using loopback or when
> dealing with embedded systems with limited memory resources.
>
> Unfortunately, the current implementation of the TPM module doesn't
> allow for the elimination of the back buffer once it is loaded, even if
> no TPM device is present or the device has been explicitly disabled.
> This can lead to wasted memory. To solve this issue, a patch has been
> developed to detect the TPM status at the time of loading and skip
> verifier registration if the device is missing or deactivated. This
> prevents the allocation of memory for a back buffer, avoiding wasted
> memory when no real measure boot functionality is performed. This patch
> also provides users with the option to disable the TPM device to free up
> memory in scenarios where the system can't afford the high memory
> utilization cost.

The last sentence is confusing because it gives an impression the patch
adds an option to the GRUB to "disable the TPM device". Which of course
is not true. I expect you wanted to say something like that: "disabling
the TPM device in the system reduces memory usage in the GRUB. This can
be useful in scenarios where the system can't afford the high memory
utilization cost and nobody cares about the measurements of loaded
artifacts."

Otherwise patch LGTM...

Daniel

