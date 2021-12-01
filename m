Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1msTAU-0008MJ-Sj
	for mharc-grub-devel@gnu.org; Wed, 01 Dec 2021 12:13:19 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51906)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1msTAS-0008Hf-Tv
 for grub-devel@gnu.org; Wed, 01 Dec 2021 12:13:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:54484)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1msTAG-0003j0-92
 for grub-devel@gnu.org; Wed, 01 Dec 2021 12:13:10 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55352 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S905211AbhLARNA (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 1 Dec 2021 18:13:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 1 Dec 2021 18:12:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH 1/6] mm: document grub internal memory management
 structures
Message-ID: <20211201171258.c7zxcjmdgul6yyzd@tomti.i.net-space.pl>
References: <20211124152250.1040794-1-dja@axtens.net>
 <20211124152250.1040794-2-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211124152250.1040794-2-dja@axtens.net>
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
X-List-Received-Date: Wed, 01 Dec 2021 17:13:17 -0000

On Thu, Nov 25, 2021 at 02:22:45AM +1100, Daniel Axtens wrote:
> I spent more than a trivial quantity of time figuring out pre_size and
> whether a memory region's size contains the header cell or not.
>
> Document the meanings of all the properties. Hopefully now no-one else
> has to figure it out!
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

