Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EHmpt-0006qQ-OU
	for mharc-grub-devel@gnu.org; Tue, 20 Sep 2005 14:27:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EHmps-0006q8-A5
	for grub-devel@gnu.org; Tue, 20 Sep 2005 14:27:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EHmpX-0006nX-Rp
	for grub-devel@gnu.org; Tue, 20 Sep 2005 14:27:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EHmpX-0006mF-MH
	for grub-devel@gnu.org; Tue, 20 Sep 2005 14:26:59 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EHmnR-0003b8-6Y
	for grub-devel@gnu.org; Tue, 20 Sep 2005 14:24:52 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 8B1188C3A
	for <grub-devel@gnu.org>; Tue, 20 Sep 2005 20:24:37 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 29060-04 for <grub-devel@gnu.org>;
	Tue, 20 Sep 2005 20:24:27 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id BDA0A8CB3
	for <grub-devel@gnu.org>; Tue, 20 Sep 2005 20:24:27 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 67C38C048
	for <grub-devel@gnu.org>; Tue, 20 Sep 2005 20:24:27 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87oe6nlt7j.fsf@student.han.nl>
	<200509201915.36722.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 20 Sep 2005 20:24:28 +0200
In-Reply-To: <200509201915.36722.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Tue, 20 Sep 2005 19:15:36 +0200")
Message-ID: <87k6hblhr7.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Building on the AMD64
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
X-List-Received-Date: Tue, 20 Sep 2005 18:27:20 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Tuesday 20 September 2005 04:17 pm, Marco Gerards wrote:
>> Here is a patch to make it possible to build GRUB 2 on the AMD64.  I
>> hope this is the cleanest way to solve this, but please correct me if
>> I am wrong; I am not that familiar with autoconf, etc.
>
> I thought you were working on pure 64-bit support...

No, what made you think that?  I don't see the use of pure 64 bits
support.  I just want to compile GRUB 2 so I can use it.

--
Marco



