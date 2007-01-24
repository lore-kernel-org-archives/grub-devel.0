Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H9rFu-0003KB-DL
	for mharc-grub-devel@gnu.org; Wed, 24 Jan 2007 18:10:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H9rFs-0003Gs-6W
	for grub-devel@gnu.org; Wed, 24 Jan 2007 18:10:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H9rFp-0003FE-HT
	for grub-devel@gnu.org; Wed, 24 Jan 2007 18:10:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H9rFp-0003F3-Al
	for grub-devel@gnu.org; Wed, 24 Jan 2007 18:10:09 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1H9rFo-0004Ru-Vh
	for grub-devel@gnu.org; Wed, 24 Jan 2007 18:10:09 -0500
Received: from root by ciao.gmane.org with local (Exim 4.43)
	id 1H9rFi-00076N-Ak
	for grub-devel@gnu.org; Thu, 25 Jan 2007 00:10:02 +0100
Received: from wwwgate32.motorola.com ([136.182.158.145])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 25 Jan 2007 00:10:02 +0100
Received: from dave-gmane by wwwgate32.motorola.com with local (Gmexim 0.1
	(Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 25 Jan 2007 00:10:02 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: David Wuertele <dave-gmane@bfnet.com>
Date: Wed, 24 Jan 2007 19:22:21 +0000 (UTC)
Message-ID: <loom.20070124T201325-391@post.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@sea.gmane.org
X-Gmane-NNTP-Posting-Host: main.gmane.org
User-Agent: Loom/3.14 (http://gmane.org/)
X-Loom-IP: 136.182.158.145 (Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.0.3) Gecko/20060526 Red Hat/1.5.0.3-0.2.EL4 Firefox/1.5.0.3
	pango-text)
Sender: news <news@sea.gmane.org>
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Cross-target in grub legacy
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
X-List-Received-Date: Wed, 24 Jan 2007 23:10:12 -0000

I am using grub for an embedded system that needs the bootp and dhcp features
of grub legacy.  How do I build grub legacy so that I can target a different
platform?

In Grub 2, presumably I can run configure like this:

./configure --host=i386-linux --target=my-other-platform --prefix=/path/to/tools

I believe that would give me a grub-install which I could execute on the
i386-linux host to install grub on a disk image for my-other-platform.  I
would like to do this with grub-0.97.

Is there support in grub-0.97 for installing on different platforms?

Thanks,
Dave




