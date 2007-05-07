Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hl8t4-0007rH-NE
	for mharc-grub-devel@gnu.org; Mon, 07 May 2007 15:28:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hl8t4-0007q0-02
	for grub-devel@gnu.org; Mon, 07 May 2007 15:28:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hl8t2-0007lj-7d
	for grub-devel@gnu.org; Mon, 07 May 2007 15:28:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hl8t2-0007lR-2B
	for grub-devel@gnu.org; Mon, 07 May 2007 15:28:44 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1Hl8m1-0004Wq-9D
	for grub-devel@gnu.org; Mon, 07 May 2007 15:21:29 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 38BEE3D155F2D;
	Tue,  8 May 2007 01:21:41 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 0DA393D155F2C;
	Tue,  8 May 2007 01:21:41 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Mon, 7 May 2007 21:21:27 +0200
User-Agent: KMail/1.9.4
References: <20070505173341.GA15785@aragorn>
In-Reply-To: <20070505173341.GA15785@aragorn>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200705072121.27841.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000000, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Cc: Robert Millan <rmh@aybabtu.com>
Subject: Re: grub-probe on powerpc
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
X-List-Received-Date: Mon, 07 May 2007 19:28:46 -0000

On Saturday 05 May 2007 19:33, Robert Millan wrote:
> update-grub needs grub-probe to run, which is only available in i386.
>
> In principle, this file should be portable.  I made this patch (currently
> applied in debian) to enable it on powerpc as well.  However, it seems to
> have runtime errors (detects size of hd0 as 0 bytes) that I can't debug
> (because I lack the hardware).
>
> Maybe someone can give it a try?

It should be portable, except for the list of init/fini function calls. This 
list can be different among architectures, so I have put this file to 
i386/pc.

Okuji


