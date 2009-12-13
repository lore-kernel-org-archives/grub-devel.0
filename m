Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NJwuX-0006nr-Rg
	for mharc-grub-devel@gnu.org; Sun, 13 Dec 2009 17:27:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NJwuW-0006nW-ER
	for grub-devel@gnu.org; Sun, 13 Dec 2009 17:27:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NJwuS-0006lI-Ps
	for grub-devel@gnu.org; Sun, 13 Dec 2009 17:27:28 -0500
Received: from [199.232.76.173] (port=48468 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NJwuS-0006lA-Ms
	for grub-devel@gnu.org; Sun, 13 Dec 2009 17:27:24 -0500
Received: from lo.gmane.org ([80.91.229.12]:49941)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1NJwuS-0005cL-6g
	for grub-devel@gnu.org; Sun, 13 Dec 2009 17:27:24 -0500
Received: from list by lo.gmane.org with local (Exim 4.50) id 1NJwuP-000698-QE
	for grub-devel@gnu.org; Sun, 13 Dec 2009 23:27:21 +0100
Received: from mail.michael-prokop.at ([88.198.6.110])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 13 Dec 2009 23:27:21 +0100
Received: from mika by mail.michael-prokop.at with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 13 Dec 2009 23:27:21 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Michael Prokop <mika@debian.org>
Date: Sun, 13 Dec 2009 23:27:00 +0100
Organization: http://grml.org/
Message-ID: <2009-12-13T23-24-40@devnull.michael-prokop.at>
References: <2009-12-13T20-58-44@devnull.michael-prokop.at>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: mail.michael-prokop.at
User-Agent: slrn/0.9.9 (Linux)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: execution of update-grub in chroots might fail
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
X-List-Received-Date: Sun, 13 Dec 2009 22:27:28 -0000

* Michael Prokop <mika@debian.org> wrote:

> as reported in #550337 update-grub might fail inside chroots.
> I'm providing detailed information about this issue in this mail as
> discussed on IRC in #grub.

[...]

> The problem is NOT the grub package itself (it installs and updates
> just fine). The problem exists in packages that call update-grub but
> don't have a clean interface *when* (and how) to execute it. See
> #481468 and #550337 for example.
[...]

Sorry for not being explicit enough: the mentioned bug ids refer to
Debian's bug tracking system, so

#550337 refers to http://bugs.debian.org/550337
#481468 refers to http://bugs.debian.org/481468
#550337 refers to http://bugs.debian.org/550337
etc.

regards,
-mika-



