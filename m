Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hSgnR-0006OI-Cu
	for mharc-grub-devel@gnu.org; Mon, 20 May 2019 07:49:37 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55982)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hSgnJ-0006Mq-HU
	for grub-devel@gnu.org; Mon, 20 May 2019 07:49:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hSgnI-0004zX-L3
	for grub-devel@gnu.org; Mon, 20 May 2019 07:49:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60811)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hSgnI-0004xB-AW
	for grub-devel@gnu.org; Mon, 20 May 2019 07:49:28 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54224 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1904234AbfETLt0 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 20 May 2019 13:49:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 20 May 2019 13:49:23 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Neil MacLeod <neil@nmacleod.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Michael Chang <mchang@suse.com>
Subject: Re: [PATCH] f2fs: Fix gcc9 error -Werror=maybe-uninitialized
Message-ID: <20190520114923.rbc4nr57uut4cd3h@tomti.i.net-space.pl>
References: <20190517090019.8357-1-mchang@suse.com>
	<20190517122632.7u5ee25qlcycdxoz@tomti.i.net-space.pl>
	<CAFbqK8nsPKn9M6dRND8JDnPGj3WXwx+NdZDzWAf0HRFuyzzmKw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFbqK8nsPKn9M6dRND8JDnPGj3WXwx+NdZDzWAf0HRFuyzzmKw@mail.gmail.com>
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
X-List-Received-Date: Mon, 20 May 2019 11:49:36 -0000

On Fri, May 17, 2019 at 05:16:34PM +0100, Neil MacLeod wrote:
> Hi Daniel & Michael
>
> I've tested the new patch (in place of my attempt) and grub is
> building successfully so it looks good here!

Thanks! I allowed myself to add your Tested-by. I hope this is not
a problem for you.

Michael, thank you for posting the patch.

This and other fixes posted earlier are now in the tree.

Daniel

