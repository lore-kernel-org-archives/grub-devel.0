Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kp9Zn-0006yd-BR
	for mharc-grub-devel@gnu.org; Tue, 15 Dec 2020 07:37:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41952)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kp9Zl-0006vZ-Uz
 for grub-devel@gnu.org; Tue, 15 Dec 2020 07:37:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:56822)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kp9Zi-0000CR-6j
 for grub-devel@gnu.org; Tue, 15 Dec 2020 07:37:08 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45002 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S171334AbgLOMg4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 15 Dec 2020 13:36:56 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 15 Dec 2020 13:36:54 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: mchang@suse.com
Cc: grub-devel@gnu.org, Javier Martinez Canillas <javierm@redhat.com>,
 Marco A Benatto <mbenatto@redhat.com>,
 Ignat Korchagin <ignat@cloudflare.com>, Leif Lindholm <leif@nuviainc.com>
Subject: Re: [PATCH 8/9] efi: Only register shim_lock verifier if shim_lock
 protocol is found and SB enabled
Message-ID: <20201215123654.phdxaayfmi2akhup@tomti.i.net-space.pl>
References: <20201203150151.848077-1-javierm@redhat.com>
 <20201203150151.848077-9-javierm@redhat.com>
 <20201208022003.GA5427@mercury>
 <20201210165053.mj3bop5uu6pbcjlo@tomti.i.net-space.pl>
 <20201214135045.GA22092@mercury>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20201214135045.GA22092@mercury>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 15 Dec 2020 12:37:10 -0000

On Mon, Dec 14, 2020 at 09:50:45PM +0800, Michael Chang via Grub-devel wrote:
> On Thu, Dec 10, 2020 at 05:50:53PM +0100, Daniel Kiper wrote:
> > On Tue, Dec 08, 2020 at 10:20:03AM +0800, Michael Chang via Grub-devel wrote:
> > > On Thu, Dec 03, 2020 at 04:01:49PM +0100, Javier Martinez Canillas wrote:
> > > > The shim_lock module registers a verifier to call shim's verify, but the
> > > > handler is registered even when the shim_lock protocol was not installed.
> > > >
> > > > This doesn't cause a NULL pointer dereference in shim_lock_write() because
> > > > the shim_lock_init() function just returns GRUB_ERR_NONE if sl isn't set.
> > > >
> > > > But in that case there's no point to even register the shim_lock verifier
> > > > since won't do anything. Additionally, it is only useful when Secure Boot
> > > > is enabled.
> > > >
> > > > Finally, don't assume that the shim_lock protocol will always be present
> > > > when the shim_lock_write() function is called, and check for it on every
> > > > call to this function.
> > > >
> > > > Reported-by: Michael Chang <mchang@suse.com>
> > >
> > > To complete the information here, this fixed the problem I tried to
> > > solve before, but in a more elegant way. :)
> > >
> > > https://www.mail-archive.com/grub-devel@gnu.org/msg30738.html
> > >
> > > Thank you to work on the patch.
> >
> > You are welcome!
> >
> > May I add your Tested-by do this patch?
>
> Sure you can. I have verified that it solved the problem, despite for

Thanks for confirmation but unfortunately I pushed the patches last week.

> the unexpected build error.
>
> ../../grub-core/commands/efi/shim_lock.c:121:21: error: implicit declaration of function ‘grub_efi_get_secureboot’; did you mean ‘grub_efi_get_device_path’? [-Werror=implicit-function-declaration]
>   121 |   if (sl == NULL || grub_efi_get_secureboot () != GRUB_EFI_SECUREBOOT_MODE_ENABLED)
>
> FWIW, the trivial patch I use to get around above build error is
> included.

Yeah, I spotted the same and fixed it before pushing the patches.

Anyway, thank you for doing the tests.

Daniel

