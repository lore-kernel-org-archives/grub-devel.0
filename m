Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP3JV-0006Su-AC
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 07:03:41 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34668)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3JT-0006R5-5s
	for grub-devel@gnu.org; Fri, 10 May 2019 07:03:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3JQ-00077k-Gq
	for grub-devel@gnu.org; Fri, 10 May 2019 07:03:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38810)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hP3JP-00076y-Pt
	for grub-devel@gnu.org; Fri, 10 May 2019 07:03:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34074 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1906279AbfEJLDS (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 10 May 2019 13:03:18 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 10 May 2019 13:03:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@csgraf.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/8] travis: Run bootstrap instead of autogen.sh
Message-ID: <20190510110316.dkmrs6q7lrscwdca@tomti.i.net-space.pl>
References: <20190502065537.25636-1-agraf@csgraf.de>
	<20190502065537.25636-2-agraf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190502065537.25636-2-agraf@csgraf.de>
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
X-List-Received-Date: Fri, 10 May 2019 11:03:40 -0000

On Thu, May 02, 2019 at 08:55:30AM +0200, Alexander Graf wrote:
> Commit 35b909062e7b3 ("gnulib: Upgrade Gnulib and switch to bootstrap tool")
> changed the build flow from running ./autogen.sh to running ./bootstrap
> but missed to update .travis.yml. Adapt it accordingly.
>
> Fixes: 35b909062e7b3 ("gnulib: Upgrade Gnulib and switch to bootstrap tool")
> Signed-off-by: Alexander Graf <agraf@csgraf.de>
>
> ---
>
> v1 -> v2:
>
>   - use local gnulib copy (saves ~3m git checkout time)
> ---
>  .travis.yml | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/.travis.yml b/.travis.yml
> index 81de20fa3..6b8f97830 100644
> --- a/.travis.yml
> +++ b/.travis.yml
> @@ -18,6 +18,7 @@ addons:
>      - python
>      - qemu-system
>      - unifont
> +    - gnulib
>
>  env:
>    global:
> @@ -35,7 +36,11 @@ before_script:
>  script:
>    # Comments must be outside the command strings below, or the Travis parser
>    # will get confused.
> -  - ./autogen.sh
> +
> +  # The Ubuntu gnulib does not compile with gcc8, so only use it with the system compiler
> +  - if [ ! "$CROSS_TARGETS" ]; then rm -rf gnulib; ln -s /usr/share/gnulib; fi

I would not depend on it at all. Could you drop this and gnulib package
addition above?

Daniel

