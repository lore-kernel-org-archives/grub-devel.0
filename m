Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLiMo-0005cs-R8
	for mharc-grub-devel@gnu.org; Sun, 03 Feb 2008 12:10:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLiMn-0005cb-3x
	for grub-devel@gnu.org; Sun, 03 Feb 2008 12:10:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLiMl-0005cJ-Mu
	for grub-devel@gnu.org; Sun, 03 Feb 2008 12:10:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLiMl-0005cG-EN
	for grub-devel@gnu.org; Sun, 03 Feb 2008 12:10:51 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JLiMl-0002zm-2r
	for grub-devel@gnu.org; Sun, 03 Feb 2008 12:10:51 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JLiMd-0000w1-Q9
	for grub-devel@gnu.org; Sun, 03 Feb 2008 17:10:43 +0000
Received: from adsl-69-234-187-100.dsl.irvnca.pacbell.net ([69.234.187.100])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 03 Feb 2008 17:10:43 +0000
Received: from wa1ter by adsl-69-234-187-100.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 03 Feb 2008 17:10:43 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Sun, 03 Feb 2008 09:11:23 -0800
Organization: none
Message-ID: <fo4si9$21c$1@ger.gmane.org>
References: <20080203163933.GJ1756@kirkkit.kollasch.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-187-100.dsl.irvnca.pacbell.net
User-Agent: Thunderbird 3.0a1pre (X11/2008020304)
In-Reply-To: <20080203163933.GJ1756@kirkkit.kollasch.net>
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: multiboot2 vs. grub2 implementation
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
X-List-Received-Date: Sun, 03 Feb 2008 17:10:53 -0000

jakllsch@kollasch.net wrote:
> Hi,
>
> In the course of actually trying to use the MultibootDraft, I've discovered
> some places where the draft and the grub2 implementation differ...

Hi Jonathan,

Are you using grub2/cvs with or without Bean's latest multiboot patch?
It still hasn't been committed, and I was about to ask about it anyway.
Without that patch, multiboot doesn't work.



