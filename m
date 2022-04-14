Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nf1ih-0002rD-St
	for mharc-grub-devel@gnu.org; Thu, 14 Apr 2022 11:49:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42202)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nf1ig-0002qm-9t
 for grub-devel@gnu.org; Thu, 14 Apr 2022 11:49:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34676)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nf1ie-0007v4-Ol
 for grub-devel@gnu.org; Thu, 14 Apr 2022 11:49:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52414 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2087463AbiDNPtN (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Apr 2022 17:49:13 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Apr 2022 17:49:10 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Chad Kimes <chkimes@github.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] Add command-line management of VLAN config
Message-ID: <20220414154910.brnjslxy3qknchk2@tomti.i.net-space.pl>
References: <20220321212916.546630-1-chkimes@github.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220321212916.546630-1-chkimes@github.com>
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
X-List-Received-Date: Thu, 14 Apr 2022 15:49:18 -0000

On Mon, Mar 21, 2022 at 05:29:14PM -0400, Chad Kimes via Grub-devel wrote:
> These patches provide functionality to configure 802.1Q VLAN identifiers
> on existing network interfaces using the GRUB command line.
>
> The first patch simply updates the output of net_ls_addr to include
> information about interface VLAN configuration.
>
> The second patch introduces a new command net_set_vlan that allows
> configuration of a target network interface, for situations where either
> the user wants to manually configure a VLAN or where the configuration
> is not properly being populated in the boot process.
>
> Chad Kimes (2):
>   Add vlan information to net_ls_addr output
>   Add net_set_vlan command

For both patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for doing this work!

Daniel

