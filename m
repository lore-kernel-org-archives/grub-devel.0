Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h98qt-00036F-Mc
	for mharc-grub-devel@gnu.org; Wed, 27 Mar 2019 09:44:23 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55630)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h98qs-00035r-1S
	for grub-devel@gnu.org; Wed, 27 Mar 2019 09:44:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h98qr-0004AP-1J
	for grub-devel@gnu.org; Wed, 27 Mar 2019 09:44:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60747)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h98qq-00049P-JO
	for grub-devel@gnu.org; Wed, 27 Mar 2019 09:44:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34170 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1901030AbfC0NoP (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 27 Mar 2019 14:44:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 27 Mar 2019 14:44:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Bruce Dubbs <bruce.dubbs@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB version numbering.
Message-ID: <20190327134412.qgdy5ajwoikyz4vo@tomti.i.net-space.pl>
References: <f82b1115-90ce-f2ba-7834-6455d05c66e1@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f82b1115-90ce-f2ba-7834-6455d05c66e1@gmail.com>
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
X-List-Received-Date: Wed, 27 Mar 2019 13:44:23 -0000

On Tue, Mar 26, 2019 at 11:32:36AM -0500, Bruce Dubbs wrote:
> I have been following the grub-devel list for many years.  It is my
> understanding that release of the next stable version of GRUB is imminent.
>
> That is great.  grub-1.99 was in 2011, grub-2.00 in 2012, and grub-2.02 in
> 2017.
>
> May I suggest that the number of changes introduced in the last two years
> indicate a more substantive number bump.  Generally most open source
> packages have a numbering scheme in the form of major.minor.patch.
>
> Would the changes introduced be sufficient to create the next stable version
> to be 3.0.0?  Or perhaps 2.1.0?  This would provide users an indication of
> the scope of the change just by looking at the version number. It would also
> encourage more rapid releases as new functionality is put into the package
> or bugs are fixed.

We have chatted among maintainers about that some time ago but finally
stated that change in versioning scheme may create more confusion than
it is worth of it. So, I can confirm more or less what Colin said: we
are not going to change versioning schema in the foreseeable future.

> Don't get me wrong.  Packages can release too frequently from my
> perspective.  Indeed, the Linux kernel outputs about two 'stable' releases a
> week.  That is hardly 'stable'.  For a package like GRUB, a release every
> six months on a schedule would be ideal, but that may not be best for this
> package.

We have chatted with many people about GRUB release frequency during
last FOSDEM. We are aware that we have to improve the release process
and probably change release cadence. However, this is not our top
priority for now. We are focusing on the release. Though I can promise
that we came back to the discussion and update the release process
accordingly.

> In any case, I appreciate and consideration you may give to this proposal.

Thank you for your input.

Daniel

