Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pbiFT-0001Mc-SK
	for mharc-grub-devel@gnu.org; Mon, 13 Mar 2023 09:30:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pbiFQ-0001MD-5b
 for grub-devel@gnu.org; Mon, 13 Mar 2023 09:29:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pbiFO-00076A-7j
 for grub-devel@gnu.org; Mon, 13 Mar 2023 09:29:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45724 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2173240AbjCMN3u (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 13 Mar 2023 14:29:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 13 Mar 2023 14:29:41 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v3] tpm: Disable tpm verifier if tpm is not present
Message-ID: <20230313132941.oyimgkssuzu2pjci@tomti.i.net-space.pl>
References: <20230220063618.tdyhtvfkgrgiln54@lore>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230220063618.tdyhtvfkgrgiln54@lore>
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
X-List-Received-Date: Mon, 13 Mar 2023 13:29:57 -0000

On Mon, Feb 20, 2023 at 02:36:18PM +0800, Michael Chang via Grub-devel wrote:
> This helps to prevent out of memory error when reading large files via
> disabling tpm device as verifier has to read all content into memory in
> one chunk to measure the hash and extend to tpm.
>
> For ibmvtpm driver support this change here would be needed. It helps to
> prevent much memory consuming tpm subsystem from being activated when no
> vtpm device present.

I have taken a look at this patch once again with fresh mind. Now I think
the main advantage of having it is that we do not load files twice when
there is lack of TPM and there are no other verifiers present. Though it
is difficult to get it from the current commit message. So, I think it
has to be changed in the following way:
  - the problem description,
  - how the problem is solved by this patch and what are the other
    advantages of having it in the GRUB,
  - how the problem is mitigated by the recent mm changes on the
    platforms with TPM enabled.

Daniel

