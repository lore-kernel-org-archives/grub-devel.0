Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIZ5V-0007YZ-Qs
	for mharc-grub-devel@gnu.org; Tue, 15 May 2018 08:29:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44051)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIZ5T-0007YS-Q7
	for grub-devel@gnu.org; Tue, 15 May 2018 08:29:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIZ5P-00037r-SS
	for grub-devel@gnu.org; Tue, 15 May 2018 08:29:51 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:54818)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fIZ5P-000317-Gk
	for grub-devel@gnu.org; Tue, 15 May 2018 08:29:47 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1839574AbeEOM3n (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 May 2018 14:29:43 +0200
Date: Tue, 15 May 2018 14:29:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: kreijack@gmail.com, dkiper@net-space.pl
Subject: Re: [PATCH 7/8] Make more generic the code for raid6 rebuilding
Message-ID: <20180515122942.GA16845@router-fw-old.local.net-space.pl>
References: <20180511192446.15942-1-kreijack@inwind.it>
	<20180511192446.15942-8-kreijack@inwind.it>
	<20180514185710.GH8760@router-fw-old.local.net-space.pl>
	<0284ab40-a7d0-5f49-190c-79d99feb7eb4@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0284ab40-a7d0-5f49-190c-79d99feb7eb4@gmail.com>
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
X-List-Received-Date: Tue, 15 May 2018 12:29:52 -0000

On Mon, May 14, 2018 at 10:52:11PM +0200, Goffredo Baroncelli wrote:
> On 05/14/2018 08:57 PM, Daniel Kiper wrote:
> > On Fri, May 11, 2018 at 09:24:45PM +0200, Goffredo Baroncelli wrote:
> [...]
> >
> >> +			    char *buf, grub_uint64_t sector, grub_size_t size,
> >> +			    raid_recover_read_t read_func, int layout)
> >
> > s/read_func/read_node/
> >
> > Hmmm... Could not you create a struct for this call?
>
> What do you mean ? Do you mean passing a (pointer of a) struct instead of passing all these arguments ?

Exactly!

Daniel

