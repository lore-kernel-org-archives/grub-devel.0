Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJI4K-00045q-Co
	for mharc-grub-devel@gnu.org; Sun, 17 Oct 2004 16:55:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJI4I-00041W-JQ
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:55:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJI4H-0003zb-Gu
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:55:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJI4H-0003zO-CX
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:55:53 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CJHwx-0007Fm-Uk
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:48:20 -0400
Received: from localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 809C1F5EA492
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:48:19 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 17 Oct 2004 22:48:54 +0200
User-Agent: KMail/1.6.1
References: <878ya8144h.fsf@marco.marco-g.com>
	<200410172228.03575.okuji@enbug.org>
	<874qktnkxp.fsf@marco.marco-g.com>
In-Reply-To: <874qktnkxp.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200410172248.54772.okuji@enbug.org>
Subject: Re: Framebuffer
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
X-List-Received-Date: Sun, 17 Oct 2004 20:55:55 -0000

On Sunday 17 October 2004 22:34, Marco Gerards wrote:
> The same idea but the other way around.  A library is fine for me.
> The main idea why I suggested videodrivers is that you really
> implement drivers and not a terminal.

Well, if you can use two framebuffer terminals, how do you choose one, 
if you use a single terminal called "framebuffer"?

For example, on a SiS chipset, it might be possible to use a VESA driver 
and a SiS-specific driver. If GRUB has "vesa" and "sisfb", we can just 
use "terminal vesa" or "terminal sisfb".

Okuji


