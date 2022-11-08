Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osQ8C-0004oE-9X
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2022 10:03:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osQ8B-0004nu-0P
 for grub-devel@gnu.org; Tue, 08 Nov 2022 10:03:15 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osQ89-0004dS-FG
 for grub-devel@gnu.org; Tue, 08 Nov 2022 10:03:14 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53448 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2159649AbiKHPDD (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 8 Nov 2022 16:03:03 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 8 Nov 2022 16:03:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, James.Bottomley@HansenPartnership.com,
 daniel.kiper@oracle.com, mtottenh@akamai.com, mathieu.tl@gmail.com
Subject: Re: [PATCH v4 0/3] tpm: Don't propagate measurement failures to the
 verifiers layer
Message-ID: <20221108150301.hbeztuyu7raediux@tomti.i.net-space.pl>
References: <20221104161336.357344-1-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221104161336.357344-1-rharwood@redhat.com>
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
X-List-Received-Date: Tue, 08 Nov 2022 15:03:15 -0000

On Fri, Nov 04, 2022 at 12:13:33PM -0400, Robbie Harwood wrote:
> Address review from Daniel (interdiff attached).  I moved the variable parsing
> into its own function since it has gotten large enough I'd rather it not get
> rewritten every time we need a variable as a boolean.
>
> Note that I do not have a machine with a broken TPM for testing fallback.
>
> Be well,
> --Robbie
>
> Robbie Harwood (3):
>   types: make bool generally available
>   env: add function for retrieving variables as booleans
>   tpm: Don't propagate measurement failures to the verifiers layer

For all patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Thank you for adding these two "bool" patches!

Daniel

