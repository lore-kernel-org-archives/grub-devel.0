Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHiFp-0008Qs-DM
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 11:15:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHiFn-0008P1-4V
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:15:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHiFj-0008NX-Sc
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:15:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHiFj-0008NN-Gx
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:15:03 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JHiFj-0006lR-Bo
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:15:03 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JHiFd-0001ws-PR
	for grub-devel@gnu.org; Wed, 23 Jan 2008 16:14:57 +0000
Received: from adsl-69-234-179-184.dsl.irvnca.pacbell.net ([69.234.179.184])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 16:14:57 +0000
Received: from wa1ter by adsl-69-234-179-184.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 16:14:57 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Wed, 23 Jan 2008 08:15:23 -0800
Organization: none
Message-ID: <fn7p5q$77r$1@ger.gmane.org>
References: <20080119170105.GJ1341@kirkkit.kollasch.net>	<fmtfdf$ano$1@ger.gmane.org>
	<ca0f59980801221058u7472148g236121871a0d40db@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-179-184.dsl.irvnca.pacbell.net
User-Agent: Thunderbird 3.0a1pre (X11/2008012305)
In-Reply-To: <ca0f59980801221058u7472148g236121871a0d40db@mail.gmail.com>
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: UFS (FFS) support seems broken in grub2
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
X-List-Received-Date: Wed, 23 Jan 2008 16:15:07 -0000

Bean wrote:
> This patch should fix the problem...

Yes, thanks!  I had to use the -l flag before patch would use it,
and even then the last hunk needed increased fuzz.

Are you going to commit it today?



