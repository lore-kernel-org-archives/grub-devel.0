Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7fxr-0007wX-E7
	for mharc-grub-devel@gnu.org; Tue, 20 Dec 2022 11:59:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p7fxp-0007wK-1k
 for grub-devel@gnu.org; Tue, 20 Dec 2022 11:59:37 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p7fxh-0000lR-30
 for grub-devel@gnu.org; Tue, 20 Dec 2022 11:59:36 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40398 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2170781AbiLTQpv (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 20 Dec 2022 17:45:51 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 20 Dec 2022 17:45:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Marek =?iso-8859-1?Q?Marczykowski-G=F3recki?= 
 <marmarek@invisiblethingslab.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] templates/linux_xen: fix detecting xsm policy
Message-ID: <20221220164547.y7zax3nd24o3hslg@tomti.i.net-space.pl>
References: <20221213041235.2284811-1-marmarek@invisiblethingslab.com>
 <20221213120214.vnuz3x3egxkpgkwh@tomti.i.net-space.pl>
 <Y5jy+OPo4x5zBsRa@mail-itl>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <Y5jy+OPo4x5zBsRa@mail-itl>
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
X-List-Received-Date: Tue, 20 Dec 2022 16:59:37 -0000

On Tue, Dec 13, 2022 at 10:47:35PM +0100, Marek Marczykowski-Górecki wrote:
> On Tue, Dec 13, 2022 at 01:02:14PM +0100, Daniel Kiper wrote:
> > On Tue, Dec 13, 2022 at 05:12:35AM +0100, Marek Marczykowski-Górecki wrote:
> > > xsmpolicy variable was left set from previous function call. This
> > > resulted in all-but-first menu entries including XSM policy, even if it
> > > did not exist.
> > >
> > > Fix this by initializing the xenpolicy variable.
> > >
> > > Signed-off-by: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
> > > ---
> > >  util/grub.d/20_linux_xen.in | 1 +
> > >  1 file changed, 1 insertion(+)
> > >
> > > diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
> > > index c1ebd0953..e46b757da 100644
> > > --- a/util/grub.d/20_linux_xen.in
> > > +++ b/util/grub.d/20_linux_xen.in
> > > @@ -105,6 +105,7 @@ linux_entry_xsm ()
> > >    xsm="$7"
> > >    # If user wants to enable XSM support, make sure there's
> > >    # corresponding policy file.
> > > +  xenpolicy=
> >
> > Would not it be better to make this variable local? Or even better all
> > variables (and arguments) which are used in this function only?
>
> I considered that, but the script has #!/bin/sh, not #!/bin/bash. Isn't
> local a bash-specific feature?

Sadly you are right... :-( So, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

