Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSRvk-0002Mf-Ph
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2022 18:10:48 -0500
Received: from eggs.gnu.org ([209.51.188.92]:56348)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSRvj-0002Jd-85
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:10:47 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:51463)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSRvh-0001SF-W5
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:10:46 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52958 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2135197AbiCJXKp (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Mar 2022 00:10:45 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Mar 2022 00:10:43 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Drop mention of libusb from INSTALL
Message-ID: <20220310231043.acvvphy3joaptkf3@tomti.i.net-space.pl>
References: <20220309203151.631740-1-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220309203151.631740-1-rharwood@redhat.com>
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
X-List-Received-Date: Thu, 10 Mar 2022 23:10:47 -0000

On Wed, Mar 09, 2022 at 03:31:51PM -0500, Robbie Harwood wrote:
> 9d25b0da9a8cce9b3766f4e1b449d7936d5ba124 ("Remove emu libusb support.")
> dropped use of libusb, but did not remove mention of it from INSTALL.
>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

