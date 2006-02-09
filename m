Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F7K6e-00058d-6S
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2006 17:17:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F7K3M-00038t-Vl
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:14:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F7K3K-00037z-Fy
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:14:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F7K3K-00037s-7e
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:14:14 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F7K6x-0003k0-Ee
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:17:59 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id E0B573C00628F
	for <grub-devel@gnu.org>; Fri, 10 Feb 2006 00:00:37 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id A5C683C00628A
	for <grub-devel@gnu.org>; Fri, 10 Feb 2006 00:00:37 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 9 Feb 2006 23:14:10 +0100
User-Agent: KMail/1.8.2
References: <3377.213.81.186.66.1138887115.squirrel@mail.morph.sk>
	<200602042210.34906.okuji@enbug.org>
	<3553.213.81.186.66.1139238966.squirrel@mail.morph.sk>
In-Reply-To: <3553.213.81.186.66.1139238966.squirrel@mail.morph.sk>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200602092314.10549.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.083416, version=0.17.2
Subject: Re: Rewrite of grub-mkdevicemap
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
X-List-Received-Date: Thu, 09 Feb 2006 22:14:17 -0000

On Monday 06 February 2006 16:16, Lubomir Kundrak wrote:
> Current version doesn't due to a subtle bug.

Then, please fix the subtle bug. Why can't we make incremental development? I 
don't like to rewrite everything every time someone finds a bug.

> But anyways, when we can 
> get a list of disks, even with BIOS numbers in some cases, from kernel,
> why don't we?

Because it was not supported when GRUB Legacy was developed.

> Current version doesn't try to do any guess, and open()s 
> every disk to ensure that it exists, which is unnecessary, slow, and
> can even lead to crashes in case of faulty/strange hardware. (see the
> workaround for floppy).

I don't object to adding such support. But please keep it in mind that we 
should support old kernels as well.

Okuji


