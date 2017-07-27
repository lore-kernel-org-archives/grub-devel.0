Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1daj5N-0001LC-3b
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2017 09:44:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49126)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1daj5L-0001Kt-CB
	for grub-devel@gnu.org; Thu, 27 Jul 2017 09:44:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1daj5I-0006xv-3s
	for grub-devel@gnu.org; Thu, 27 Jul 2017 09:44:15 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:45123)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1daj5H-0006wJ-LG
	for grub-devel@gnu.org; Thu, 27 Jul 2017 09:44:12 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1799295AbdG0NoI (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 27 Jul 2017 15:44:08 +0200
Date: Thu, 27 Jul 2017 15:44:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org, pjones@redhat.com
Cc: Rob Clark <rclark@redhat.com>
Subject: Re: [PATCH] Fix a segfault in lsefi
Message-ID: <20170727134408.GB25491@router-fw-old.local.net-space.pl>
References: <20170719194741.8800-1-pjones@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170719194741.8800-1-pjones@redhat.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 27 Jul 2017 13:44:16 -0000

On Wed, Jul 19, 2017 at 03:47:41PM -0400, Peter Jones wrote:
> From: Rob Clark <rclark@redhat.com>
>
> when protocols_per_handle returns error, we can't use the pointers we
> passed to it, and that includes trusting num_protocols.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>

LGTM, if there are no objections I will apply it next week.

Daniel

