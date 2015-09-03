Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZXb7C-0003YK-I7
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2015 16:28:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45498)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ZXb7A-0003XW-8L
	for grub-devel@gnu.org; Thu, 03 Sep 2015 16:28:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ZXb79-0005u9-IB
	for grub-devel@gnu.org; Thu, 03 Sep 2015 16:28:08 -0400
Received: from a.painless.aa.net.uk ([2001:8b0:0:30::51bb:1e33]:38441
	helo=b.a.painless.aa.net.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ZXb79-0005tj-CJ
	for grub-devel@gnu.org; Thu, 03 Sep 2015 16:28:07 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by a.painless.aa.net.uk with esmtps (TLSv1:AES128-SHA:128)
	(Exim 4.77) (envelope-from <cjwatson@ubuntu.com>) id 1ZXb72-0001mE-V0
	for grub-devel@gnu.org; Thu, 03 Sep 2015 21:28:06 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.84)
	(envelope-from <cjwatson@ubuntu.com>) id 1ZXb6z-00013j-Nx
	for grub-devel@gnu.org; Thu, 03 Sep 2015 21:27:57 +0100
Date: Thu, 3 Sep 2015 21:27:56 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Development practices?
Message-ID: <20150903202756.GA3906@riva.ucam.org>
References: <20150903193429.GA19514@l.oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20150903193429.GA19514@l.oracle.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:8b0:0:30::51bb:1e33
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
X-List-Received-Date: Thu, 03 Sep 2015 20:28:09 -0000

I won't speak for all of these, but:

On Thu, Sep 03, 2015 at 03:34:29PM -0400, Konrad Rzeszutek Wilk wrote:
>  - Patches are not posted by committers. I see some patches that
>    appear out of nowhere in the grub source code but they
>    don't seem to be posted on the mailing list? Is that because
>    there hadn't been enough reviewers on the mailing list?
>    Which brings another question:

Historically the point of being a committer was that you were trusted to
exercise judgement, and would post things for review if you felt they
required it but not necessarily in all cases.

>  - Some patches that are in the git tree don't seem to have the
>    Signed-Off-By which I find odd (*1). Patches that come from
>    non-maintainers have them, but the maintainers/committers don't
>    always? Is that because the committers have signed some form
>    of 'implicit-Signed-off-by-when-I-check-in' document?

As far as I know S-O-B has never been standard in GRUB.  It's a practice
that many people who are familiar with Linux kernel development follow,
and so it ends up in our commit logs, but that doesn't mean it's
standard hereabouts nor in many other projects.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

