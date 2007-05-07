Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hl8mO-0006NA-Bn
	for mharc-grub-devel@gnu.org; Mon, 07 May 2007 15:21:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hl8mM-0006IY-OZ
	for grub-devel@gnu.org; Mon, 07 May 2007 15:21:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hl8mK-0006A2-3t
	for grub-devel@gnu.org; Mon, 07 May 2007 15:21:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hl8mJ-00069n-VU
	for grub-devel@gnu.org; Mon, 07 May 2007 15:21:48 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1Hl8fJ-0003OC-8E
	for grub-devel@gnu.org; Mon, 07 May 2007 15:14:33 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 1546A3D155F2C
	for <grub-devel@gnu.org>; Tue,  8 May 2007 01:14:45 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id D5BE33D155F0E
	for <grub-devel@gnu.org>; Tue,  8 May 2007 01:14:44 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 7 May 2007 21:14:31 +0200
User-Agent: KMail/1.9.4
References: <20070505163013.GA13246@aragorn>
In-Reply-To: <20070505163013.GA13246@aragorn>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200705072114.31441.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000117, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: pretty colors in gfxterm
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
X-List-Received-Date: Mon, 07 May 2007 19:21:51 -0000

On Saturday 05 May 2007 18:30, Robert Millan wrote:
> Is it possible to archieve a similar effect to what "color cyan/blue
> white/blue" does in grub legacy, but with grub2 gfxterm?

Theoretically, of course. I didn't implement it, simply because I didn't think 
this was so important.

> This setup has been the default in debian for a while, and we need to
> provide something similar if we don't want our users to miss the "blue
> thingy" during the big migration we're planning.
>
> Ah yes, I forgot to mention we're planning a big migration :-).  Here are
> the details:
>
>   http://wiki.debian.org/GrubTransition

I would say that this is still hard. Especially, I miss security-related 
features. They are easy to implement, but I postponed it, because I was 
planning to rewrite the menu code significantly. But I still don't get much 
time to perform this, and I have no idea on when I will be able to.

Besides that, it is really necessary to check what workarounds for buggy 
BIOSes are missing in GRUB 2. The current bootstrap code on PC is based on 
somewhere around GRUB 0.96, so it is a bit outdated.

Okuji


