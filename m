Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nhaly-00029y-18
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2022 13:39:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49092)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nhalw-00027V-5n
 for grub-devel@gnu.org; Thu, 21 Apr 2022 13:39:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:41084)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nhalu-0004Ex-GD
 for grub-devel@gnu.org; Thu, 21 Apr 2022 13:39:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60884 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2137108AbiDURjL (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 21 Apr 2022 19:39:11 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 21 Apr 2022 19:39:07 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: zhangqiumiao <zhangqiumiao1@huawei.com>
Cc: grub-devel@gnu.org, "Fengtao (fengtao, Euler)" <fengtao40@huawei.com>,
 "Chenxiang (EulerOS)" <rose.chen@huawei.com>,
 "Zhaowei (EulerOS)" <zhaowei23@huawei.com>
Subject: Re: Re: [PATCH v2] net: fix null pointer dereference when parsing
 ICMP6_ROUTER_ADVERTISE messages
Message-ID: <20220421173907.ovrd4b3hukf7nbkh@tomti.i.net-space.pl>
References: <2111d7c12b104453820c3ff14b7bdb3f@huawei.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2111d7c12b104453820c3ff14b7bdb3f@huawei.com>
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
X-List-Received-Date: Thu, 21 Apr 2022 17:39:16 -0000

On Thu, Apr 21, 2022 at 01:56:35PM +0000, zhangqiumiao via Grub-devel wrote:
> On Thu, Apr 21, 2022 at 21:41:52PM +0800, Daniel Kiper wrote:
> > On Sat, Apr 16, 2022 at 09:50:11AM +0800, Qiumiao Zhang via Grub-devel wrote:
> > > During UEFI PXE boot in IPv6 network, if the DHCP server adopts
> > > stateful automatic configuration, then the client receives a
> > > ICMP6_ROUTER_ADVERTISE multicast message from the server. This may be
> > > received without the interfaced having a configured network address,
> > > so orig_inf will be null, which can lead to a null dereference when
> > > creating the default route. Actually, in this case, the client obtains
> > > the default route through DHCPv6 instead of RA messages. So if
> > > orig_inf == NULL and route_inf == null, we should not set the default
> > > route.
> > >
> > > Fixes bug: https://savannah.gnu.org/bugs/index.php?62072
>
> > Missing "Signed-off-by: Qiumiao Zhang <zhangqiumiao1@huawei.com>" line.
> > May I add it on behalf of you?
>
> Yes, that's perfect.

Cool! Thank you for fixing this!

Daniel

