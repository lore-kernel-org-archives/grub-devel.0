Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p15Ky-0002NY-Qd
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2022 07:40:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p15Kh-0002Mb-N9
 for grub-devel@gnu.org; Fri, 02 Dec 2022 07:40:00 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p15Kf-0008Db-8W
 for grub-devel@gnu.org; Fri, 02 Dec 2022 07:39:59 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50372 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2164339AbiLBMjs (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 2 Dec 2022 13:39:48 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 2 Dec 2022 13:39:44 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-shell: Put all generated files into working dir and
 use better file names
Message-ID: <20221202123944.377qhwmvo5zvcvcv@tomti.i.net-space.pl>
References: <20220822231902.549596-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220822231902.549596-1-development@efficientek.com>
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
X-List-Received-Date: Fri, 02 Dec 2022 12:40:03 -0000

On Mon, Aug 22, 2022 at 06:19:02PM -0500, Glenn Washburn wrote:
> When running tests there are many invocations of grub-shell, and because the
> output files are all random names in the same tmp directory, it becomes more
> work to figure out which files went with which grub-shell invocations. So
> all generated files from one invocation of grub-shell are put into a
> randomly named directory, so as not to collide with other grub-shell
> invocations. And now that the generated files can be put in a location where
> they will not get stepped on, and they can be named sensible names.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

