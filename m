Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqB1R-0000oy-P8
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 19:17:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55292)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VqB1K-0000oh-8e
	for grub-devel@gnu.org; Mon, 09 Dec 2013 19:17:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VqB1E-0007ya-9C
	for grub-devel@gnu.org; Mon, 09 Dec 2013 19:17:50 -0500
Received: from [50.115.112.57] (port=38581 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VqB1D-0007xv-WE
	for grub-devel@gnu.org; Mon, 09 Dec 2013 19:17:44 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:62828
	helo=[192.168.1.145])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1VqB1B-003SmO-SQ
	for grub-devel@gnu.org; Mon, 09 Dec 2013 17:17:42 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: Behaviour if GRUB_ENABLE_CRYPTODISK is unset?
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131209113714.GA23493@riva.ucam.org>
Date: Mon, 9 Dec 2013 17:17:41 -0700
Content-Transfer-Encoding: 7bit
Message-Id: <C77F81B0-5299-48D7-BA54-979599EDD8C3@colorremedies.com>
References: <20131207132726.GA28299@riva.ucam.org> <52A32779.9030604@gmail.com>
	<20131207140058.GB28299@riva.ucam.org>
	<8DA92A3A-4743-4924-932E-CDD51EAE9303@colorremedies.com>
	<20131209113714.GA23493@riva.ucam.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Tue, 10 Dec 2013 00:17:56 -0000


On Dec 9, 2013, at 4:37 AM, Colin Watson <cjwatson@ubuntu.com> wrote:

> On Sat, Dec 07, 2013 at 04:42:02PM -0700, Chris Murphy wrote:
>> Encrypted /boot seems to be an edge case, at least for x86 UEFI
> [...]
> 
> GRUB supports many platforms; an issue with a single one, even if it's
> common, doesn't in general mean we shouldn't take straightforward
> measures to improve things for others.

Fair enough.


Chris Murphy

