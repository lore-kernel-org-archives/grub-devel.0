Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CZCb8-0002ny-6x
	for mharc-grub-devel@gnu.org; Tue, 30 Nov 2004 13:19:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CZCb5-0002m9-I1
	for grub-devel@gnu.org; Tue, 30 Nov 2004 13:19:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CZCb2-0002jc-Cl
	for grub-devel@gnu.org; Tue, 30 Nov 2004 13:19:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CZCb2-0002jT-9l
	for grub-devel@gnu.org; Tue, 30 Nov 2004 13:19:28 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CZCQy-0006qY-Op
	for grub-devel@gnu.org; Tue, 30 Nov 2004 13:09:04 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id F0CDA8BAA
	for <grub-devel@gnu.org>; Tue, 30 Nov 2004 18:56:31 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 14470-02; Tue, 30 Nov 2004 18:56:30 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 59B7482C8; Tue, 30 Nov 2004 18:56:27 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id F1112C084; Tue, 30 Nov 2004 18:56:26 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87actg8ehq.fsf@marco.marco-g.com>
	<87oehn5a94.fsf@marco.marco-g.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 30 Nov 2004 17:55:16 +0000
In-Reply-To: <87oehn5a94.fsf@marco.marco-g.com> (Marco Gerards's message of
	"Wed, 24 Nov 2004 19:15:35 +0000")
Message-ID: <87u0r7cjcr.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Cc: 
Subject: Re: Partition modules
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
X-List-Received-Date: Tue, 30 Nov 2004 18:19:32 -0000

Marco Gerards <metgerards@student.han.nl> writes:

> Marco Gerards <metgerards@student.han.nl> writes:
>
>> Here is a patch to modulize partition support.  At the moment it will
>> create pc.mod, amiga.mod and apple.mod.  Loading one of these modules
>> will give support for that specific partition map.  
>
> And here is version 2 of the patch.  I have made the requested
> changes.

[...]

> Can I check in this patch?

Until now no-one replied.  I will apply this patch next Thursday if no
one reports a problem with it.

Thanks,
Marco



