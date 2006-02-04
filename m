Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F5UjW-0008Qx-EP
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2006 16:14:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F5UjT-0008Pc-Ed
	for grub-devel@gnu.org; Sat, 04 Feb 2006 16:14:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F5UjK-0008NP-Nz
	for grub-devel@gnu.org; Sat, 04 Feb 2006 16:14:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F5UjJ-0008N4-Gh
	for grub-devel@gnu.org; Sat, 04 Feb 2006 16:14:01 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F5UiZ-00005K-Oj
	for grub-devel@gnu.org; Sat, 04 Feb 2006 16:13:15 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id D4CEA3C00628F
	for <grub-devel@gnu.org>; Sat,  4 Feb 2006 22:54:52 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 7A4B43C00628D
	for <grub-devel@gnu.org>; Sat,  4 Feb 2006 22:54:52 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 4 Feb 2006 22:10:34 +0100
User-Agent: KMail/1.8.2
References: <3377.213.81.186.66.1138887115.squirrel@mail.morph.sk>
In-Reply-To: <3377.213.81.186.66.1138887115.squirrel@mail.morph.sk>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200602042210.34906.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.019744, version=0.17.2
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
X-List-Received-Date: Sat, 04 Feb 2006 21:14:12 -0000

On Thursday 02 February 2006 14:31, Lubomir Kundrak wrote:
> I am currently working on BSD port of GRUB, so I first need
> the basic utilities to work.  I decided to rewrite
> grub-mkdevicemap, because the old version was hard to modify,
> and actually didn't use all the information provided by the
> kernel.

I don't know why you thought it is difficult to modify. grub-mkdevicemap.c is 
based on lib/device.c in GRUB Legacy, which works well with *BSD.

> Changelog entry and uuencoded source file is bellow

I could not record it correctly. Can you attach it as a plain text?

Thanks,
Okuji


