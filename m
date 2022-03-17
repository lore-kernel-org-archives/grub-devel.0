Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUyHF-0007G7-CH
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2022 18:07:25 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47988)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nUyHD-0007BA-Fp
 for grub-devel@gnu.org; Thu, 17 Mar 2022 18:07:23 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60160)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nUyH8-0007HY-JF
 for grub-devel@gnu.org; Thu, 17 Mar 2022 18:07:19 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36040 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2131377AbiCQWHO (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Mar 2022 23:07:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Mar 2022 23:07:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 development@efficientek.com, Robbie Harwood <rharwood@redhat.com>
Subject: Re: [PATCH 6/6] INSTALL: Add more cross-compiling Debian packages
Message-ID: <20220317220711.6qqqq7u2nl63s4eb@tomti.i.net-space.pl>
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
 <20220310233600.25910-7-daniel.kiper@oracle.com>
 <39992901-67c3-5b6d-267b-b2aa4f3aa728@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <39992901-67c3-5b6d-267b-b2aa4f3aa728@molgen.mpg.de>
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
X-List-Received-Date: Thu, 17 Mar 2022 22:07:23 -0000

Paul,

On Thu, Mar 17, 2022 at 07:02:22AM +0100, Paul Menzel wrote:
> Dear Daniel,
>
> Am 11.03.22 um 00:36 schrieb Daniel Kiper:
> > The mingw-w64-tools is especially important because with out it some
>
> without
>
> > Windows builds may fail due to lack of proper pkg-config.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >   INSTALL | 3 ++-
> >   1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/INSTALL b/INSTALL
> > index a64f63723..aff44f75c 100644
> > --- a/INSTALL
> > +++ b/INSTALL
> > @@ -52,7 +52,8 @@ need the following.
> >   Your distro may package cross-compiling toolchains such as the following
> >   incomplete list on Debian: gcc-aarch64-linux-gnu, gcc-arm-linux-gnueabihf,
> > -gcc-mipsel-linux-gnu, and mingw-w64.
> > +gcc-mips-linux-gnu, gcc-mipsel-linux-gnu, gcc-powerpc64-linux-gnu,
> > +gcc-riscv64-linux-gnu, gcc-sparc64-linux-gnu, mingw-w64 and mingw-w64-tools.
> >   More cross compiling toolchains can be found at the following trusted sites:
>
> Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>

Sadly I committed the patch earlier. So, I am not able to fix it right now.
Though thank you for review.

Daniel

