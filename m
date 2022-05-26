Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nuFLk-0003ca-Vy
	for mharc-grub-devel@gnu.org; Thu, 26 May 2022 11:24:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53136)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nuFLj-0003aL-2Q
 for grub-devel@gnu.org; Thu, 26 May 2022 11:24:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:41414)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nuFLh-0004Y6-IJ
 for grub-devel@gnu.org; Thu, 26 May 2022 11:24:30 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34038 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2133073AbiEZPYV (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 26 May 2022 17:24:21 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 26 May 2022 17:24:19 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: grub-devel <grub-devel@gnu.org>
Subject: Re: [RFC PATCH v3 0/5] grub-mkconfig: Fix quadratic algorithm for
 sorting menu items
Message-ID: <20220526152419.ujqxyzcsk3n6a6so@tomti.i.net-space.pl>
References: <20220520143741.217690-1-mathieu.desnoyers@efficios.com>
 <1243265157.64153.1653062885546.JavaMail.zimbra@efficios.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1243265157.64153.1653062885546.JavaMail.zimbra@efficios.com>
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
X-List-Received-Date: Thu, 26 May 2022 15:24:31 -0000

On Fri, May 20, 2022 at 12:08:05PM -0400, Mathieu Desnoyers wrote:
> Sorry, the subject prefix for this patch series should have been [RFC PATCH v4 n/5].

Next time you can drop RFC from the subject.

Daniel

