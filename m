Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BOOBy-0004C5-77
	for mharc-grub-devel@gnu.org; Thu, 13 May 2004 17:56:38 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BOOBq-0004AW-Iu
	for grub-devel@gnu.org; Thu, 13 May 2004 17:56:30 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BOOBG-0003mR-LJ
	for grub-devel@gnu.org; Thu, 13 May 2004 17:56:27 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BOOBE-0003jx-4s
	for grub-devel@gnu.org; Thu, 13 May 2004 17:55:54 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 8020A8483
	for <grub-devel@gnu.org>; Thu, 13 May 2004 23:53:10 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 32718-02 for <grub-devel@gnu.org>;
	Thu, 13 May 2004 23:53:09 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 9A9A584A7
	for <grub-devel@gnu.org>; Thu, 13 May 2004 23:53:08 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 99656C045
	for <grub-devel@gnu.org>; Thu, 13 May 2004 22:53:03 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87ekpoe3qx.fsf@marco.marco-g.com>
	<200405132330.45053.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 13 May 2004 23:55:13 +0200
In-Reply-To: <200405132330.45053.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Thu, 13 May 2004 23:30:45 +0200")
Message-ID: <87d658c7r2.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: UFS support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 13 May 2004 21:56:36 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Thursday 13 May 2004 17:38, Marco Gerards wrote:
>> - minixfs
>
> If you can, please add support for version 2 as well. Currently, GRUB 
> Legacy supports only version 1 (I have a patch for version 2 locally, 
> though).

Ok.  That is not hard to do.

>> If I forgot to mention one important filesystem, please tell me.
>> Requests for less important are of course welcome, but do not expect
>> anything.
>
> Probably these are less important, but some people would want these:
>
> - cramfs
> - squashfs
> - jffs
> - jffs2
> - ntfs

I will keep those in mind, but no promises. (I haven't even heard
about the first 4).

--
Marco



