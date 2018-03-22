Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ez0jr-0002Uu-1m
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2018 09:58:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52520)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ez0jm-0002RZ-3P
	for grub-devel@gnu.org; Thu, 22 Mar 2018 09:58:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ez0ji-0001Ak-TB
	for grub-devel@gnu.org; Thu, 22 Mar 2018 09:58:38 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:56154)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1ez0ji-00019q-HL
	for grub-devel@gnu.org; Thu, 22 Mar 2018 09:58:34 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1833260AbeCVN4U (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 22 Mar 2018 14:56:20 +0100
Date: Thu, 22 Mar 2018 14:56:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: nvinson234@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [GRUB PARTUUID PATCH V6 4/4] Update grub script template files
Message-ID: <20180322135620.GE7226@router-fw-old.local.net-space.pl>
References: <cover.1521398887.git.nvinson234@gmail.com>
	<5924a868861ba81b76bf71b4e39503669e8d7dad.1521398887.git.nvinson234@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5924a868861ba81b76bf71b4e39503669e8d7dad.1521398887.git.nvinson234@gmail.com>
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
X-List-Received-Date: Thu, 22 Mar 2018 13:58:42 -0000

On Sun, Mar 18, 2018 at 12:06:03PM -0700, Nicholas Vinson wrote:
> Update grub-mkconfig.in and 10_linux.in to support grub-probe's new
> partuuid target.  Update grub.texi documenation.
>
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
> ---
>  docs/grub.texi          |  9 +++++++++
>  util/grub-mkconfig.in   |  3 +++
>  util/grub.d/10_linux.in | 12 +++++++++---
>  3 files changed, 21 insertions(+), 3 deletions(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 65b4bbeda..b6a44eb6b 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -1424,6 +1424,15 @@ the Linux kernel, using a @samp{root=UUID=...} kernel parameter.  This is
>  usually more reliable, but in some cases it may not be appropriate.  To
>  disable the use of UUIDs, set this option to @samp{true}.
>
> +@item GRUB_ENABLE_LINUX_PARTUUID
> +Setting this option to @samp{true} changes the behavior of
> +@command{grub-mkconfig} so that it identifies the device containing the root
> +filesystem by the partition UUID via the @samp{root=PARTUUID=...} kernel
> +parameter.  This is desirable for Linux systems where identifying the root
> +filesystem by its filesystem UUID or device name is imappropriate.  However,

s/imappropriate/inappropriate/

> +this option is only supported in Linux kernel versions least 2.6.37 (3.10 for

s/least/at least/?

Otherwise LGTM.

Daniel

