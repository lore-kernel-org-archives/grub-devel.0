Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mxwBI-0007jz-MW
	for mharc-grub-devel@gnu.org; Thu, 16 Dec 2021 14:12:44 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43404)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mxwBE-0007dC-7q
 for grub-devel@gnu.org; Thu, 16 Dec 2021 14:12:42 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49669)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mxwBC-0006YK-UM
 for grub-devel@gnu.org; Thu, 16 Dec 2021 14:12:39 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53456 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S174823AbhLPTMc (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Dec 2021 20:12:32 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Dec 2021 20:12:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>,
 James Bottomley <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v5 3/9] cryptodisk: Return failure in cryptomount when no
 cryptodisk modules are loaded
Message-ID: <20211216191230.v5icuhq6s55iorw3@tomti.i.net-space.pl>
References: <cover.1639069499.git.development@efficientek.com>
 <224d7f9bcb3ef9299127146e48f933b823c1c231.1639069499.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <224d7f9bcb3ef9299127146e48f933b823c1c231.1639069499.git.development@efficientek.com>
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
X-List-Received-Date: Thu, 16 Dec 2021 19:12:43 -0000

On Thu, Dec 09, 2021 at 11:14:52AM -0600, Glenn Washburn wrote:
> This displays an error notifying the user that they'll want to load a
> backend module to make cryptomount useful.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

