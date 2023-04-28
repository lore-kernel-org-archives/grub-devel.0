Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1psOwj-0006mO-On
	for mharc-grub-devel@gnu.org; Fri, 28 Apr 2023 10:19:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psOwf-0006ib-JU
 for grub-devel@gnu.org; Fri, 28 Apr 2023 10:19:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psOwe-0004O8-Bw
 for grub-devel@gnu.org; Fri, 28 Apr 2023 10:19:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35118 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2181939AbjD1OTa (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Apr 2023 16:19:30 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Apr 2023 16:19:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v1] dns: fixed removal of DNS server
Message-ID: <20230428141927.ewpfdvjnzg3eet3i@tomti.i.net-space.pl>
References: <20230428110537.227484-1-rmetrich@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230428110537.227484-1-rmetrich@redhat.com>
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
X-List-Received-Date: Fri, 28 Apr 2023 14:19:34 -0000

On Fri, Apr 28, 2023 at 01:05:37PM +0200, Renaud Métrich wrote:
> Deleting the DNS server, weI get the following error message:
> -------- 8< ---------------- 8< ---------------- 8< ---------------- 8< --------
> grub> net_del_dns 192.168.122.1
> error: ../../grub-core/net/dns.c:646:no DNS reply received.
> -------- 8< ---------------- 8< ---------------- 8< ---------------- 8< --------
>
> This happens because the implementation is broken, it does a "add" internally.
>
> Signed-off-by: Renaud Métrich <rmetrich@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

