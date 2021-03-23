Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOpSX-0004MH-NA
	for mharc-grub-devel@gnu.org; Tue, 23 Mar 2021 18:25:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54708)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1lOpSV-0004Fr-9m
 for grub-devel@gnu.org; Tue, 23 Mar 2021 18:25:07 -0400
Received: from gate.crashing.org ([63.228.1.57]:52805)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1lOpSR-0006jU-P3
 for grub-devel@gnu.org; Tue, 23 Mar 2021 18:25:06 -0400
Received: from ip6-localhost (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 12NMNvio013821;
 Tue, 23 Mar 2021 17:23:58 -0500
Message-ID: <fb3cfefbad1d13e7e3301f088be532a147334895.camel@kernel.crashing.org>
Subject: Re: [PATCH 0/5] serial: Add MMIO & SPCR support for AWS EC2 metal
 instances
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Matthias Lange <matthias.lange@kernkonzept.com>
Date: Wed, 24 Mar 2021 09:23:56 +1100
In-Reply-To: <20210323180400.u62z67z6ab3b7hd2@tomti.i.net-space.pl>
References: <20210318220728.495970-1-benh@kernel.crashing.org>
 <20210323180400.u62z67z6ab3b7hd2@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.36.4-0ubuntu1 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Received-SPF: permerror client-ip=63.228.1.57;
 envelope-from=benh@kernel.crashing.org; helo=gate.crashing.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, T_SPF_HELO_PERMERROR=0.01,
 T_SPF_PERMERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 23 Mar 2021 22:25:07 -0000

On Tue, 2021-03-23 at 19:04 +0100, Daniel Kiper wrote:
> Hi Benjamin,
> 
> On Fri, Mar 19, 2021 at 09:07:23AM +1100, Benjamin Herrenschmidt wrote:
> > (Apologies if that got sent twice, there was an issue with my setup
> > yesterday causing it to be sent with the wrong From: line)
> > 
> > This series adds support for the serial console of AWS EC2 "metal" x86
> > instances to grub. This requires two improvements:
> 
> Thank you for your patches. Sadly we are in code freeze stage before
> release. So, your patch set does not count as a release material at this
> point. I will take a look at it after release. Sorry for the inconvenience.

That's fine ! I already got some feedback that I will address and post
a v2, we can get things reviewed in the meantime :)

Cheers,
Ben.



