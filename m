Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hSgtI-0008BV-Ty
	for mharc-grub-devel@gnu.org; Mon, 20 May 2019 07:55:40 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57020)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hSgtG-0008B7-9r
	for grub-devel@gnu.org; Mon, 20 May 2019 07:55:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hSgtF-0000Kd-AP
	for grub-devel@gnu.org; Mon, 20 May 2019 07:55:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60826)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hSgtE-0000JH-P7
	for grub-devel@gnu.org; Mon, 20 May 2019 07:55:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54238 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1904234AbfETLzd (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 20 May 2019 13:55:33 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 20 May 2019 13:55:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Bruce Dubbs <bruce.dubbs@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: gcc9.1 and f2fs
Message-ID: <20190520115531.jad533jnklxfeo5o@tomti.i.net-space.pl>
References: <CAFbqK8kGy1RuMOBMsqRRiOjX-eVYfru7WKyV27p+MqNpBAxWZQ@mail.gmail.com>
	<cb630a6f-4fcf-435e-c277-dae749661ba1@physik.fu-berlin.de>
	<20190517071320.GC31228@mazu>
	<52c54c16-1e5e-2fc4-7d67-cc01857f68d9@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <52c54c16-1e5e-2fc4-7d67-cc01857f68d9@gmail.com>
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
X-List-Received-Date: Mon, 20 May 2019 11:55:39 -0000

On Fri, May 17, 2019 at 12:12:31PM -0500, Bruce Dubbs wrote:
> On 5/17/19 2:13 AM, Michael Chang wrote:
> > Hello John,
> >
> > Except for lacking commit message and SOB, the fix is LGTM.
>
> [snip]
>
> > > ---
> > >   grub-core/fs/f2fs.c | 10 ++++++++++
> > >   1 file changed, 10 insertions(+)
> > >
> > > diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
> > > index 1cad2615f..0dd09bc23 100644
> > > --- a/grub-core/fs/f2fs.c
> > > +++ b/grub-core/fs/f2fs.c
> > > @@ -1235,6 +1235,12 @@ grub_f2fs_utf16_to_utf8 (grub_uint16_t *in_buf_le)
> > >     return out_buf;
> > >   }
> > > +
> > > +#if __GNUC__ >= 9
> > > +#pragma GCC diagnostic push
> > > +#pragma GCC diagnostic ignored "-Waddress-of-packed-member"
> > > +#endif
> > > +
> > >   static grub_err_t
> > >   grub_f2fs_label (grub_device_t device, char **label)
> > >   {
> > > @@ -1255,6 +1261,10 @@ grub_f2fs_label (grub_device_t device, char **label)
> > >     return grub_errno;
> > >   }
> > > +#if __GNUC__ >= 9
> > > +#pragma GCC diagnostic pop
> > > +#endif
> > > +
> > >   static grub_err_t
> > >   grub_f2fs_uuid (grub_device_t device, char **uuid)
> > >   {
>
> I would like to point out that it is not a good idea to make a stable
> release using -Werror as a default.  It is fine for development, but grub
> has traditionally taken a long time between stable releases (version 2.00
> was in 2012 and version 2.02 was in 2017).   After release, a new version of
> a compiler has a high probability of producing more warnings, which will
> break the build if using -Werrror.
>
> At linuxfromscratch we add --disable-werror, but it really shouldn't be
> needed.

Thank you for your notice but there was no plan to make -Werror as
a default. Michael sent better fix and now it is in the tree.

Daniel

