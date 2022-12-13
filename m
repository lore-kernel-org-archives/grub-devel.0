Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p57yB-0006Jw-Dq
	for mharc-grub-devel@gnu.org; Tue, 13 Dec 2022 11:17:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p57y1-0006Ej-I8
 for grub-devel@gnu.org; Tue, 13 Dec 2022 11:17:21 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p57xz-0003Io-3g
 for grub-devel@gnu.org; Tue, 13 Dec 2022 11:17:16 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46888 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2159786AbiLMQRK (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 13 Dec 2022 17:17:10 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 13 Dec 2022 17:17:08 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, development@efficientek.com,
 diegodo@linux.vnet.ibm.com, dja@axtens.net, sudhakar@linux.ibm.com,
 nasastry@in.ibm.com
Subject: Re: [PATCH v2 4/6] ieee1275: implement vec5 for cas negotiation
Message-ID: <20221213161708.7lgqxy6i2uxuy2u5@tomti.i.net-space.pl>
References: <20221201211201.2915206-1-stefanb@linux.ibm.com>
 <20221201211201.2915206-5-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221201211201.2915206-5-stefanb@linux.ibm.com>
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
X-List-Received-Date: Tue, 13 Dec 2022 16:17:24 -0000

On Thu, Dec 01, 2022 at 04:11:59PM -0500, Stefan Berger wrote:
> From: Diego Domingos <diegodo@linux.vnet.ibm.com>
>
> As a legacy support, if the vector 5 is not implemented, Power Hypervisor will
> consider the max CPUs as 64 instead 256 currently supported during
> client-architecture-support negotiation.
>
> This patch implements the vector 5 and set the MAX CPUs to 256 while setting the
> others values to 0 (default).
>
> Signed-off-by: Diego Domingos <diegodo@linux.vnet.ibm.com>
> Acked-by: Daniel Axtens <dja@axtens.net>
> Signed-off-by: Stefan Berger <stefanb@linux.ibm.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

