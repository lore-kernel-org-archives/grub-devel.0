Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J5AZA-00029q-0x
	for mharc-grub-devel@gnu.org; Wed, 19 Dec 2007 20:51:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J5AZ7-00027z-Rg
	for grub-devel@gnu.org; Wed, 19 Dec 2007 20:51:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J5AZ2-00025I-NL
	for grub-devel@gnu.org; Wed, 19 Dec 2007 20:51:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J5AZ2-00025F-HZ
	for grub-devel@gnu.org; Wed, 19 Dec 2007 20:51:08 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J5AZ2-0005gm-Da
	for grub-devel@gnu.org; Wed, 19 Dec 2007 20:51:08 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 19 Dec 2007 20:51:07 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 0C5D4618FE1
	for <grub-devel@gnu.org>; Wed, 19 Dec 2007 20:51:07 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Wed, 19 Dec 2007 20:51:06 -0500
Message-Id: <1198115466.4414.42.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 (2.12.2-2.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: git mirror available
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 Dec 2007 01:51:14 -0000

Hello!

I have converted the CVS repository to git and put it to my site.  I
just wanted to see if there will be any problems with it.  I cannot
promise that I will keep the mirror up to date.  Still, it could be
useful for development, such as bisecting bugs, working with several
patches and even sending them to the list.

To get the repository, use this command:
git-clone http://git.80211libre.org/grub2.git

It could be initialized for use with StGIT by running "stg init" in the
resulting grub2 directory.  Please don't use cogito to check out - it's
obsolete and incompatible with the new packed reference format.  Use
gitk, tig or qgit to view the history.

I have verified that the repository can be cloned from Cygwin using git
distributed as part of the Cygwin collection.  StGIT and gitk worked
fine.

A nice surprise is that git-cvsimport works with the CVS server just
like an anonymous client.  This means that everybody can make a git
mirror.  The cvs-authors file is available (in UTF-8) here:
http://git.80211libre.org/grub2.git/cvs-authors

Now let's consider the issues found so far.

git tools assume that the first line of the comment is a short summary,
but many committers used the first line of the ChangeLog instead, which
lists the date and the name of the committer.  There is no way to
generate summaries automatically.  This means that looking at the
complete description or the changes in ChangeLog would be more useful
than looking at the first lines.

To be fair to git, it's not an information loss.  The summaries are just
not there due to different commit conventions.  If the new commits have
more git friendly comments, they will look better in the git history.

Generally speaking, switching to a distributed development model will
make ChangeLog obsolete and will put more emphasis on the commit
comment.  That's not git specific at all.  Linear logs don't work with
non-linear development.

Distributed development will probably require that generated files (like
"configure") are not kept under version control.  Otherwise, changes to
them will have to be kept in separate patches that would need to be
excluded from sending to the list.  That's too complicated.

To sum up, switching to git takes more than just changing the commands.
It takes changing some practices as well.  But it doesn't look painful
to me.

-- 
Regards,
Pavel Roskin


