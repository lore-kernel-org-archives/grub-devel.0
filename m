Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maycJ-0000Wb-1H
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2021 07:09:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57880)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1maycG-0000Rl-Q6
 for grub-devel@gnu.org; Thu, 14 Oct 2021 07:09:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39240)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1maycF-000577-2J
 for grub-devel@gnu.org; Thu, 14 Oct 2021 07:09:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35716 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2113271AbhJNLJ3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Oct 2021 13:09:29 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Oct 2021 13:09:26 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] docs: Add fuller accounting of make check prerequisites
Message-ID: <20211014110926.anjht65eqwjymn3x@tomti.i.net-space.pl>
References: <20211012222302.157428-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211012222302.157428-1-development@efficientek.com>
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
X-List-Received-Date: Thu, 14 Oct 2021 11:09:41 -0000

On Tue, Oct 12, 2021 at 05:23:02PM -0500, Glenn Washburn wrote:
> Many of the prerequisites for exercising the full "make check" test suite
> have not been documented. This adds them along with a note that some tests
> require elevated privileges to run.
>
> Add an incomplete list of cross compiling toolchain packages for Debian
> and trusted sources for other distro.
>
> Add statement at the start of the document to clarify that package names are
> from Debian 11.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

