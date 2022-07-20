Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oE9qz-0007QN-Ac
	for mharc-grub-devel@gnu.org; Wed, 20 Jul 2022 09:35:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38288)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oE9qw-0007Nc-Ur
 for grub-devel@gnu.org; Wed, 20 Jul 2022 09:35:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38821)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oE9qv-00032Z-3f
 for grub-devel@gnu.org; Wed, 20 Jul 2022 09:35:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34766 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2137746AbiGTNeo (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 20 Jul 2022 15:34:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 20 Jul 2022 15:34:41 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 leif@nuviainc.com, ps@pks.im, Daniel Axtens <dja@axtens.net>
Subject: Re: [PATCH v3 11/15] ieee1275: request memory with ibm,
 client-architecture-support
Message-ID: <20220720133441.mcp5623dhk7aftrq@tomti.i.net-space.pl>
References: <20220421052427.1389987-1-dja@axtens.net>
 <20220421052427.1389987-12-dja@axtens.net>
 <a548c2e1-caa9-45f2-e96c-5cf8ec309d8a@linux.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a548c2e1-caa9-45f2-e96c-5cf8ec309d8a@linux.ibm.com>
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
X-List-Received-Date: Wed, 20 Jul 2022 13:35:03 -0000

Stefan,

On Tue, Jul 19, 2022 at 04:49:51PM -0400, Stefan Berger wrote:
> Daniel K.,
>
>   were you going to push the last 4 patches of this series into the repo as
> well now that the first 10 are checked in?

I have to review them first. I am going to do this in the following
weeks. Anyway, it is certainly the GRUB 2.12 release material.

Daniel

