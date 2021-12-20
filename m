Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mzR9Y-0003wu-2v
	for mharc-grub-devel@gnu.org; Mon, 20 Dec 2021 17:29:08 -0500
Received: from eggs.gnu.org ([209.51.188.92]:40062)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mzR9X-0003wm-9r
 for grub-devel@gnu.org; Mon, 20 Dec 2021 17:29:07 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:55635)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mzR9V-0002jd-Tg
 for grub-devel@gnu.org; Mon, 20 Dec 2021 17:29:07 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60130 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2100469AbhLTW3A (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 20 Dec 2021 23:29:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 20 Dec 2021 23:28:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>,
 James Bottomley <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v5 7/9] cryptodisk: Refactor password input out of crypto
 dev modules into cryptodisk
Message-ID: <20211220222858.64mmjxlrromcgwhj@tomti.i.net-space.pl>
References: <cover.1639069499.git.development@efficientek.com>
 <9db80950cc219e3508c57acfd8708c6875c9e5da.1639069499.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9db80950cc219e3508c57acfd8708c6875c9e5da.1639069499.git.development@efficientek.com>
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
X-List-Received-Date: Mon, 20 Dec 2021 22:29:07 -0000

On Thu, Dec 09, 2021 at 11:14:56AM -0600, Glenn Washburn wrote:
> The crypto device modules should only be setting up the crypto devices and
> not getting user input. This has the added benefit of simplifying the code
> such that three essentially duplicate pieces of code are merged into one.
>
> Add documentation of passphrase option for cryptomount as it is now usable.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

