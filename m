Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zs6Ug-0001P9-SA
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2015 06:01:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47451)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1Zs6Ud-0001Of-Gx
	for grub-devel@gnu.org; Fri, 30 Oct 2015 06:01:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1Zs6UZ-0000hy-BC
	for grub-devel@gnu.org; Fri, 30 Oct 2015 06:01:07 -0400
Received: from che.mayfirst.org ([209.234.253.108]:58646)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1Zs6UZ-0000hm-7S
	for grub-devel@gnu.org; Fri, 30 Oct 2015 06:01:03 -0400
Received: from fifthhorseman.net (y125068.ppp.asahi-net.or.jp [118.243.125.68])
	by che.mayfirst.org (Postfix) with ESMTPSA id 432ADF984;
	Fri, 30 Oct 2015 06:00:52 -0400 (EDT)
Received: by fifthhorseman.net (Postfix, from userid 1000)
	id 517C31FE49; Thu, 29 Oct 2015 14:29:08 -0400 (EDT)
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
To: christopher.toews@riseup.net,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Plain dm-crypt
In-Reply-To: <996b0a0c9f2dba16b7bc6a7eb1414c2c@riseup.net>
References: <b6cd059bd3d21b0b1bdad3ba59a0bdab@riseup.net>
	<CAEaD8JMdVXgY3qXWq8FhYQd3dNUyTsYgo4FiywbN3AXnAjsaFA@mail.gmail.com>
	<7ab66cbf8914b180e21f424fdffbf24b@riseup.net>
	<CAEaD8JNPRca4wnFxKPbB7o=D7VBpQ37FYdiQ9XBwYfU+EBvDiA@mail.gmail.com>
	<996b0a0c9f2dba16b7bc6a7eb1414c2c@riseup.net>
User-Agent: Notmuch/0.20.2 (http://notmuchmail.org) Emacs/24.5.1
	(x86_64-pc-linux-gnu)
Date: Thu, 29 Oct 2015 14:29:08 -0400
Message-ID: <877fm534wb.fsf@alice.fifthhorseman.net>
MIME-Version: 1.0
Content-Type: text/plain
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 209.234.253.108
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 30 Oct 2015 10:01:08 -0000

On Thu 2015-10-29 13:46:42 -0400, christopher.toews@riseup.net wrote:
> No, since I type the line in manually every time, it is not located 
> anywhere for it to be discovered and need denying. I know my system very 
> well. I know if I put one USB drive into a slot, it will be named 
> (USB0). If I plug more than one USB drive into the system, I know what 
> they will be named based on their physical locations.

"Deniable" crypto seems like it would have very limited utility [0], but
there could still be some marginal use cases for it (for people who
aren't Christopher Toews, anyway: Chris has already admitted publicly on
this list to using encryption on his high-entropy devices, so he can't
deny it any longer).

If the patchset is small/simple (i haven't seen a pointer to the patches
-- can someone supply a link?), and it doesn't introduce any troubling
UI/UX issues, providing the feature in grub doesn't seem like a terrible
idea.

The other use case that Chris hasn't mentioned is that there may be
people who don't trust LUKS to adequately protect the master dm-crypt
key for their volume.  I'm unaware of any legitimate reason to distrust
the cryptography in the LUKS header itself, but i also haven't thought
deeply about attacking it either.

> Look, you can't presume to know my setup better than I do and then try 
> to convince me that I don't require this feature. I understand if it 
> won't be included, but don't hold it out because you think people are 
> too stupid to know how to use it, or worse, because you think people are 
> too stupid to know that they don't need it. There are people who want 
> this feature for good reasons and have the know-how to be able to 
> utilize it. Why can't you just accept that?

I suspect that Vladimir isn't resistant because he thinks people are
stupid.  he's probably resistant like any other responsible long-term
developer/maintainer of crucial infrastructure.  more features == more
support == more bugs, so conservatism on adding features is healthy, and
it's not surprising that he is looking for a more concrete example of
how it might get used.

That said, it's tough to to provide a more concrete use case than the
one descirbed by Chris here.  In particular, this is a feature whose
users will generally not admit to being users (since admitting to being
a user is to lose its benefit).  So i appreciate Chris being willing to
out himself here in service of others who might like to have something
that looks deniable.

(fwiw, i'd really like it if all hard drives shipped from the
manufacturer full of high-entropy noise by default.  That would provide
people like the users Chris is advocating for with much more convincing
cover)

  --dkg

[0] https://www.debian-administration.org/users/dkg/weblog/104 discusses
    deniability for chat, but similar analysis probably applies to
    encrypted volumes.

