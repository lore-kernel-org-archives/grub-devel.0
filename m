Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsKNt-00080j-Nf
	for mharc-grub-devel@gnu.org; Tue, 12 Jul 2005 09:01:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DsKNm-0007xE-3Z
	for grub-devel@gnu.org; Tue, 12 Jul 2005 09:01:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsKNg-0007ty-DN
	for grub-devel@gnu.org; Tue, 12 Jul 2005 09:01:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DsKNe-0007jY-O2
	for grub-devel@gnu.org; Tue, 12 Jul 2005 09:00:58 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DsKPq-00043D-F3
	for grub-devel@gnu.org; Tue, 12 Jul 2005 09:03:14 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 185BC8B42
	for <grub-devel@gnu.org>; Tue, 12 Jul 2005 14:55:23 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 31563-08 for <grub-devel@gnu.org>;
	Tue, 12 Jul 2005 14:01:37 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 744D18AFF
	for <grub-devel@gnu.org>; Tue, 12 Jul 2005 14:55:13 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id DA656C048
	for <grub-devel@gnu.org>; Tue, 12 Jul 2005 14:55:12 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr> <200507121258.40668.okuji@enbug.org>
	<42D3B827.4090103@yahoo.fr>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 12 Jul 2005 14:55:13 +0200
In-Reply-To: <42D3B827.4090103@yahoo.fr> (Vincent Pelletier's message of
	"Tue, 12 Jul 2005 14:31:35 +0200")
Message-ID: <87hdf0p4jy.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [PATCH] Huge changes in mm.c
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
X-List-Received-Date: Tue, 12 Jul 2005 13:01:09 -0000

Vincent Pelletier <subdino2004@yahoo.fr> writes:

>> At a quick glance, one trivial bug is that GRUB_MM_ALIGN_LOG2 is set to 8 on 
>> 64-bit systems. This must be 5.
>
> Works 8|...

So with this change all problems are fixed?  In that case this patch
needs to be committed.

--
Marco



