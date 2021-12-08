Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mv00i-0002ZI-Nt
	for mharc-grub-devel@gnu.org; Wed, 08 Dec 2021 11:41:41 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43638)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mv00g-0002Z2-Tq
 for grub-devel@gnu.org; Wed, 08 Dec 2021 11:41:39 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36693)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mv00f-0000UT-N1
 for grub-devel@gnu.org; Wed, 08 Dec 2021 11:41:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38814 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2091731AbhLHQle (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Dec 2021 17:41:34 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Dec 2021 17:41:32 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>,
 James Bottomley <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v4 3/7] cryptodisk: Improve error messaging in
 cryptomount invocations
Message-ID: <20211208164132.5aqr5luj7dfnc3t6@tomti.i.net-space.pl>
References: <cover.1638601099.git.development@efficientek.com>
 <675aaf68ca80060b9f644ca8f638431d1eb63756.1638601099.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <675aaf68ca80060b9f644ca8f638431d1eb63756.1638601099.git.development@efficientek.com>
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
X-List-Received-Date: Wed, 08 Dec 2021 16:41:39 -0000

On Sat, Dec 04, 2021 at 01:15:46AM -0600, Glenn Washburn wrote:
> Update such that "cryptomount -u UUID" will not print two error messages
> when an invalid passphrase is given and the most relevant error message
> will be displayed.
>
> Improve error message which is displayed when a UUID is specified, but no
> cryptodisk backends find a disk with that UUID.
>
> Also, make cryptomount return failure when no cryptodisk modules are loaded,
> which allows an error to be displayed notifying the user that they'll want
> to load a backend module to make cryptomount useful.

Is it possible to split this patch into 3 separate patches?

Daniel

