Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQYEC-0002Vx-UI
	for mharc-grub-devel@gnu.org; Tue, 14 May 2019 10:16:24 -0400
Received: from eggs.gnu.org ([209.51.188.92]:35037)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQYEA-0002QI-3i
	for grub-devel@gnu.org; Tue, 14 May 2019 10:16:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQYD2-0000Dg-9A
	for grub-devel@gnu.org; Tue, 14 May 2019 10:15:13 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:47197)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hQYD1-00008j-Ut
	for grub-devel@gnu.org; Tue, 14 May 2019 10:15:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40926 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1907908AbfENOPA (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 14 May 2019 16:15:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 14 May 2019 16:14:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@csgraf.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 1/8] travis: Run bootstrap instead of autogen.sh
Message-ID: <20190514141458.vzurwyqtyzor4c5e@tomti.i.net-space.pl>
References: <20190502065537.25636-1-agraf@csgraf.de>
	<20190502065537.25636-2-agraf@csgraf.de>
	<20190510110316.dkmrs6q7lrscwdca@tomti.i.net-space.pl>
	<21be9661-94b5-ce31-bf15-b14642a89995@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <21be9661-94b5-ce31-bf15-b14642a89995@csgraf.de>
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
X-List-Received-Date: Tue, 14 May 2019 14:16:23 -0000

On Tue, May 14, 2019 at 06:17:58AM -0700, Alexander Graf wrote:
> On 10.05.19 13:03, Daniel Kiper wrote:
> > On Thu, May 02, 2019 at 08:55:30AM +0200, Alexander Graf wrote:
> >> Commit 35b909062e7b3 ("gnulib: Upgrade Gnulib and switch to bootstrap tool")
> >> changed the build flow from running ./autogen.sh to running ./bootstrap
> >> but missed to update .travis.yml. Adapt it accordingly.
> >>
> >> Fixes: 35b909062e7b3 ("gnulib: Upgrade Gnulib and switch to bootstrap tool")
> >> Signed-off-by: Alexander Graf <agraf@csgraf.de>
> >>
> >> ---
> >>
> >> v1 -> v2:
> >>
> >>   - use local gnulib copy (saves ~3m git checkout time)
> >> ---
> >>  .travis.yml | 7 ++++++-
> >>  1 file changed, 6 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/.travis.yml b/.travis.yml
> >> index 81de20fa3..6b8f97830 100644
> >> --- a/.travis.yml
> >> +++ b/.travis.yml
> >> @@ -18,6 +18,7 @@ addons:
> >>      - python
> >>      - qemu-system
> >>      - unifont
> >> +    - gnulib
> >>
> >>  env:
> >>    global:
> >> @@ -35,7 +36,11 @@ before_script:
> >>  script:
> >>    # Comments must be outside the command strings below, or the Travis parser
> >>    # will get confused.
> >> -  - ./autogen.sh
> >> +
> >> +  # The Ubuntu gnulib does not compile with gcc8, so only use it with the system compiler
> >> +  - if [ ! "$CROSS_TARGETS" ]; then rm -rf gnulib; ln -s /usr/share/gnulib; fi
> > I would not depend on it at all. Could you drop this and gnulib package
> > addition above?
>
>
> The gnulib package dependency gets us all the other dependencies that
> gnulib pulls in - and is much more obvious than listing them explicitly.
>
> The hack here shaves down compilation time by a few minutes for x86
> targets - and latency is definitely important. I'd really prefer to
> leave it in.

OK but please add somewhere a comment similar to above.

Daniel

