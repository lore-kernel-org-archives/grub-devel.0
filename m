Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nAauX-0006Jr-UG
	for mharc-grub-devel@gnu.org; Thu, 20 Jan 2022 12:07:46 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51002)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nAauV-0006HY-G1
 for grub-devel@gnu.org; Thu, 20 Jan 2022 12:07:43 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:50732)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nAauT-0001Sy-Pv
 for grub-devel@gnu.org; Thu, 20 Jan 2022 12:07:43 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55990 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2117000AbiATRHf (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Jan 2022 18:07:35 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Jan 2022 18:07:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] Make build more robust
Message-ID: <20220120170733.yefxcozoa5prr2je@tomti.i.net-space.pl>
References: <cover.1642044782.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1642044782.git.development@efficientek.com>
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
X-List-Received-Date: Thu, 20 Jan 2022 17:07:44 -0000

On Wed, Jan 12, 2022 at 09:40:19PM -0600, Glenn Washburn wrote:
> I've found these two patches to be necessary under certain build conditions
> that I've not been able to narrow down to a specific cause. I suspect it is
> related to the values of some build environment variables (like *CFLAGS).
> Either way, these patches allow a successful build finishes without error
> and where the test suite succeeds. So I believe these patches are allowing
> a usable build. Under normal conditions, these changes should be superflous
> and thus not affect the build process.

For both Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

