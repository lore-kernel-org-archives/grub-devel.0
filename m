Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRbIG-0006CD-8Y
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2020 08:49:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34494)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRbIC-0006C1-UE
 for grub-devel@gnu.org; Thu, 23 Apr 2020 08:49:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRbI3-0003Hu-U2
 for grub-devel@gnu.org; Thu, 23 Apr 2020 08:49:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:57657)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jRbI3-0003DI-Hf
 for grub-devel@gnu.org; Thu, 23 Apr 2020 08:49:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52338 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1947240AbgDWKyq (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 23 Apr 2020 12:54:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 23 Apr 2020 12:54:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Anatoly Pugachev <matorola@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: Re: [PATCH] Don't run f2fs test on systems with PAGE_SIZE > 4KB
Message-ID: <20200423105443.hadq4zk3nn7k2a6a@tomti.i.net-space.pl>
References: <20190730081105.GA19472@yogzotot>
 <c428d464-416c-4d2e-4d57-e7a26f8c69dd@physik.fu-berlin.de>
 <CADxRZqxsMWxdJDecGavZr4p0rNdhDEQ-shW=s0R1SNUUQcODEw@mail.gmail.com>
 <CADxRZqyJms92WAFVdSWR-zBxFy4uC_xFZv0hbASLaZnASrv6RA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADxRZqyJms92WAFVdSWR-zBxFy4uC_xFZv0hbASLaZnASrv6RA@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/23 08:49:13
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
X-List-Received-Date: Thu, 23 Apr 2020 12:49:26 -0000

On Thu, Apr 23, 2020 at 12:10:07PM +0300, Anatoly Pugachev wrote:
> On Tue, Jul 30, 2019 at 3:10 PM Anatoly Pugachev <matorola@gmail.com> wrote:
> >
> > On Tue, Jul 30, 2019 at 1:00 PM John Paul Adrian Glaubitz
> > <glaubitz@physik.fu-berlin.de> wrote:
> > > On 7/30/19 10:11 AM, Anatoly Pugachev wrote:
> > > > don't run f2fs test on systems with PAGE_SIZE > 4096 bytes.
> > > > Since f2fs is not supported on this systems (can't mount f2fs filesystem).
> > >
> > > Some spelling fixes and re-phrasing suggestion:
> > >
> > > > Don't run f2fs tests on systems with PAGE_SIZE > 4096 bytes since f2fs
> > > > is not supported on these systems and mounting a f2fs filesystems fails.
> > >
> > > And:
> > >
> > > +PAGE_SIZE=$(getconf PAGE_SIZE)
> > > +F2FS_BLKSIZE=4096
> > > +if [ $PAGE_SIZE > $F2FS_BLKSIZE ]; then
> > > + printf "F2FS not supported on PAGE_SIZE(%d) != %d\n" $PAGE_SIZE $F2FS_BLKSIZE
> > >           ^^^^
> > >   I would write "f2fs" in lower case here for consistency with the rest of the script.
> > >
> > > + exit 77
> > > +fi
> >
> > Adrian,
> >
> > thanks. Attached v2 patch.
>
> Any chance this could be merged ? Thanks.

Sorry, somehow I have missed your patch. Next time please use
"git send-email ..." to send new patch in new thread. Then it
will be much easier to spot.

I will put all variables expansions into quotes. Just in case.

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

