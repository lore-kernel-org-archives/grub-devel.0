Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nPTnP-0007a9-Be
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2022 13:33:55 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37890)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nPTnN-0007Ur-0b
 for grub-devel@gnu.org; Wed, 02 Mar 2022 13:33:53 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43332)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nPTnL-0000ia-5H
 for grub-devel@gnu.org; Wed, 02 Mar 2022 13:33:52 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43050 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1970757AbiCBSdq (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 2 Mar 2022 19:33:46 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Mar 2022 19:33:44 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Robbie Harwood <rharwood@redhat.com>
Subject: Re: [PATCH v6 4/5] Drop gnulib no-abort.patch
Message-ID: <20220302183344.gqeb2xlyvaw4iav3@tomti.i.net-space.pl>
References: <20220224183720.1016021-1-rharwood@redhat.com>
 <20220224183720.1016021-5-rharwood@redhat.com>
 <20220302170011.ox3srdpiv3utvzw5@tomti.i.net-space.pl>
 <20220302120733.036b5c79@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220302120733.036b5c79@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Wed, 02 Mar 2022 18:33:53 -0000

On Wed, Mar 02, 2022 at 12:07:33PM -0600, Glenn Washburn wrote:
> On Wed, 2 Mar 2022 18:00:11 +0100
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Thu, Feb 24, 2022 at 01:37:19PM -0500, Robbie Harwood wrote:
> > > Originally added in db7337a3d353a817ffe9eb4a3702120527100be9, this
> > > patched out all relevant invocations of abort() in gnulib.  While it was
> > > not documented why at the time, testing suggests that there's no abort()
> > > implementation available for gnulib to use.
> > >
> > > gnulib's position is that the use of abort() is correct here, since it
> > > happens when input violates a "shall" from POSIX.  Additionally, the
> > > code in question is probably not reachable.  Since abort() is more
> > > friendly to user-space, they prefer to make no change, so we can just
> > > carry a define instead.  (Suggested by Paul Eggert.)
> > >
> > > Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> > > ---
> > >  bootstrap.conf                              |  2 +-
> > >  conf/Makefile.extra-dist                    |  1 -
> > >  config.h.in                                 |  3 +++
> > >  grub-core/lib/gnulib-patches/no-abort.patch | 26 ---------------------
> > >  4 files changed, 4 insertions(+), 28 deletions(-)
> > >  delete mode 100644 grub-core/lib/gnulib-patches/no-abort.patch
> > >
> > > diff --git a/bootstrap.conf b/bootstrap.conf
> > > index 21a8cf15d..71acbeeb1 100644
> > > --- a/bootstrap.conf
> > > +++ b/bootstrap.conf
> > > @@ -82,7 +82,7 @@ cp -a INSTALL INSTALL.grub
> > >  bootstrap_post_import_hook () {
> > >    set -e
> > >    for patchname in fix-null-deref fix-null-state-deref fix-regcomp-uninit-token \
> > > -      fix-regexec-null-deref fix-uninit-structure fix-unused-value fix-width no-abort; do
> > > +      fix-regexec-null-deref fix-uninit-structure fix-unused-value fix-width; do
> > >      patch -d grub-core/lib/gnulib -p2 \
> > >        < "grub-core/lib/gnulib-patches/$patchname.patch"
> > >    done
> > > diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
> > > index 15a9b74e9..4ddc3c8f7 100644
> > > --- a/conf/Makefile.extra-dist
> > > +++ b/conf/Makefile.extra-dist
> > > @@ -35,7 +35,6 @@ EXTRA_DIST += grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch
> > >  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-uninit-structure.patch
> > >  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-unused-value.patch
> > >  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-width.patch
> > > -EXTRA_DIST += grub-core/lib/gnulib-patches/no-abort.patch
> > >
> > >  EXTRA_DIST += grub-core/lib/libgcrypt
> > >  EXTRA_DIST += grub-core/lib/libgcrypt-grub/mpi/generic
> > > diff --git a/config.h.in b/config.h.in
> > > index 965eaffce..a1f2b63e6 100644
> > > --- a/config.h.in
> > > +++ b/config.h.in
> > > @@ -66,6 +66,9 @@
> > >
> > >  #  ifndef _GL_INLINE_HEADER_BEGIN
> > >  #    define _GL_ATTRIBUTE_CONST __attribute__ ((const))
> > > +
> > > +/* We don't have an abort() for gnulib to call in regexp. */
> > > +#    define abort __builtin_unreachable
> >
> > There are more abort() calls in the gnulib than just regexp one. So,
> > I think this definition is wrong. IMO we should print an error message
> > if possible and jump into endless loop or use __builtin_trap() to safely
> > reboot the machine.
>
> Is it naive to think we can use grub_abort()?

Yeah, it is. Please take a look at v7.

Daniel

