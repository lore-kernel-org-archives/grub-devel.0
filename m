Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j2Ctx-0001DC-Gk
	for mharc-grub-devel@gnu.org; Thu, 13 Feb 2020 06:43:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34157)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j2Ctu-0001CX-NQ
 for grub-devel@gnu.org; Thu, 13 Feb 2020 06:43:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j2Ctt-0002j2-M9
 for grub-devel@gnu.org; Thu, 13 Feb 2020 06:43:22 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36302)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j2Ctt-0002hC-BU
 for grub-devel@gnu.org; Thu, 13 Feb 2020 06:43:21 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59152 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1938414AbgBMLnD (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Feb 2020 12:43:03 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Feb 2020 12:42:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 gmazyland@gmail.com, leif@nuviainc.com, agraf@csgraf.de,
 pjones@redhat.com, mjg59@google.com, phcoder@gmail.com
Subject: Re: [PATCH 0/5] Support Argon2 KDF in LUKS2
Message-ID: <20200213114259.j5oalczscie6unyr@tomti.i.net-space.pl>
References: <cover.1580998938.git.ps@pks.im>
 <20200211215359.m7dpfsq45zssqvtq@tomti.i.net-space.pl>
 <20200212074749.GA4330@ncase>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200212074749.GA4330@ncase>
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
X-List-Received-Date: Thu, 13 Feb 2020 11:43:23 -0000

On Wed, Feb 12, 2020 at 08:47:49AM +0100, Patrick Steinhardt wrote:
> On Tue, Feb 11, 2020 at 10:53:59PM +0100, Daniel Kiper wrote:
> > >       GRUB's codebase. This included both stripping off unneeded
> > >       functionality as well as converting the code to use our own coding
> >
> > Stripping unneeded functionality is OK. However, I think that it does
> > not make sense to convert coding style to the GRUB one. Especially if we
> > do not do that for other modules. So, I would leave coding style in
> > Argon2 module as is and save your precious minutes for something more
> > productive... ;-)
>
>
> Fair enough, I'll send out a v2 with the original coding style. I
> thought as much when I was ready with v1, but was too lazy to do the
> work and change back the coding style.
>
> Anyway, to save myself another roundtrip: would you prefer to merge
> Argon2 functionality into a single file like I've done it right now or
> to retain the original set of files? The reason why I've opted for the
> latter is mainly to be able to annotate more functions as static.

I think that you should retain original set of files. And please add
a description to the docs/grub-dev.texi how to update Argon2 lib in
the future.

Daniel

