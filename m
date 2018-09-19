Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2d0U-0003JO-0V
	for mharc-grub-devel@gnu.org; Wed, 19 Sep 2018 09:59:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51051)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2d0R-0003JE-Mw
	for grub-devel@gnu.org; Wed, 19 Sep 2018 09:59:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2d0N-0005tZ-LF
	for grub-devel@gnu.org; Wed, 19 Sep 2018 09:59:03 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43528)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g2d0N-0005sU-7w
	for grub-devel@gnu.org; Wed, 19 Sep 2018 09:58:59 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1870370AbeISN64 (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 19 Sep 2018 15:58:56 +0200
Date: Wed, 19 Sep 2018 15:58:56 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mihai Moldovan <ionic@ionic.de>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] osdep/linux: convert partition start to disk sector
	length.
Message-ID: <20180919135856.GE7003@router-fw-old.i.net-space.pl>
References: <20180723065250.8879-1-ionic@ionic.de>
	<CAEaD8JO7HtZWDdhe+0G-k1pPjY9e8eS4OgvJoyAKddPdeAgk0Q@mail.gmail.com>
	<f2bdc746-138e-7e1e-e5b0-106d8f9b5c2f@ionic.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f2bdc746-138e-7e1e-e5b0-106d8f9b5c2f@ionic.de>
User-Agent: Mutt/1.3.28i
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
X-List-Received-Date: Wed, 19 Sep 2018 13:59:04 -0000

On Thu, Sep 06, 2018 at 08:02:02PM +0200, Mihai Moldovan wrote:
> * On 09/06/2018 07:36 PM, Vladimir 'phcoder' Serbinenko wrote:
> > Grub partition get start returns in 512B blocks. Can I have more details like
> > which partmap you use?
>
> Yes, but this is a low-level function that expects sector sizes in HW sector
> addressing mode.
>
>
> Note that the whole sector conversion magic was already done by grub_disk_read()
> and friends which then calls the fd_open() function.
>
> Encountered the issue with a GPT-partitioned, 4096-bytes-sector-size disk.

If there are no more questions or objections I will push this patch next week.

Daniel

