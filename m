Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQDuA-0005s9-4x
	for mharc-grub-devel@gnu.org; Wed, 20 Sep 2006 22:03:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQDu8-0005rl-2y
	for grub-devel@gnu.org; Wed, 20 Sep 2006 22:03:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQDu6-0005r8-68
	for grub-devel@gnu.org; Wed, 20 Sep 2006 22:03:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQDu6-0005r5-2w
	for grub-devel@gnu.org; Wed, 20 Sep 2006 22:03:06 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GQDxV-000233-Gt
	for grub-devel@gnu.org; Wed, 20 Sep 2006 22:06:37 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 484FC3CBF63EF
	for <grub-devel@gnu.org>; Thu, 21 Sep 2006 06:24:23 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id D90663CBF63EC
	for <grub-devel@gnu.org>; Thu, 21 Sep 2006 06:24:22 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 21 Sep 2006 04:02:36 +0200
User-Agent: KMail/1.8.2
References: <Pine.LNX.4.64.0609201155110.19747@indiana.corp.fedex.com>
In-Reply-To: <Pine.LNX.4.64.0609201155110.19747@indiana.corp.fedex.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200609210402.36773.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.489922, version=0.17.2
Subject: Re: how to increase commandline size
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
X-List-Received-Date: Thu, 21 Sep 2006 02:03:08 -0000

On Wednesday 20 September 2006 06:16, Jeff Chua wrote:
> I need to pass parameters such as network IP, mask, hostname in grub.cfg,
> but currently grub2 can only handle up to 100 bytes???

100? No. 0x100? Yes. From the Linux/i386 boot protocol:

The kernel command line is a null-terminated string currently up to
255 characters long, plus the final null.  A string that is too long
will be automatically truncated by the kernel, a boot loader may allow
a longer command line to be passed to permit future kernels to extend
this limit.

Okuji


