Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1psP2F-0005SE-0F
	for mharc-grub-devel@gnu.org; Fri, 28 Apr 2023 10:25:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psP2C-0005O0-CW
 for grub-devel@gnu.org; Fri, 28 Apr 2023 10:25:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psP23-0005TZ-D4
 for grub-devel@gnu.org; Fri, 28 Apr 2023 10:25:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35160 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183358AbjD1OZD (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Apr 2023 16:25:03 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Apr 2023 16:25:01 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v1] dns: fixed lookup error when no IPv6 is returned
Message-ID: <20230428142501.35j5s7xlabmgqzor@tomti.i.net-space.pl>
References: <20230428111744.231015-1-rmetrich@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230428111744.231015-1-rmetrich@redhat.com>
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
X-List-Received-Date: Fri, 28 Apr 2023 14:25:16 -0000

On Fri, Apr 28, 2023 at 01:17:44PM +0200, Renaud Métrich wrote:
> When trying to resolve DNS names into IP addresses, the DNS code fails
> from time to time with the following error:
> -------- 8< ---------------- 8< ---------------- 8< ---------------- 8< --------
> error: ../../grub-core/net/dns.c:688:no DNS record found.
> -------- 8< ---------------- 8< ---------------- 8< ---------------- 8< --------
>
> This happens when both IPv4 and IPv6 queries are performed against the
> DNS server (e.g. 8.8.8.8) but there is no IP returned for IPv6 query, as
> shown below:
> -------- 8< ---------------- 8< ---------------- 8< ---------------- 8< --------
> grub> net_del_dns 192.168.122.1
> grub> net_add_dns 8.8.8.8
> grub> net_nslookup ipv4.test-ipv6.com
> error: ../../grub-core/net/dns.c:688:no DNS record found.
> grub> net_nslookup ipv4.test-ipv6.com
> 216.218.228.115
> -------- 8< ---------------- 8< ---------------- 8< ---------------- 8< --------
>
> The root cause is the code exiting prematurely when the data->addresses
> buffer has been allocated in recv_hook(), even if there was no address
> returned last time recv_hook() executed.
>
> This patch additionally simplifies the error handling.

And it even does more than that. Please split this patch into three patches:
  - simplify error handling,
  - add grub_dprintf() messages,
  - fix the issue described in the commit message.

Daniel

