Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ghf76-0000Vb-1w
	for mharc-grub-devel@gnu.org; Thu, 10 Jan 2019 13:31:33 -0500
Received: from eggs.gnu.org ([209.51.188.92]:46818)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ghf72-0000TW-ST
	for grub-devel@gnu.org; Thu, 10 Jan 2019 13:31:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ghf71-0002cq-HP
	for grub-devel@gnu.org; Thu, 10 Jan 2019 13:31:28 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:59467)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1ghf71-0002bH-Bm
	for grub-devel@gnu.org; Thu, 10 Jan 2019 13:31:27 -0500
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>) id 1ghf6z-00048n-Kf
	for grub-devel@gnu.org; Thu, 10 Jan 2019 18:31:25 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1ghf6y-0004TX-5w
	for grub-devel@gnu.org; Thu, 10 Jan 2019 18:31:24 +0000
Date: Thu, 10 Jan 2019 18:31:24 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: bash completions in GRUB
Message-ID: <20190110183124.d2o5ylwotq46zke7@riva.ucam.org>
References: <f402b84d-9d29-5170-e82d-661acc3d1017@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f402b84d-9d29-5170-e82d-661acc3d1017@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Thu, 10 Jan 2019 18:31:30 -0000

On Thu, Jan 10, 2019 at 11:37:48AM -0600, Bruce Dubbs wrote:
> It appears that GRUB is not consistent with other applications when
> installing the bash completions script.  I suggest the following patch:

I don't think this is really right.
/usr/share/bash-completion/completions has a somewhat different expected
API for completion scripts than $(sysconfdir)/bash_completion.d did;
it's not just a simple path change.  In the new location,
bash-completion expects to be able to autoload completion definitions by
command name.

Here's what I did for Debian, but it needs a bit more work before being
upstreamable IMO; the symlinks need to be installed by
util/bash-completion.d/Makefile.am, and it may also be worth looking
into splitting up the completion definitions into multiple files (since
much of the point of how bash-completion is organised nowadays is to
reduce the amount of code that bash has to read).  Finally, for proper
upstreaming I think the target directory ought to be settable at
./configure time.

  https://salsa.debian.org/grub-team/grub/commit/48dbe1e38f23022211f347bd479de6036f622a3f

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

