Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJHl4-0004Z1-6y
	for mharc-grub-devel@gnu.org; Sun, 17 Oct 2004 16:36:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJHl0-0004Xu-FQ
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:36:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJHkz-0004XX-PJ
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:35:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJHkz-0004XU-Ly
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:35:57 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CJHdf-0004p1-8b
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:28:23 -0400
Received: from localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id CB3F0F5EA492
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:28:22 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 17 Oct 2004 22:28:58 +0200
User-Agent: KMail/1.6.1
References: <873c0ekehw.fsf@marco.marco-g.com>
In-Reply-To: <873c0ekehw.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200410172228.58224.okuji@enbug.org>
Subject: Re: VGA terminal fixes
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
X-List-Received-Date: Sun, 17 Oct 2004 20:36:00 -0000

On Saturday 16 October 2004 14:56, Marco Gerards wrote:
> Here is a patch to fix all these issues.  #3 is solved by using
> double buffering.  At the moment that seems the best solution to me. 
> To make this possible two pages are required, so I changed the mode
> from mode 0x12 to mode 0x10.  So now the screens height is 350
> instead of 480.

Excellent!

Okuji


