Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNCQK-00030d-6a
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2019 04:55:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51881)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iNCQF-0002tE-El
 for grub-devel@gnu.org; Wed, 23 Oct 2019 04:55:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iNCQD-0000YO-DM
 for grub-devel@gnu.org; Wed, 23 Oct 2019 04:55:15 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56096)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iNCQB-0000VC-Ia
 for grub-devel@gnu.org; Wed, 23 Oct 2019 04:55:13 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33614 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1929494AbfJWIzC (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 23 Oct 2019 10:55:02 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 23 Oct 2019 10:55:00 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v3] Add GRUB_DISABLE_UUID
Message-ID: <20191023085500.7a36kkljuliufsgt@tomti.i.net-space.pl>
References: <20191022084428.5974-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191022084428.5974-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 23 Oct 2019 08:55:17 -0000

Adding Nicholas...

On Tue, Oct 22, 2019 at 10:44:28AM +0200, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> The grub-mkconfig and 10_linux scripts by default attempt to use a UUID to
> set the root kernel command line parameter and the $root GRUB environment
> variable.
>
> The former can be disabled by setting the GRUB_DISABLE_LINUX_UUID variable
> to "true", but there is currently no way to disable the latter.
>
> The generated grub config uses the search command with the --fs-uuid option
> to find the device that has to be set as $root, i.e:
>
>  search --no-floppy --fs-uuid --set=root ...
>
> This is usually more reliable but in some cases it may not be appropriate,
> so this patch introduces a new GRUB_DISABLE_UUID variable that can be used
> to disable searching for the $root device by filesystem UUID.
>
> When disabled, the $root device will be set to the value specified in the
> device.map as found by the grub-probe --target=compatibility_hint option.
>
> When setting GRUB_DISABLE_UUID=true, the GRUB_DISABLE_LINUX_UUID and
> GRUB_DISABLE_LINUX_PARTUUID variables will also be set to "true" unless
> these have been explicitly set to "false".
>
> That way, the GRUB_DISABLE_UUID variable can be used to force using the
> device names for both GRUB and Linux.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Nicholas, are you OK with that patch right now? If yes and you could
add your RB that would be perfect.

> ---
>
> Changes in v3:
> - Make the patch more consistent with the logic in commit 51be3372ec8
>   ("templates: Update grub script template files").
> - Add Reviewed-by tag from Daniel Kiper.
>
> Changes in v2:
> - Explain better in the commit message why the GRUB_DISABLE_UUID variable
>   is needed and the difference with the existing GRUB_DISABLE_LINUX_UUID/
>   GRUB_DISABLE_LINUX_PARTUUID variables.
> - Remove logic that disabled setting the root cmdline param to either the
>   filesystem UUID or partition UUID and instead use the existing variables
>   to disable this.
>
>  docs/grub.texi            |  9 +++++++++
>  util/grub-mkconfig.in     | 10 ++++++++++
>  util/grub-mkconfig_lib.in |  4 ++--
>  3 files changed, 21 insertions(+), 2 deletions(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index d788efe440f..c25ab7a5fe7 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -1441,6 +1441,15 @@ enable the use of partition UUIDs, set this option to @samp{false}.
>  If this option is set to @samp{true}, disable the generation of recovery
>  mode menu entries.
>
> +@item GRUB_DISABLE_UUID
> +Normally, @command{grub-mkconfig} will generate menu entries that use
> +universally-unique identifiers (UUIDs) to identify various filesystems to
> +search for files.  This is usually more reliable, but in some cases it may
> +not be appropriate.  To disable this use of UUIDs, set this option to
> +@samp{true}. Setting this option to @samp{true}, will also set the options
> +@samp{GRUB_DISABLE_LINUX_UUID} and @samp{GRUB_DISABLE_LINUX_PARTUUID} to
> +@samp{true}, unless they have been explicilty set to @samp{false}.
> +
>  @item GRUB_VIDEO_BACKEND
>  If graphical video support is required, either because the @samp{gfxterm}
>  graphical terminal is in use or because @samp{GRUB_GFXPAYLOAD_LINUX} is set,
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index a6ce375ed18..fb7fd4902f4 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -158,6 +158,15 @@ if test -f ${sysconfdir}/default/grub ; then
>    . ${sysconfdir}/default/grub
>  fi
>
> +if [ "x${GRUB_DISABLE_UUID}" = "xtrue" ]; then
> +  if [ -z "${GRUB_DISABLE_LINUX_UUID}" ]; then
> +    GRUB_DISABLE_LINUX_UUID="true"
> +  fi
> +  if [ -z "${GRUB_DISABLE_LINUX_PARTUUID}" ]; then
> +    GRUB_DISABLE_LINUX_PARTUUID="true"
> +  fi
> +fi
> +
>  # XXX: should this be deprecated at some point?
>  if [ "x${GRUB_TERMINAL}" != "x" ] ; then
>    GRUB_TERMINAL_INPUT="${GRUB_TERMINAL}"
> @@ -227,6 +236,7 @@ export GRUB_DEFAULT \
>    GRUB_DISABLE_LINUX_UUID \
>    GRUB_DISABLE_LINUX_PARTUUID \
>    GRUB_DISABLE_RECOVERY \
> +  GRUB_DISABLE_UUID \

I will move this before GRUB_DISABLE_LINUX_UUID before committing.
I hope this is not a problem for you.

Daniel

