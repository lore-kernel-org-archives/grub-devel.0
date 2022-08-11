Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMCbe-0001Vp-HL
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 14:08:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52794)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oMCbc-0001UY-Oj
 for grub-devel@gnu.org; Thu, 11 Aug 2022 14:08:28 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:32931)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oMCbb-0000YP-4e
 for grub-devel@gnu.org; Thu, 11 Aug 2022 14:08:28 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43052 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2150644AbiHKSIY (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 11 Aug 2022 20:08:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 11 Aug 2022 20:08:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, Raymund Will <rw@suse.com>,
 John Jolly <jjolly@suse.com>, Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v2 1/1] Add support for grub-emu to kexec Linux menu
 entries
Message-ID: <20220811180820.asy5a4h5rh3vfr4y@tomti.i.net-space.pl>
References: <20220719203934.319797-1-rharwood@redhat.com>
 <20220803152639.cne3dtxofhqakjqr@tomti.i.net-space.pl>
 <jlgiln2lg01.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <jlgiln2lg01.fsf@redhat.com>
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
X-List-Received-Date: Thu, 11 Aug 2022 18:08:29 -0000

On Mon, Aug 08, 2022 at 02:58:06PM -0400, Robbie Harwood wrote:
> Daniel Kiper <dkiper@net-space.pl> writes:
>
> > On Tue, Jul 19, 2022 at 04:39:34PM -0400, Robbie Harwood wrote:
> >
> >> +static grub_err_t
> >> +grub_linux_boot (void)
> >> +{
> >> +  grub_err_t rc = GRUB_ERR_NONE;
> >> +  char *initrd_param;
> >> +  const char *kexec[] = { "kexec", "-l", kernel_path, boot_cmdline, NULL, NULL };
> >> +  const char *systemctl[] = { "systemctl", "kexec", NULL };
> >
> > I would prefer if we do not hardcode these commands. E.g. kexec
> > command has many options which can be useful for debugging. If we
> > hardcode the command here we cannot use these options.
>
> Can you clarify what you would like to see instead?  I'm not sure what
> the alternative would be.

E.g. grub.cfg could contain:

set kexec_load_cmd=/sbin/kexec
set kexec_load_opts='-l'

Then GRUB should replace "linux" command with combined kexec_load_cmd,
kexec_load_opts, boot_cmdline, etc. Of course we can assume some reasonable
defaults if kexec_load_cmd and/or kexec_load_opts variables are not present.

> >> +  rc = grub_util_exec (systemctl);
> >> +
> >> +  if (rc == GRUB_ERR_NONE)
> >> +    return rc;
> >> +
> >> +  grub_error (rc, N_("Error trying to perform 'systemctl kexec'"));
> >> +
> >> +  /* need to check read-only root before resetting hard!? */
> >> +  grub_dprintf ("linux", "Performing 'kexec -e -x'");
> >
> > I would really do not fall back to 'kexec -e' by default. It is too
> > dangerous. And again I would not hardcode this command too.
>
> Same question as above regarding the alternative... also, can you

set kexec_exec_cmd=/bin/systemctl
set kexec_exec_opts=kexec

set kexec_exec_force_cmd=/sbin/kexec
set kexec_exec_force_opts='-e -x'

Etc...

Maybe names are not perfect but I hope you know what I mean...

> elaborate on the danger you see here?

The "kexec -e" executes the new kernel immediately without unmounting/remounting
filesystems, etc. So, ... I think this feature should be disabled by default.
If somebody knows what is doing then they should be able to enable it, e.g.,
by setting a GRUB env variable.

> >> +    grub_fatal (N_("Use '"PACKAGE"-emu --kexec' to force a system restart."));
> >> +
> >> +  grub_dprintf ("linux", "Performing 'systemctl kexec' (%s) ",
> >> +		(kexecute==1) ? "do-or-die" : "just-in-case");
> >
> > s/kexecute==1/kexecute/
> >
> > Please be more consistent how you check kexecute.
>
> None of this is my code yet - I just rebased the existing patch - but
> I will make these and other requested changes :)  Thanks for the review;
> I'll cut another version once we resolve the conversations above.

Cool! Thank you!

Please do not forget about docs... :-)

Daniel

