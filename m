Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1CVE-0004UL-Rg
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2018 10:56:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47288)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1f1CV7-0004QF-V1
	for grub-devel@gnu.org; Wed, 28 Mar 2018 10:56:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1f1CV7-00020R-2f
	for grub-devel@gnu.org; Wed, 28 Mar 2018 10:56:34 -0400
Received: from caffeine.csclub.uwaterloo.ca
	([2620:101:f000:4901:c5c:0:caff:e12e]:41809)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1f1CV6-000207-Tk
	for grub-devel@gnu.org; Wed, 28 Mar 2018 10:56:32 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 73191C00A2; Wed, 28 Mar 2018 10:56:31 -0400 (EDT)
Date: Wed, 28 Mar 2018 10:56:31 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hans de Goede <hdegoede@redhat.com>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 2/4] Accept Both ESC and F8 as user interrupt keys
Message-ID: <20180328145631.7rqxej4yrn5keydr@csclub.uwaterloo.ca>
References: <20180328145028.21555-1-hdegoede@redhat.com>
	<20180328145028.21555-3-hdegoede@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180328145028.21555-3-hdegoede@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2620:101:f000:4901:c5c:0:caff:e12e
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
X-List-Received-Date: Wed, 28 Mar 2018 14:56:39 -0000

On Wed, Mar 28, 2018 at 04:50:26PM +0200, Hans de Goede wrote:
> On most Bay Trail, Cherry Trail and Apollo Lake devices the ESC key is
> the hotkey to enter the BIOS/EFI setup screen.
> 
> This makes it hard for the user to show the grub-menu when it is hidden
> and a short timeout is used, because pressing ESC too early leads to the
> user entering the BIOS/EFI setup screen.
> 
> F8 is (almost?) always free (on X86/PC platforms) as Windows uses this for
> its boot menu, so also accept F8 as interrupt/show-menu key. As an added
> advantage this is also more discoverable / easier for users coming from
> Windows.

I have seen F8 and F12 used as boot menu keys on many systems.  I would
not consider it usually free.  Maybe it has become less common after
windows started using it, but it isn't that unusual.  ASUS seems to be
a major user of F8 for boot menu.  Not exactly an uncommon system board.
Some Lenovo desktops also use F8 for the boot menu.

-- 
Len Sorensen

