Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mBEvm-0002Cd-AU
	for mharc-grub-devel@gnu.org; Wed, 04 Aug 2021 07:19:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48380)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mBEvk-0002BM-Gv
 for grub-devel@gnu.org; Wed, 04 Aug 2021 07:19:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:40651)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mBEvi-00047l-Q6
 for grub-devel@gnu.org; Wed, 04 Aug 2021 07:19:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51536 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2108000AbhHDLTR (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 4 Aug 2021 13:19:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 4 Aug 2021 13:19:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.vnet.ibm.com>
Cc: grub-devel@gnu.org, Daniel Axtens <dja@axtens.net>,
 Stefan Berger <stefanb@linux.ibm.com>, ps@pks.im
Subject: Re: [PATCH v3 2/4] ieee1275: claim more memory
Message-ID: <20210804111911.2zfwccl5zaqngr4v@tomti.i.net-space.pl>
References: <20210730154540.3085221-1-stefanb@linux.vnet.ibm.com>
 <20210730154540.3085221-3-stefanb@linux.vnet.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210730154540.3085221-3-stefanb@linux.vnet.ibm.com>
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
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 04 Aug 2021 11:19:24 -0000

CC-ing Patrick.

On Fri, Jul 30, 2021 at 11:45:38AM -0400, Stefan Berger wrote:
> From: Daniel Axtens <dja@axtens.net>
>
> On powerpc-ieee1275, we are running out of memory trying to verify
> anything. This is because:
>
>  - we have to load an entire file into memory to verify it. This is
>    extremely difficult to change with appended signatures.
>  - We only have 32MB of heap.
>  - Distro kernels are now often around 30MB.
>
> So we want to claim more memory from OpenFirmware for our heap.

Stefan, Patrick, Daniel, may I ask one of you to work on the [1]
proposal. I want to have this solution implemented.

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2020-06/msg00009.html

