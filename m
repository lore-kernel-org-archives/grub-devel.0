Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c96R6-0007et-1u
	for mharc-grub-devel@gnu.org; Tue, 22 Nov 2016 03:28:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36397)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c96R3-0007eb-7l
	for grub-devel@gnu.org; Tue, 22 Nov 2016 03:28:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c96Qz-0005xq-3p
	for grub-devel@gnu.org; Tue, 22 Nov 2016 03:28:13 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:54313)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c96Qy-0005x1-Ne
	for grub-devel@gnu.org; Tue, 22 Nov 2016 03:28:09 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1672510AbcKVI2G (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 22 Nov 2016 09:28:06 +0100
Date: Tue, 22 Nov 2016 09:28:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: ignat@cloudflare.com, grub-devel@gnu.org
Cc: jonmccune@google.com, arvidjaar@gmail.com, dkiper@net-space.pl
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
	(repost)
Message-ID: <20161122082806.GB4706@router-fw-old.local.net-space.pl>
References: <1479470408-33746-1-git-send-email-ignat@cloudflare.com>
	<20161121144556.GC22877@router-fw-old.local.net-space.pl>
	<CADtfRCWc2tVTHn3_MRZUkCzP-AkzYij=wuQ=VikJk3JdNoC0HQ@mail.gmail.com>
	<CALrw=nFoW59MfsVzx9yJqHqTVNO0JhbuT=h7qG+mzOsk_=PhvA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CALrw=nFoW59MfsVzx9yJqHqTVNO0JhbuT=h7qG+mzOsk_=PhvA@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Tue, 22 Nov 2016 08:28:14 -0000

On Mon, Nov 21, 2016 at 11:31:26PM +0100, Ignat Korchagin wrote:
> On Mon, Nov 21, 2016 at 6:56 PM, Jon McCune <jonmccune@google.com> wrote:
> > On Mon, Nov 21, 2016 at 6:45 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
> >>
> >> On Fri, Nov 18, 2016 at 12:00:08PM +0000, Ignat Korchagin wrote:
> >> > Reposting this, as requested by Daniel and rebasing on current tree.
> >> >
> >> > Currently GRUB2 verify logic searches PGP keyid only in unhashed
> >> > subpackets of PGP signature packet. As a result, signatures generated with
> >> > GoLang openpgp package (https://godoc.org/golang.org/x/crypto/openpgp) could
> >> > not be verified, because this package puts keyid in hashed subpackets and
> >> > GRUB code never initializes the keyid variable, therefore is not able to
> >> > find "verification key" with id 0x0.
> >
> >
> > I think it would be wise to include a brief argument citing the OpenPGP RFC
> > that this change is compliant. Compatibility with an existing implementation
> > is valuable, but let's make sure the appropriate code is being changed. (I
> > haven't looked carefully myself.)
> >
> > Thanks,
> > -Jon
> >
> >
>
> This change is compliant with RFC 4880. According to p 5.2.3 only
> "Signature Creation Time" subpacket "MUST be present in the hashed
> area". All other subpacket types may be present either in hashed or
> unhashed areas. Currently, GRUB assumes, that the "Issuer" subpacket
> is in unhashed area (by default put there by gpg tool), but other PGP
> implementations like (https://godoc.org/golang.org/x/crypto/openpgp)
> may put it in the hashed area.

Please add this to commit message.

Daniel

