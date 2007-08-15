Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ILjdi-0007mk-Ii
	for mharc-grub-devel@gnu.org; Thu, 16 Aug 2007 14:00:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ILjdf-0007ib-7H
	for grub-devel@gnu.org; Thu, 16 Aug 2007 14:00:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ILjde-0007gu-74
	for grub-devel@gnu.org; Thu, 16 Aug 2007 14:00:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ILjde-0007gf-2i
	for grub-devel@gnu.org; Thu, 16 Aug 2007 14:00:06 -0400
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1ILjdd-0001op-Kv
	for grub-devel@gnu.org; Thu, 16 Aug 2007 14:00:05 -0400
Received: from root by ciao.gmane.org with local (Exim 4.43)
	id 1ILjda-0007rY-8i
	for grub-devel@gnu.org; Thu, 16 Aug 2007 20:00:02 +0200
Received: from rrcs-66-27-48-50.west.biz.rr.com ([66.27.48.50])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 16 Aug 2007 20:00:02 +0200
Received: from hairpinblue by rrcs-66-27-48-50.west.biz.rr.com with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 16 Aug 2007 20:00:02 +0200
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Steven <hairpinblue@yahoo.com>
Date: Wed, 15 Aug 2007 21:46:49 +0000 (UTC)
Message-ID: <f9vs89$uon$1@sea.gmane.org>
References: <ef8c225f0708150837l11f755e1q13da9fe6d1e1373e@mail.gmail.com>
	<ef8c225f0708151056qa93e4d6k7897a852b1fb46d5@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Complaints-To: usenet@sea.gmane.org
X-Gmane-NNTP-Posting-Host: rrcs-66-27-48-50.west.biz.rr.com
User-Agent: Pan/0.129 (Benson & Hedges Moscow Gold)
Sender: news <news@sea.gmane.org>
X-Detected-Kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Booting from grub 2 console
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
X-List-Received-Date: Thu, 16 Aug 2007 18:00:07 -0000

If you're using Debian Stable (Etch) then you want to work with /boot/
grub/menu.lst .  The command `update-grub` will typically generate the 
correct entries for you as long as you've followed standard Debian 
procedure for building and installing kernels.



