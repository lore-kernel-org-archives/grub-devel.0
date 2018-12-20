Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gZwvq-0003K4-5T
	for mharc-grub-devel@gnu.org; Thu, 20 Dec 2018 06:56:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49780)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gZwvl-0003II-Po
	for grub-devel@gnu.org; Thu, 20 Dec 2018 06:56:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gZwva-000422-Jc
	for grub-devel@gnu.org; Thu, 20 Dec 2018 06:55:53 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:50194)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gZwvY-0003zl-Nf
	for grub-devel@gnu.org; Thu, 20 Dec 2018 06:55:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36180 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1880646AbeLTLxv (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 20 Dec 2018 12:53:51 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 20 Dec 2018 12:53:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Jeff Norden <jeff@math.tntech.edu>
Cc: grub-devel@gnu.org
Subject: Re: Proposed PATCH to allow control of the kernel ordering in grub.cfg
Message-ID: <20181220115349.sza6zil6zn7n43wg@tomti.i.net-space.pl>
References: <fd1s6eypqq.fsf@norden.math.tntech.edu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fd1s6eypqq.fsf@norden.math.tntech.edu>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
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
X-List-Received-Date: Thu, 20 Dec 2018 11:56:01 -0000

Hi Jeff,

On Wed, Dec 19, 2018 at 12:50:21AM -0600, Jeff Norden wrote:
> Greetings.
>
> The small patch below adds a new variable (for use by 10_linux) that
> allows you to tweak the ordering of kernels in grub.cfg
>
> When the 10_linux script finds more than one installed kernel, it orders
> them by version number.  If you have several kernels, the one with the
> highest version might be one you are trying out, but not the one that
> you want to use most of the time.
>
> The patch below adds a new /etc/default/grub variable for use by 10_linux.
> The line
>   GRUB_PREFERRED_KERNEL="4.14"
> will cause the 4.14 kernel to be listed before any others.  In particular,
> 4.14 will be the kernel used for the top-level "simple" menu entry.  If
> GRUB_PREFERRED_KERNEL is not set, then the behavior of 10_linux isn't changed.
>
> Background: I've been trying out manjaro lately, which has a nice gui
> for installing multiple kernels.  I discovered that 4.19 wasn't
> interacting well with my video card.  I got tired of having to
> drill-down to the 4.14 kernel entry on each re-boot.  But I wanted to
> keep 4.19 installed so that I could try it out after updates (and maybe
> try to isolate the problem in my "spare" time).
>
> I could have used the GRUB_DEFAULT variable, but that would mean
> disabling GRUB_SAVEDEFAULT, and another member of my household uses the
> windows partition on this computer :-(.  Also, GRUB_DEFAULT would need
> to be adjusted if/when other kernels are added/deleted.
>
> I've been using the attached patch for a month or so with no problems
> (the kernel has been updated and grub.cfg has been re-build several
> times).  Right now, I've have the GRUB_PREFERRED_KERNEL="4.14" line
> commented out (the video problem is fixed - not by me), and the modified
> 10_linux works fine in this mode as well.

This looks like nice commit message. So, please rebase your patch on
latest GRUB2 master branch and repost it using "git format-patch" and
"git send-email". And please do not forget to add your Signed-off-by.
You can check how the commit message should look like using "git log"
in the GRUB2 master branch.

And some minor comments below...

> Thanks,
> -Jeff Norden
>
> ==== cut here ====x snip x=====
>
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index 4532266be..f2dea11e9 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -193,7 +193,14 @@ submenu_indentation=""
>
>  is_top_level=true
>  while [ "x$list" != "x" ] ; do
> -  linux=`version_find_latest $list`
> +  linux=""
> +  if [ "x${GRUB_PREFERRED_KERNEL}" != "x" ]; then
> +    linux=`echo $list | tr ' ' '\n' | grep "${GRUB_PREFERRED_KERNEL}" | tr '\n' ' '`

s/grep/egrep/? And you do not need tr after grep.

> +  fi
> +  if [ "x$linux" = "x" ]; then
> +    linux=$list
> +  fi
> +  linux=`version_find_latest $linux`
>    gettext_printf "Found linux image: %s\n" "$linux" >&2
>    basename=`basename $linux`
>    dirname=`dirname $linux`
>
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index 33332360e..8d6aecf22 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -238,7 +238,8 @@ export GRUB_DEFAULT \
>    GRUB_ENABLE_CRYPTODISK \
>    GRUB_BADRAM \
>    GRUB_OS_PROBER_SKIP_LIST \
> -  GRUB_DISABLE_SUBMENU
> +  GRUB_DISABLE_SUBMENU \
> +  GRUB_PREFERRED_KERNEL
>
>  if test "x${grub_cfg}" != "x"; then
>    rm -f "${grub_cfg}.new"
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index ecaba9d5c..ac07a453f 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -1502,6 +1502,24 @@ and @samp{default} (@pxref{default}) environment variables as well as saved
>  default entry using @command{grub-set-default} and value used with
>  @command{grub-reboot}.
>
> +@item GRUB_PREFERRED_KERNEL
> +If this option is set, @command{grub-mkconfig} will list kernels that
> +match its value before others.  In particular, the ``top-level'' menu
> +entry (assuming submenus are enabled) will be the one with the highest
> +version number that matches @samp{GRUB_PREFERRED_KERNEL}.  For
> +example, @verb{|GRUB_PREFERRED_KERNEL="4.14"|} will put the 4.14 kernel
> +first in @file{grub.cfg}, even if newer kernel(s) are found.
> +
> +Matching is done via @command{grep} against the file name of the

s/grep/egrep/

Daniel

