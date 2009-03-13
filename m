Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LiA6r-0001df-Jx
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2009 12:19:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LiA6q-0001bo-0V
	for grub-devel@gnu.org; Fri, 13 Mar 2009 12:19:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LiA6l-0001WM-7V
	for grub-devel@gnu.org; Fri, 13 Mar 2009 12:19:43 -0400
Received: from [199.232.76.173] (port=40230 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LiA6k-0001Vy-RF
	for grub-devel@gnu.org; Fri, 13 Mar 2009 12:19:38 -0400
Received: from main.gmane.org ([80.91.229.2]:41365 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1LiA6k-0002FW-HF
	for grub-devel@gnu.org; Fri, 13 Mar 2009 12:19:38 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1LiA6h-0003fj-Lv
	for grub-devel@gnu.org; Fri, 13 Mar 2009 16:19:36 +0000
Received: from 65.111.170.175 ([65.111.170.175])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 13 Mar 2009 16:19:35 +0000
Received: from grante by 65.111.170.175 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 13 Mar 2009 16:19:35 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Grant Edwards <grante@visi.com>
Date: Fri, 13 Mar 2009 16:19:21 +0000 (UTC)
Message-ID: <gpe129$jk9$1@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org> <gp6u7p$sc8$1@ger.gmane.org>
	<48f46e890903101858k73ca6673qc56dac25fad8d0d0@mail.gmail.com>
	<gp8k24$d44$1@ger.gmane.org> <gp9d0l$ad1$1@ger.gmane.org>
	<gp9emh$f30$1@ger.gmane.org> <49B83E6B.1040300@gmail.com>
	<gp9f95$f30$3@ger.gmane.org>
	<48f46e890903111917o204a235s7dd808c79f3c184f@mail.gmail.com>
	<gpb6mm$579$1@ger.gmane.org>
	<48f46e890903130359r2a8eda3enff50f2db108c7174@mail.gmail.com>
	<gpdqek$qbs$1@ger.gmane.org> <49BA7E18.8080509@gmail.com>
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
X-List-Received-Date: Fri, 13 Mar 2009 16:19:44 -0000

On 2009-03-13, phcoder <phcoder@gmail.com> wrote:

> Have you tried booting from hfs+ on msdos?

Actually I haven't.  I found multiple postings in various
places saying that Mac firmware would only boot from USB drives
if they were GPT partitioned, so I never bothered to try it.

I'll give that a try as well.

-- 
Grant Edwards                   grante             Yow! Vote for ME -- I'm
                                  at               well-tapered, half-cocked,
                               visi.com            ill-conceived and
                                                   TAX-DEFERRED!



