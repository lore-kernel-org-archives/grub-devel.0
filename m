Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H7DTC-0006nB-My
	for mharc-grub-devel@gnu.org; Wed, 17 Jan 2007 11:17:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H7DTA-0006n6-Oh
	for grub-devel@gnu.org; Wed, 17 Jan 2007 11:17:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H7DT7-0006ls-Vi
	for grub-devel@gnu.org; Wed, 17 Jan 2007 11:17:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H7DT7-0006lm-RH
	for grub-devel@gnu.org; Wed, 17 Jan 2007 11:16:57 -0500
Received: from [80.91.229.2] (helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1H7DT7-0006Yn-CL
	for grub-devel@gnu.org; Wed, 17 Jan 2007 11:16:57 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1H7DSv-0007H7-Ds
	for grub-devel@gnu.org; Wed, 17 Jan 2007 17:16:45 +0100
Received: from 212.41.228.52 ([212.41.228.52])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 17 Jan 2007 17:16:45 +0100
Received: from robe by 212.41.228.52 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 17 Jan 2007 17:16:45 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Michael Renner <robe@amd.co.at>
Date: Wed, 17 Jan 2007 16:16:33 +0000 (UTC)
Message-ID: <loom.20070117T171501-327@post.gmane.org>
References: <loom.20070116T191329-531@post.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@sea.gmane.org
X-Gmane-NNTP-Posting-Host: main.gmane.org
User-Agent: Loom/3.14 (http://gmane.org/)
X-Loom-IP: 212.41.228.52 (Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.1) Gecko/20061204 Firefox/2.0.0.1)
Sender: news <news@sea.gmane.org>
Subject: Re: Installing grub 1.95 on a GPT-partitioned system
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
X-List-Received-Date: Wed, 17 Jan 2007 16:17:01 -0000

Michael Renner <robe <at> amd.co.at> writes:

> GRUB 2 (1.95) refused to get installed on a GPT-partitioned server.

[..]

Just wanted to follow-up that GRUB 0.97 with Marco's patch [1] worked
flawlessly, I'm using that until those issues are sorted out in GRUB2.

[1] http://lists.gnu.org/archive/html/bug-grub/2006-07/msg00037.html

best regards,
Michael renner



