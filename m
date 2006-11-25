Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gnnnf-0006Rh-1P
	for mharc-grub-devel@gnu.org; Fri, 24 Nov 2006 22:01:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gnnnd-0006Ql-8I
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:01:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gnnnc-0006QQ-St
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:01:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gnnnc-0006QN-Nm
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:01:52 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gnnnb-00006c-Tp
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:01:52 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 29A7C3C79B06D
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 06:51:21 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 033403C79B06C
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 06:51:21 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 25 Nov 2006 04:01:50 +0100
User-Agent: KMail/1.8.2
References: <1163797845.20484.20.camel@basalt>
In-Reply-To: <1163797845.20484.20.camel@basalt>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200611250401.50854.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.070656, version=0.17.2
Subject: Re: multiboot2: remove "a.out kludge" requirement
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
X-List-Received-Date: Sat, 25 Nov 2006 03:01:53 -0000

On Friday 17 November 2006 22:10, Hollis Blanchard wrote:
> One requirement listed for multiboot2 was that ELF headers should be
> ignored, because NetBSD was setting their ELF addresses incorrectly.
> This has now been fixed (see
> http://www.netbsd.org/cgi-bin/query-pr-single.pl?number=32865), so I've
> removed that requirement.
>
> ELF headers tell you where to load an executable far better than the
> kludge, so it really doesn't make sense to ignore ELF.

Still, it is sometimes useful to override information. I do not think it is 
necessary to change the behavior.

Okuji


