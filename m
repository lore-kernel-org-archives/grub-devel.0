Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1Ck3-0001P4-SA
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2018 11:11:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50142)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1f1Ck1-0001OM-JZ
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:11:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1f1Cjx-00035t-Me
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:11:57 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:56783)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1f1Cjx-000353-Gv
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:11:53 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id BAD50C00A2; Wed, 28 Mar 2018 11:11:52 -0400 (EDT)
Date: Wed, 28 Mar 2018 11:11:52 -0400
To: Hans de Goede <hdegoede@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 2/4] Accept Both ESC and F8 as user interrupt keys
Message-ID: <20180328151152.iat3ti3hxiehrreb@csclub.uwaterloo.ca>
References: <20180328145028.21555-1-hdegoede@redhat.com>
	<20180328145028.21555-3-hdegoede@redhat.com>
	<20180328145631.7rqxej4yrn5keydr@csclub.uwaterloo.ca>
	<551a4dfe-9ed6-ef5e-196a-b8e3fc0d3f54@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <551a4dfe-9ed6-ef5e-196a-b8e3fc0d3f54@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Wed, 28 Mar 2018 15:11:58 -0000

On Wed, Mar 28, 2018 at 05:06:53PM +0200, Hans de Goede wrote:
> Hmm, well people will still be able to use ESC to get the grub boot
> menu, rather then the firmware boot-menu on those.
> 
> The problem is that our current check for ESC only approach is problematic
> because it conflicts with the enter firmware-setup key on almost all Bay Trail,
> Cherry Trail and Apollo Lake devices. You need to try hard to find a device
> in one of those 3 categories which does not use ESC for this. Note I'm
> aware some devices exist, but using ESC for this is really really common
> among these devices.
> 
> I'm open to other suggestions, but I think we really need to add another
> key to avoid the pressing ESC at boot already has another meaning problem
> and F8 seems like an ok choice.
> 
> Either way thank you for the input on this.

I don't disagree about having another key, I just disagree that F8 is
a good choice.

Looking at https://kb.wisc.edu/page.php?id=58779#here it appears no one
uses F4 for anything.  That would seem like a better choice than F8
at least.  F6 also seems to be free but F4 seems nicer on desktop
keyboards.

-- 
Len Sorensen

