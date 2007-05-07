Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HlAUs-00033l-O5
	for mharc-grub-devel@gnu.org; Mon, 07 May 2007 17:11:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HlAUr-00032Y-PB
	for grub-devel@gnu.org; Mon, 07 May 2007 17:11:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HlAUq-00032L-5q
	for grub-devel@gnu.org; Mon, 07 May 2007 17:11:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HlAUq-00032I-07
	for grub-devel@gnu.org; Mon, 07 May 2007 17:11:52 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HlANo-0001Jj-NZ
	for grub-devel@gnu.org; Mon, 07 May 2007 17:04:36 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 82EE03D155F2E
	for <grub-devel@gnu.org>; Tue,  8 May 2007 03:04:50 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 61D3D3D155F2D
	for <grub-devel@gnu.org>; Tue,  8 May 2007 03:04:50 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 7 May 2007 21:48:29 +0200
User-Agent: KMail/1.9.4
References: <200705061558.l46Fw22b030347@correoredir01.dinaserver.com>
	<20070507190400.GA23505@aragorn>
	<200705072132.44519.okuji@enbug.org>
In-Reply-To: <200705072132.44519.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200705072148.29164.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000006, version=0.17.2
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
X-List-Received-Date: Mon, 07 May 2007 21:11:54 -0000

On Monday 07 May 2007 21:32, Yoshinori K. Okuji wrote:
> On Monday 07 May 2007 21:04, Robert Millan wrote:
> > Do you have an idea on how to build these floppy images?  The
> > instructions about concatenating boot.img with core.img don't work here.
>
> Strange... it worked in the past, but doesn't now. There must be a bug.

Ah, no. After I recompiled it from scratch, I can just create a floppy image:

$ cat boot.img core.img | dd of=foo.img seek=0 conv=notrunc

Okuji


