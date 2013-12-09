Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vq0Tl-0008CA-6o
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 08:02:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36546)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1VpwNy-0000Ho-L7
	for grub-devel@gnu.org; Mon, 09 Dec 2013 03:40:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1VpwNs-0005to-5l
	for grub-devel@gnu.org; Mon, 09 Dec 2013 03:40:14 -0500
Received: from router-fw.net-space.pl ([89.174.63.77]:41380)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1VpwNr-0005nW-PN
	for grub-devel@gnu.org; Mon, 09 Dec 2013 03:40:08 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@router-fw.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1673715Ab3LIIkD (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 9 Dec 2013 09:40:03 +0100
Date: Mon, 9 Dec 2013 09:40:03 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir '??-coder/phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [Xen-devel] [PATCH,
	RFC] Allow running with non-terminated boot services in multiboot2
Message-ID: <20131209084003.GA32680@router-fw-old.local.net-space.pl>
References: <52A302C1.2080202@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <52A302C1.2080202@gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 89.174.63.77
X-Mailman-Approved-At: Mon, 09 Dec 2013 08:02:28 -0500
Cc: The development of GRUB 2 <grub-devel@gnu.org>, daniel.kiper@oracle.com,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Mon, 09 Dec 2013 08:40:20 -0000

On Sat, Dec 07, 2013 at 12:13:05PM +0100, Vladimir '??-coder/phcoder' Serbinenko wrote:
> Patch to spec and GRUB attached.
> @ xen: don't forget to put wlan card to sleep when you finish boot services

Thank you for your work. At first sight it looks quite nice but I am not able
to do tests right now. I am going to continue my work on GRUB2/EFI stuff for
Xen at the beginning of next year.

Daniel

