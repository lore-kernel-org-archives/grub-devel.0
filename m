Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jT2Ru-0005gq-Oh
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2020 08:01:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:32924)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jT2Rs-0005fm-OX
 for grub-devel@gnu.org; Mon, 27 Apr 2020 08:01:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jT2Rr-0007Jk-0j
 for grub-devel@gnu.org; Mon, 27 Apr 2020 08:01:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38743)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jT2Rq-0007GB-Ji
 for grub-devel@gnu.org; Mon, 27 Apr 2020 08:01:18 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37466 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S999162AbgD0MA6 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 27 Apr 2020 14:00:58 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 27 Apr 2020 14:00:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: matorola@gmail.com, Mike Gilbert <floppym@gentoo.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: Re: [PATCH] Don't run f2fs test on systems with PAGE_SIZE > 4KB
Message-ID: <20200427120055.ndtarynynf4ezwz2@tomti.i.net-space.pl>
References: <20190730081105.GA19472@yogzotot>
 <c428d464-416c-4d2e-4d57-e7a26f8c69dd@physik.fu-berlin.de>
 <CADxRZqxsMWxdJDecGavZr4p0rNdhDEQ-shW=s0R1SNUUQcODEw@mail.gmail.com>
 <CADxRZqyJms92WAFVdSWR-zBxFy4uC_xFZv0hbASLaZnASrv6RA@mail.gmail.com>
 <CAJ0EP43jYrQMS3pnmOr8XbSZQ26S4Nb7g9QhkDXs4dYAPRSF5Q@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJ0EP43jYrQMS3pnmOr8XbSZQ26S4Nb7g9QhkDXs4dYAPRSF5Q@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/27 07:01:20
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Mon, 27 Apr 2020 12:01:21 -0000

On Sun, Apr 26, 2020 at 12:53:35AM -0400, Mike Gilbert wrote:
> On Thu, Apr 23, 2020 at 5:10 AM Anatoly Pugachev <matorola@gmail.com> wrote:
> >
> > On Tue, Jul 30, 2019 at 3:10 PM Anatoly Pugachev <matorola@gmail.com> wrote:
> > >
> > > On Tue, Jul 30, 2019 at 1:00 PM John Paul Adrian Glaubitz
> > > <glaubitz@physik.fu-berlin.de> wrote:
> > > > On 7/30/19 10:11 AM, Anatoly Pugachev wrote:
> > > > > don't run f2fs test on systems with PAGE_SIZE > 4096 bytes.
> > > > > Since f2fs is not supported on this systems (can't mount f2fs filesystem).
> > > >
> > > > Some spelling fixes and re-phrasing suggestion:
> > > >
> > > > > Don't run f2fs tests on systems with PAGE_SIZE > 4096 bytes since f2fs
> > > > > is not supported on these systems and mounting a f2fs filesystems fails.
> > > >
> > > > And:
> > > >
> > > > +PAGE_SIZE=$(getconf PAGE_SIZE)
> > > > +F2FS_BLKSIZE=4096
> > > > +if [ $PAGE_SIZE > $F2FS_BLKSIZE ]; then
>
> This code does not do what you think it does. It runs the command "[
> $PAGE_SIZE" and pipes the output to a file called "4096". The
> resulting status will always be 0 (success).
>
> You probably want to use "-gt" in place of ">".
>
> if [ $PAGE_SIZE -gt $F2FS_BLKSIZE ]; then

Ugh... Good point! I missed that somehow.

Anatoly, please take into account Mike's and mine comments and repost
the patch.

Daniel

