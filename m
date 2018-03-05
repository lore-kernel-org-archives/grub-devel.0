Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1estQM-0007hn-3Y
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2018 11:57:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34563)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1estQK-0007hb-GE
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:57:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1estQF-0004X1-Lz
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:57:16 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:38812)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1estQF-0004WP-3j
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:57:11 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1830306AbeCEQ5I (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 5 Mar 2018 17:57:08 +0100
Date: Mon, 5 Mar 2018 17:57:08 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: pushbx@38.de
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] chainloader: patch in BPB's sectors_per_track and
	num_heads
Message-ID: <20180305165708.GF27749@router-fw-old.local.net-space.pl>
References: <6708981a-8de3-8b88-d3e9-e75f75f5849e@38.de>
	<414a7d7b-55b2-9aa1-2314-095e6d96decd@38.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <414a7d7b-55b2-9aa1-2314-095e6d96decd@38.de>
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
X-List-Received-Date: Mon, 05 Mar 2018 16:57:17 -0000

On Sat, Mar 03, 2018 at 12:22:04PM +0100, C. Masloch wrote:
> Hello,
>
> Was this overlooked?

Yep, sorry about that.

> I think I should check whether dev->disk->data actually is a (struct
> grub_biosdisk_data *) but I don't know how!

I am not sure it is possible. Anyway, LGTM.

Daniel

