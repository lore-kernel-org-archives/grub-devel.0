Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HjjDD-0000NA-Ez
	for mharc-grub-devel@gnu.org; Thu, 03 May 2007 17:51:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HjjDC-0000Mf-94
	for grub-devel@gnu.org; Thu, 03 May 2007 17:51:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HjjDA-0000LW-D3
	for grub-devel@gnu.org; Thu, 03 May 2007 17:51:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HjjDA-0000LQ-4N
	for grub-devel@gnu.org; Thu, 03 May 2007 17:51:40 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1Hjj6a-0005kE-5j
	for grub-devel@gnu.org; Thu, 03 May 2007 17:44:52 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 448DC3D124B31
	for <grub-devel@gnu.org>; Fri,  4 May 2007 03:43:22 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 272273D124B2F
	for <grub-devel@gnu.org>; Fri,  4 May 2007 03:43:22 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 3 May 2007 23:44:51 +0200
User-Agent: KMail/1.8.2
References: <20070503185011.GA23556@aragorn>
In-Reply-To: <20070503185011.GA23556@aragorn>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200705032344.51690.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000001, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] terminal is not set back to console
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
X-List-Received-Date: Thu, 03 May 2007 21:51:42 -0000

On Thursday 03 May 2007 20:50, Robert Millan wrote:
> When using gfxterm, and booting a kernel in this mode, Linux won't be able
> to print anything to the console.  This patch fixes it so that terminal is
> set back to normal console during deinitialisation.
>
> Tested and known to work, although I'm not 1:1 sure if this is the right
> place to do it.

Yes, this is good.

Thanks,
Okuji


