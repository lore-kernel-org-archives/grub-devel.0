Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NmljT-0005Ou-Gl
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2010 05:23:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NmljQ-0005Oh-Ou
	for grub-devel@gnu.org; Wed, 03 Mar 2010 05:23:08 -0500
Received: from [140.186.70.92] (port=35427 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NmljP-0005OZ-U4
	for grub-devel@gnu.org; Wed, 03 Mar 2010 05:23:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NmljP-0000Jn-Ix
	for grub-devel@gnu.org; Wed, 03 Mar 2010 05:23:07 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:59554)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NmljP-0000Ji-Cm
	for grub-devel@gnu.org; Wed, 03 Mar 2010 05:23:07 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NmljN-0001Tj-HJ
	for grub-devel@gnu.org; Wed, 03 Mar 2010 10:23:05 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NmljN-0007Et-00; Wed, 03 Mar 2010 10:23:05 +0000
Date: Wed, 3 Mar 2010 10:23:05 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100303102304.GL4409@riva.ucam.org>
References: <20100302123823.338103b7@svelte>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100302123823.338103b7@svelte>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Suggestion: concise summary as 1st line of commit message
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 03 Mar 2010 10:23:09 -0000

On Tue, Mar 02, 2010 at 12:38:23PM -0800, Colin D Bennett wrote:
> I would like to suggest that the first line of all commit messages
> consist of a brief summary (80 or fewer characters) of the commit.

I agree that this would be a good idea.  I don't like our current commit
message format either.

(In many cases, it would be sufficient to drop the first two lines - the
author name and the blank line - as there's often a short summary after
that anyway, and even if you lose a bit due to it running over multiple
lines it's still more useful than what we have now.)

> It's important to have sufficient detail in the commit messages,
> but I think that a concise summary as the first line, instead of
> repeating the committer/author name (which is already part of the
> commit metadata and is shown separately by all VCS tools) would be
> tremendously helpful.

Furthermore, we should consistently use 'bzr commit --author' when
committing changes by other people (I've been guilty of forgetting this
myself).  With that, there's absolutely no need to list the author
separately.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


