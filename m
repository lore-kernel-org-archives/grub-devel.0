Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7bAg-0006uG-Js
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2004 10:54:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7bAf-0006uA-Bo
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:54:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7bAd-0006tf-J1
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:54:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7bAd-0006tV-HE
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:54:07 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7b4y-0001Ei-Hh
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:48:16 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 08096A032
	for <grub-devel@gnu.org>; Wed, 15 Sep 2004 16:40:06 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 06987-01 for <grub-devel@gnu.org>;
	Wed, 15 Sep 2004 16:40:04 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id C2184A02F
	for <grub-devel@gnu.org>; Wed, 15 Sep 2004 16:40:03 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 5257BC046
	for <grub-devel@gnu.org>; Wed, 15 Sep 2004 16:40:03 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <874qm29gyk.fsf@marco.marco-g.com>
	<87llfcpdyf.fsf@marco.marco-g.com>
	<200409151147.13857.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 15 Sep 2004 14:40:00 +0000
In-Reply-To: <200409151147.13857.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Wed, 15 Sep 2004 11:47:13 +0200")
Message-ID: <871xh3iojj.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Normal mode linux and multiboot loaders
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
X-List-Received-Date: Wed, 15 Sep 2004 14:54:09 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> If Hurd does not want to change, you should quote arguments rather than 
> changing the semantics. I don't like inconsistency.

Right.  So for now we will assume arguments like these are quoted.  I
will remove this part of the patch so thinks stay as they are.

>> I can upload a GRUB 2 floppy somewhere including a grub.cfg and GRUB
>> 2 patched with this patch so people can test GRUB 2.  Please tell me
>> if you want that and I will do so.
>
> I don't think binary distributions are useful at the moment, since GRUB 
> 2 is not stable. But it is nice to provide a script to make an image 
> easily.

Ok.

Thanks,
Marco



