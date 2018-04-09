Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f5S8M-0005Rr-M0
	for mharc-grub-devel@gnu.org; Mon, 09 Apr 2018 04:26:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38952)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f5S8J-0005Pq-0s
	for grub-devel@gnu.org; Mon, 09 Apr 2018 04:26:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f5S8F-000717-Ro
	for grub-devel@gnu.org; Mon, 09 Apr 2018 04:26:35 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:34305)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f5S8F-0006xu-FD
	for grub-devel@gnu.org; Mon, 09 Apr 2018 04:26:31 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1835256AbeDII02 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 9 Apr 2018 10:26:28 +0200
Date: Mon, 9 Apr 2018 10:26:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Garrett <mjg59@srcf.ucam.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Javier Martinez Canillas <javierm@redhat.com>,
	leif.lindholm@linaro.org, keng-yu.lin@hpe.com,
	Daniel Kiper <dkiper@net-space.pl>
Subject: Re: Add TPM measured boot support
Message-ID: <20180409082628.GA15770@router-fw-old.local.net-space.pl>
References: <20170705211957.116885-1-mjg59@google.com>
	<20170720224111.GA5619@srcf.ucam.org>
	<20170721143216.GA861@router-fw-old.local.net-space.pl>
	<a26e90ca-430a-ad96-81fe-d78b2a638352@redhat.com>
	<20180123114514.GA6684@router-fw-old.local.net-space.pl>
	<20180407003628.GA24458@srcf.ucam.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180407003628.GA24458@srcf.ucam.org>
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
X-List-Received-Date: Mon, 09 Apr 2018 08:26:35 -0000

Hi Matthew,

On Sat, Apr 07, 2018 at 01:36:28AM +0100, Matthew Garrett wrote:
> On Tue, Jan 23, 2018 at 12:45:14PM +0100, Daniel Kiper wrote:
>
> > Sadly yes. Sorry about that. However, this is still on my radar. I hope that
> > I come back to work on this in a few weeks.
>
> Hi Daniel,
>
> Any news on this front? Thanks!

Good news is that my plans has not changed. Bad news is that
everything moves much slower than I expected. However, this
task is the second one on my TODO list. Right now I have to
post some Xen secure boot patches (this is also delayed a few
months) which depend on this work to some extent too. So,
I expect that I will take a stab at it in May or June. Anyway,
sorry for delays.

Daniel

