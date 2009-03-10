Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhBgQ-0008Sb-5A
	for mharc-grub-devel@gnu.org; Tue, 10 Mar 2009 19:48:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhBgO-0008Qz-Na
	for grub-devel@gnu.org; Tue, 10 Mar 2009 19:48:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhBgN-0008OJ-2b
	for grub-devel@gnu.org; Tue, 10 Mar 2009 19:48:23 -0400
Received: from [199.232.76.173] (port=52673 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhBgM-0008O1-Qb
	for grub-devel@gnu.org; Tue, 10 Mar 2009 19:48:22 -0400
Received: from main.gmane.org ([80.91.229.2]:32844 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1LhBgM-0004gl-B3
	for grub-devel@gnu.org; Tue, 10 Mar 2009 19:48:22 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1LhBgL-00052C-44
	for grub-devel@gnu.org; Tue, 10 Mar 2009 23:48:21 +0000
Received: from 65.111.170.175 ([65.111.170.175])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 10 Mar 2009 23:48:21 +0000
Received: from grante by 65.111.170.175 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 10 Mar 2009 23:48:21 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Grant Edwards <grante@visi.com>
Date: Tue, 10 Mar 2009 23:48:09 +0000 (UTC)
Message-ID: <gp6u7p$sc8$1@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: 65.111.170.175
User-Agent: slrn/pre0.9.9-102 (Linux)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Boot delay when using grub.efi on Mac Mini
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
X-List-Received-Date: Tue, 10 Mar 2009 23:48:24 -0000

On 2009-03-10, Grant Edwards <grante@visi.com> wrote:

> I installed EFI grub (svn r2024) on a Mac Mini (1.8GHz Core 2
> Duo) following the instructions at http://grub.enbug.org/TestingOnEFI.
>
> Grub seems to work fine: the menu works, and I can either boot
> a Linux kernel or I can "chainload" OS X via /usr/standalone/i386/boot.efi.

One more problem I haven't figured out: the control keys don't
work (known issue), so after you've edited a menu entry, how do
you boot it?

-- 
Grant Edwards                   grante             Yow! Quick, sing me the
                                  at               BUDAPEST NATIONAL ANTHEM!!
                               visi.com            



