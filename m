Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxAPy-00013n-4k
	for mharc-grub-devel@gnu.org; Tue, 04 Sep 2018 08:26:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42215)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxAPv-00011j-4w
	for grub-devel@gnu.org; Tue, 04 Sep 2018 08:26:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxAPs-0007PW-05
	for grub-devel@gnu.org; Tue, 04 Sep 2018 08:26:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43091)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fxAPr-0007OW-K6
	for grub-devel@gnu.org; Tue, 04 Sep 2018 08:26:43 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1864924AbeIDMXi (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 4 Sep 2018 14:23:38 +0200
Date: Tue, 4 Sep 2018 14:23:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: dann frazier <dann.frazier@canonical.com>
Cc: grub-devel@gnu.org, Colin Watson <cjwatson@ubuntu.com>,
	Jordan Uggla <jordan.uggla@gmail.com>
Subject: Re: [PATCH] grub-reboot: Warn when "for the next boot only" promise
	cannot be kept
Message-ID: <20180904122338.GA3761@router-fw-old.i.net-space.pl>
References: <20180817233344.GA5021@xps13.dannf>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180817233344.GA5021@xps13.dannf>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 04 Sep 2018 12:26:48 -0000

On Fri, Aug 17, 2018 at 05:33:44PM -0600, dann frazier wrote:
> The "for the next boot only" property of grub-reboot is dependent upon
> GRUB being able to clear the next_entry variable in the environment
> block. However, GRUB cannot write to devices using the diskfilter
> and lvm abstractions.
>
> Ref: https://lists.gnu.org/archive/html/grub-devel/2009-12/msg00276.html
> Ref: https://bugs.launchpad.net/bugs/788298
>
> Signed-off-by: dann frazier <dann.frazier@canonical.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

