Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oPAtb-00025b-Ni
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 18:55:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50900)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oPAtY-00022L-GH
 for grub-devel@gnu.org; Fri, 19 Aug 2022 18:55:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:54518)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oPAtW-0002la-DZ
 for grub-devel@gnu.org; Fri, 19 Aug 2022 18:55:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37570 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2155403AbiHSWzK (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Aug 2022 00:55:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Aug 2022 00:55:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Robbie Harwood <rharwood@redhat.com>, grub-devel@gnu.org,
 pmenzel@molgen.mpg.de, javierm@redhat.com
Subject: Re: [PATCH v4 5/5] Don't display a uefi-firmware entry if it's not
 supported
Message-ID: <20220819225508.imwjtvqrkiwew7xo@tomti.i.net-space.pl>
References: <20220818175013.82579-1-rharwood@redhat.com>
 <20220818175013.82579-6-rharwood@redhat.com>
 <20220819172619.777e928e@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220819172619.777e928e@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Aug 2022 22:55:18 -0000

On Fri, Aug 19, 2022 at 05:26:19PM -0500, Glenn Washburn wrote:
> On Thu, 18 Aug 2022 13:50:13 -0400
> Robbie Harwood <rharwood@redhat.com> wrote:
>
> > Add a new --is-supported option to commands/efi/efifwsetup and
> > conditionalize display on it.
> >
> > Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> > ---
> >  grub-core/commands/efi/efifwsetup.c | 3 +++
> >  util/grub.d/30_uefi-firmware.in     | 2 +-
> >  2 files changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/commands/efi/efifwsetup.c b/grub-core/commands/efi/efifwsetup.c
> > index cb4b6ff18c..53d23deea7 100644
> > --- a/grub-core/commands/efi/efifwsetup.c
> > +++ b/grub-core/commands/efi/efifwsetup.c
> > @@ -40,6 +40,9 @@ grub_cmd_fwsetup (grub_command_t cmd __attribute__ ((unused)),
> >    grub_size_t oi_size;
> >    static grub_efi_guid_t global = GRUB_EFI_GLOBAL_VARIABLE_GUID;
> >
> > +  if (argc >= 1 && grub_strcmp(args[0], "--is-supported") == 0)
> > +    return !efifwsetup_is_supported ();
> > +
> >    if (!efifwsetup_is_supported ())
> >  	  return grub_error (GRUB_ERR_INVALID_COMMAND,
> >  			     N_("reboot to firmware setup is not supported by the current firmware"));
> > diff --git a/util/grub.d/30_uefi-firmware.in b/util/grub.d/30_uefi-firmware.in
> > index b6041b55e2..78aef67d78 100644
> > --- a/util/grub.d/30_uefi-firmware.in
> > +++ b/util/grub.d/30_uefi-firmware.in
> > @@ -31,7 +31,7 @@ LABEL="UEFI Firmware Settings"
> >  gettext_printf "Adding boot menu entry for UEFI Firmware Settings ...\n" >&2
> >
> >  cat << EOF
> > -if [ "\$grub_platform" = "efi" ]; then
> > +if [ "\$grub_platform" = "efi" ] && fwsetup --is-supported; then
>
> I don't believe that grub currently supported the && syntax. I just
> tested and I'm getting syntax errors.
>
> Untested, but I believe the following should work:
>
>   fwsetup --is-supported
>   if [ "\$grub_platform" = "efi" -a "\$?" = "0" ]; then

Good point! I will fix it before push...

Daniel

