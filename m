Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGd3Y-0001Fa-Hr
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2012 17:52:40 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGd3V-0001Ev-Ps
	for grub-devel@gnu.org; Tue, 25 Sep 2012 17:52:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGd3U-0007Ls-Mx
	for grub-devel@gnu.org; Tue, 25 Sep 2012 17:52:37 -0400
Received: from chiark.greenend.org.uk ([212.13.197.229]:57042)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGd3U-0007Jf-Hd
	for grub-devel@gnu.org; Tue, 25 Sep 2012 17:52:36 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com)
	id 1TGd3T-0000hj-0c; Tue, 25 Sep 2012 22:52:35 +0100
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1TGd3Q-0004FU-LU; Tue, 25 Sep 2012 22:52:32 +0100
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id E83093E43ED; 
	Tue, 25 Sep 2012 22:52:30 +0100 (BST)
Date: Tue, 25 Sep 2012 22:52:29 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] suppress error message "/grub2/locale/en.mo.gz not found"
Message-ID: <20120925215229.GA25791@riva.dynamic.greenend.org.uk>
References: <1348469509-21079-1-git-send-email-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1348469509-21079-1-git-send-email-mchang@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 212.13.197.229
Cc: Michael Chang <mchang@suse.com>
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
X-List-Received-Date: Tue, 25 Sep 2012 21:52:39 -0000

On Mon, Sep 24, 2012 at 02:51:49PM +0800, Michael Chang wrote:
> We don't insert gettext module if message catalog file missing to
> prevent error message from being logged.

I already posted a patch against the gettext module itself with a
similar rationale, which I think is a better place for this:

  https://savannah.gnu.org/bugs/?35880

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

