Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ecJFI-0004JU-Uq
	for mharc-grub-devel@gnu.org; Thu, 18 Jan 2018 18:05:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55386)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ecJFG-0004JF-PT
	for grub-devel@gnu.org; Thu, 18 Jan 2018 18:05:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ecJFD-0002ss-Bs
	for grub-devel@gnu.org; Thu, 18 Jan 2018 18:05:18 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:56741)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1ecJFC-0002rL-Rz
	for grub-devel@gnu.org; Thu, 18 Jan 2018 18:05:15 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1823744AbeARXFK (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 19 Jan 2018 00:05:10 +0100
Date: Fri, 19 Jan 2018 00:05:10 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: dann.frazier@canonical.com
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: Re: [PATCH] Keep the native terminal active when enabling gfxterm
Message-ID: <20180118230510.GA780@router-fw-old.local.net-space.pl>
References: <20180118185726.GA29273@xps13.dannf>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180118185726.GA29273@xps13.dannf>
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
X-List-Received-Date: Thu, 18 Jan 2018 23:05:20 -0000

On Thu, Jan 18, 2018 at 11:57:26AM -0700, dann frazier wrote:
> grub-mkconfig will set GRUB_TERMINAL_OUTPUT to "gfxterm" unless the user
> has overridden it. On EFI systems, this will stop output from going to the
> default "console" terminal. When the EFI fw console is configured to output to
> both serial and video, this will cause GRUB to only display on video - while
> continuing to accept input from both video and serial.
>
> Instead of switching from "console" to "gfxterm", let's output to both.

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply this next week.

Daniel

