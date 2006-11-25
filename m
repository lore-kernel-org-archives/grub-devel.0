Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gnnvt-0003RZ-47
	for mharc-grub-devel@gnu.org; Fri, 24 Nov 2006 22:10:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gnnvs-0003RK-DL
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:10:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gnnvr-0003R7-Di
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:10:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gnnvr-0003R4-8h
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:10:23 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gnnvr-0001Af-05
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:10:23 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 481573C79B06D
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 06:59:52 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 215F73C79B06C
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 06:59:52 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 25 Nov 2006 04:10:21 +0100
User-Agent: KMail/1.8.2
References: <iss.8f960c3c.4ebf.45648480.44026.78@relay0i.sun.com>
	<4564B959.10102@sun.com> <1164420570.3827.16.camel@diesel>
In-Reply-To: <1164420570.3827.16.camel@diesel>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200611250410.21561.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.404047, version=0.17.2
Subject: Re: multiboot2: variable data size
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
X-List-Received-Date: Sat, 25 Nov 2006 03:10:24 -0000

On Saturday 25 November 2006 03:09, Hollis Blanchard wrote:
> On Wed, 2006-11-22 at 12:55 -0800, Joe Bonasera wrote:
> > If grub2 really needs to make the
> > format/content variant, I would much rather see it vary based on the
> > target OS type. Or better yet, just always use the larger size data
> > types/content - even for 32 bit booting.
>
> I agree; I think experience has shown that not changing the data size at
> all is the best solution. That will also simplify the GRUB
> implementation, and I will make that change (to code and spec) soon.

I disagree. Please don't make such a change. I'm not willing to make 
difference between i386 and x86_64 in the Multiboot Specification.

Okuji


