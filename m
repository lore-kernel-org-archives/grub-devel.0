Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h3gLN-0002d2-Vo
	for mharc-grub-devel@gnu.org; Tue, 12 Mar 2019 08:17:18 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38185)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h3gLL-0002aV-2z
	for grub-devel@gnu.org; Tue, 12 Mar 2019 08:17:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h3gLK-0007vI-FF
	for grub-devel@gnu.org; Tue, 12 Mar 2019 08:17:15 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:59896)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h3gLK-0007sS-2w
	for grub-devel@gnu.org; Tue, 12 Mar 2019 08:17:14 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34890 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1898892AbfCLMRB (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 12 Mar 2019 13:17:01 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 12 Mar 2019 13:16:55 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org, Russell Coker <russell@coker.com.au>,
	918700-forwarded@bugs.debian.org
Subject: Re: [PATCH] Save/restore CWD more reliably on Unix
Message-ID: <20190312121655.gxkeqcvsntoyugfu@tomti.i.net-space.pl>
References: <154695275386.14026.18156383182224295530.reportbug@liv>
	<20190309143717.zrkype4f2lewl42u@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190309143717.zrkype4f2lewl42u@riva.ucam.org>
User-Agent: NeoMutt/20170113 (1.7.2)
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
X-List-Received-Date: Tue, 12 Mar 2019 12:17:16 -0000

On Sat, Mar 09, 2019 at 02:37:17PM +0000, Colin Watson wrote:
> Various GRUB utilities fail if the current directory doesn't exist,
> because grub_find_device chdirs to a different directory and then fails
> when trying to chdir back.  Gnulib's save-cwd module uses fchdir instead
> when it can, avoiding this category of problem.
>
> Fixes Debian bug #918700.
>
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

