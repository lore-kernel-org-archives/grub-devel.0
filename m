Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DoIwJ-0008Qi-SM
	for mharc-grub-devel@gnu.org; Fri, 01 Jul 2005 06:40:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DoIt0-0007q8-61
	for grub-devel@gnu.org; Fri, 01 Jul 2005 06:36:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DoIsk-0007kj-Cf
	for grub-devel@gnu.org; Fri, 01 Jul 2005 06:36:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DoIsj-0007Xu-G5
	for grub-devel@gnu.org; Fri, 01 Jul 2005 06:36:25 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DoIwk-00023S-41
	for grub-devel@gnu.org; Fri, 01 Jul 2005 06:40:34 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 806F88E7D
	for <grub-devel@gnu.org>; Fri,  1 Jul 2005 12:35:17 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 25461-03 for <grub-devel@gnu.org>;
	Fri,  1 Jul 2005 11:40:05 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 949F78BE6
	for <grub-devel@gnu.org>; Fri,  1 Jul 2005 12:35:14 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 384E8C048
	for <grub-devel@gnu.org>; Fri,  1 Jul 2005 12:35:14 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42C410AE.1030707@linbox.com> <42C507F5.4020102@linbox.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 01 Jul 2005 12:35:14 +0200
In-Reply-To: <42C507F5.4020102@linbox.com> (Ludovic Drolez's message of
	"Fri, 01 Jul 2005 11:08:05 +0200")
Message-ID: <871x6iq0f1.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Broken A20 gate handling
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
X-List-Received-Date: Fri, 01 Jul 2005 10:40:02 -0000

Ludovic Drolez <ldrolez@linbox.com> writes:

> Ludovic Drolez wrote:
>> I think it's really important to fix grub's code (by stealing code
>> from isolinux ?),
>
> Also, I've just found that for the linux kernel, they also used
> sys/isolinux's code.

Didn't syslinux/isolinux use linux code?

I think it is not possible for us to use syslinux/isolinux code I
think.  For GRUB the copyrights need to be assigned to the FSF before
a patch can be applied.  But we can write code to fix this problem
ourselves, hopefully someone will send in a patch for this.

--
Marco



