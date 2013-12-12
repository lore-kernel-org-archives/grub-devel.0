Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VrBgV-0005CA-VK
	for mharc-grub-devel@gnu.org; Thu, 12 Dec 2013 14:12:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36311)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VrBgT-0005AG-QO
	for grub-devel@gnu.org; Thu, 12 Dec 2013 14:12:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VrBgS-000835-P7
	for grub-devel@gnu.org; Thu, 12 Dec 2013 14:12:29 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:55845
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VrBgS-000831-JV
	for grub-devel@gnu.org; Thu, 12 Dec 2013 14:12:28 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1VrBgR-0000sg-LY
	for grub-devel@gnu.org; Thu, 12 Dec 2013 19:12:27 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1VrBgQ-0007cb-U2
	for grub-devel@gnu.org; Thu, 12 Dec 2013 19:12:26 +0000
Date: Thu, 12 Dec 2013 19:12:25 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH 2/4] Accept environment variables on the command line for
	Xen.
Message-ID: <20131212191225.GI1431@riva.ucam.org>
References: <20131212153643.GA1431@riva.ucam.org>
	<20131212153722.GC1431@riva.ucam.org>
	<20131212194805.5d81a2e7@opensuse.site>
	<CAEaD8JMdjAkxSfU4vCu=aQ2KL7iS5iRLv67KumQAqdN_npemwQ@mail.gmail.com>
	<20131212211203.6231e256@opensuse.site>
	<52A9F93F.2000008@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52A9F93F.2000008@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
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
X-List-Received-Date: Thu, 12 Dec 2013 19:12:30 -0000

On Thu, Dec 12, 2013 at 06:58:23PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> My response was terse and it seems that you misunderstood it, sorry. I
> meant more along the lines that define:
> cmdline.# as number of arguments
> cmdline.1,..., cmdline.N are the raw arguments
> cmdline.var.<name> are parsed variants of <name>=<value>

That seems unnecessarily cumbersome.  I can see why you'd want them to
be specifically identified, but why require the count rather than just
taking as many cmdline.foo arguments as are present?  I don't really see
what you're trying to achieve here.

(Also, cmdline.* is odd naming given that the whole thing arrives on a
command line anyway.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

