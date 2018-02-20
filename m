Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eo9JW-0004co-En
	for mharc-grub-devel@gnu.org; Tue, 20 Feb 2018 09:54:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60953)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eo9JQ-0004ar-IW
	for grub-devel@gnu.org; Tue, 20 Feb 2018 09:54:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eo9JN-0002Mp-U7
	for grub-devel@gnu.org; Tue, 20 Feb 2018 09:54:32 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:42042)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1eo9JN-0002HN-JN
	for grub-devel@gnu.org; Tue, 20 Feb 2018 09:54:29 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828108AbeBTOv7 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 20 Feb 2018 15:51:59 +0100
Date: Tue, 20 Feb 2018 15:51:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: pjones@redhat.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] .mod files: Strip annobin annotations and .eh_frame,
	and their relocations
Message-ID: <20180220145159.GB29532@router-fw-old.local.net-space.pl>
References: <20180131162700.21473-1-pjones@redhat.com>
	<20180131162700.21473-2-pjones@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180131162700.21473-2-pjones@redhat.com>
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
X-List-Received-Date: Tue, 20 Feb 2018 14:54:33 -0000

On Wed, Jan 31, 2018 at 11:27:00AM -0500, Peter Jones wrote:
> This way debuginfo built from the .module will still include this
> information, but the final result won't have the data we don't actually
> need in the modules, either on-disk, loaded at runtime, or in prebuilt
> images.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

I suppose that I can apply this patch without patch 1
but I would like to be sure... So?

Daniel

