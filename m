Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ncTA8-00028X-Bh
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2022 10:31:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36904)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ncTA5-00024u-8V
 for grub-devel@gnu.org; Thu, 07 Apr 2022 10:31:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:55321)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ncTA2-0002BI-Cn
 for grub-devel@gnu.org; Thu, 07 Apr 2022 10:31:00 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41906 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S82874AbiDGOaz (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 7 Apr 2022 16:30:55 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 7 Apr 2022 16:30:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/1] jpeg: Fix possible invalid loop boundary condition
Message-ID: <20220407143053.evinnh7akdwmnttf@tomti.i.net-space.pl>
References: <75af16bc2e46bba677a55fc1ce225ff5e35c6321.1649183118.git.darren.kenny@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <75af16bc2e46bba677a55fc1ce225ff5e35c6321.1649183118.git.darren.kenny@oracle.com>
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
X-List-Received-Date: Thu, 07 Apr 2022 14:31:02 -0000

On Tue, Apr 05, 2022 at 06:25:52PM +0000, Darren Kenny wrote:
> The value of next_marker is adjusted based on the a word sized value
> read from data->file.
>
> The updated next_marker value should reference a location in the file
> just beyond the huffman table, and as such should not have a value
> larger than the size of the file.
>
> Fixes: CID 73657
>
> Signed-off-by: Darren Kenny <darren.kenny@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

