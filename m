Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cbV6s-0007uR-PB
	for mharc-grub-devel@gnu.org; Wed, 08 Feb 2017 11:28:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57154)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1cbV6q-0007tC-Hf
	for grub-devel@gnu.org; Wed, 08 Feb 2017 11:28:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1cbV6m-0004B1-HR
	for grub-devel@gnu.org; Wed, 08 Feb 2017 11:28:44 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:48549)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1cbV6m-00049z-Ca
	for grub-devel@gnu.org; Wed, 08 Feb 2017 11:28:40 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 79BC1C0086; Wed,  8 Feb 2017 11:28:37 -0500 (EST)
Date: Wed, 8 Feb 2017 11:28:37 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: explicit refresh?
Message-ID: <20170208162837.GK17365@csclub.uwaterloo.ca>
References: <019f0697-f47d-4d7c-70cb-f050c9edf7c4@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <019f0697-f47d-4d7c-70cb-f050c9edf7c4@redhat.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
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
X-List-Received-Date: Wed, 08 Feb 2017 16:28:45 -0000

On Wed, Feb 08, 2017 at 09:29:36AM +0100, Laszlo Ersek wrote:
> Hi,
> 
> this is a dumb question and it's not appropriate for a development
> mailing list, but I couldn't find "grub-user" or "grub-users", so I'll
> ask here anyway...
> 
> My laptop is connected to my workstation via USB-serial (USB for the
> laptop, serial for the workstation). Sometimes, by the time the laptop
> comes up and starts "screen", for viewing the serial output from the
> workstation, the workstation is already displaying the grub menu.
> Occasionally in this case, I can't see anything at all, there's no grub
> countdown, the cursor up/down keys do nothing (they certainly don't
> refresh the screen), but if I blindly press Enter, then the selected
> kernel entry is booted okay (and that kernel does produce serial output,
> and takes the LUKS password from serial fine as well).
> 
> So, Q1: what could cause the loss of serial output from grub when I
> connect to it "too late"?
> 
> Q2: when that happens, can I press something like C-r to force a full
> serial / screen refresh?
> 
> I know that USB-serial adaptors are generally wacky, but this is a
> Prolific PL2303 adaptor which is (to my knowlede) usually considered
> reliable. Plus, my laptop has no physical RS/232 port (shame on you, all
> laptop vendors of today!), so this is the best I can do.

Actually I would say PL2303 are usually considered quite unreliable.
Doesn't help that there are lots of fakes on the market that are even
worse.

-- 
Len Sorensen

