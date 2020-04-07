Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLlvo-0000pr-K2
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2020 06:58:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47428)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jLlvm-0000kI-5J
 for grub-devel@gnu.org; Tue, 07 Apr 2020 06:58:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jLlvl-0007hd-3w
 for grub-devel@gnu.org; Tue, 07 Apr 2020 06:58:10 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:55668)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jLlvk-0007fE-Oj
 for grub-devel@gnu.org; Tue, 07 Apr 2020 06:58:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52940 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1948992AbgDGK6A (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 7 Apr 2020 12:58:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 7 Apr 2020 12:57:56 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: Olaf Hering <olaf@aepfle.de>, grub-devel@gnu.org, phcoder@gmail.com
Subject: Re: [PATCH] cmdline: pass kernel command line as verbatim
Message-ID: <20200407105756.4xtg4tbmjf3hupug@tomti.i.net-space.pl>
References: <20200404053140.10296-1-mchang@suse.com>
 <20200406091826.33f65f92.olaf@aepfle.de>
 <20200406085552.GA3819@mercury>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200406085552.GA3819@mercury>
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
X-List-Received-Date: Tue, 07 Apr 2020 10:58:11 -0000

On Mon, Apr 06, 2020 at 04:55:52PM +0800, Michael Chang wrote:
> On Mon, Apr 06, 2020 at 09:18:26AM +0200, Olaf Hering wrote:
> > Am Sat, 4 Apr 2020 13:31:40 +0800
> > schrieb Michael Chang <mchang@suse.com>:
> >
> > >  7 files changed, 229 insertions(+), 2 deletions(-)
> >
> > A lot of churn. It is called 'verbatim', yet it inserts extra characters in the output buffer.
>
> What verbatim means when people read that from the manual is really not
> up to me. Here my attempt was merely to fix problem as you did but
> mostly reflecting my own point of view. Afterall the table provided in
> the description can easily be used as reason to turn down the patch if
> it really not making sense on the premise that we have agreed on a real
> fix would be looking like, be it yours, mine or anyone else's proposal.
>
> > I'm still stunned why there is an argument about the obvious bugfix.
>
> It is absolutely bugfix, however any prospective impact on grub.cfg that
> a bugfix would introduce is always a thing for upstream to adopt it.

Michael, thank you for preparing the patch.

Olaf, Michael, I chatted with Vladimir and he told me that the commit
introducing the "issue" was deliberate change. I asked him to explain
here what problem it fixes and how to fix the breakage introduced by the
fix... Yeah... :-) Sadly as he told me the issue is complicated and the
real fix is not easy. Anyway, I hope that he will be able to chime in
soon and shed more light at this long standing problem. So, finally we
will be able to provide the solution...

Daniel

