Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeA14-0003Uv-It
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 13:02:02 -0400
Received: from [140.186.70.92] (port=55122 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeA11-0003T7-An
	for grub-devel@gnu.org; Wed, 28 Jul 2010 13:02:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeA10-0000N6-1i
	for grub-devel@gnu.org; Wed, 28 Jul 2010 13:01:59 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:35933)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeA0z-0000Mu-VQ
	for grub-devel@gnu.org; Wed, 28 Jul 2010 13:01:58 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 0615DC2B8
	for <grub-devel@gnu.org>; Wed, 28 Jul 2010 13:01:57 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 71B90C4AC; Wed, 28 Jul 2010 13:01:55 -0400 (EDT)
Date: Wed, 28 Jul 2010 13:01:55 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100728170155.GG2632@caffeine.csclub.uwaterloo.ca>
References: <4C4E2FC5.10607@gmail.com>
	<20100727152625.GX2632@caffeine.csclub.uwaterloo.ca>
	<4C4FEF8C.5060200@gmail.com>
	<20100728150037.GC2632@caffeine.csclub.uwaterloo.ca>
	<20100728155158.GE2632@caffeine.csclub.uwaterloo.ca>
	<4C505B37.2020009@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C505B37.2020009@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Big Endian fix patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Jul 2010 17:02:00 -0000

On Wed, Jul 28, 2010 at 12:30:47PM -0400, Doug Nazar wrote:
> Think I spotted this by code review.
>
> normal/completion.c:250
>     dir = grub_strchr (current_word, '/');
>
> It looks for a starting '/' but I bet it's hitting the '/' in the  
> new-style md names. It should probably be
>
>     dir = grub_strchr (current_word + grub_strlen(device), '/');
>
> or something similar. I've just started setting up a test since all my  
> arrays were under an LVM. It'll take me a little while to test with this  
> slow setup.

Well I don't think that helped (unless I messed up the compile).

-- 
Len Sorensen

