Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dt2IN-0008Gd-Aw
	for mharc-grub-devel@gnu.org; Thu, 14 Jul 2005 07:54:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dt2IJ-0008E7-Vf
	for grub-devel@gnu.org; Thu, 14 Jul 2005 07:54:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dt2IG-0008B1-Qi
	for grub-devel@gnu.org; Thu, 14 Jul 2005 07:54:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dt2Hr-0007Un-Sz
	for grub-devel@gnu.org; Thu, 14 Jul 2005 07:53:56 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dt2Ec-0003vU-9D
	for grub-devel@gnu.org; Thu, 14 Jul 2005 07:50:34 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 8EE6C85BB
	for <grub-devel@gnu.org>; Thu, 14 Jul 2005 13:42:13 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 13118-10 for <grub-devel@gnu.org>;
	Thu, 14 Jul 2005 12:48:50 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 3EB268AB8
	for <grub-devel@gnu.org>; Thu, 14 Jul 2005 13:42:11 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 00A19C047
	for <grub-devel@gnu.org>; Thu, 14 Jul 2005 13:42:11 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D41C13.7060409@yahoo.fr> <200507141023.10637.okuji@enbug.org>
	<87y8897mbi.fsf@student.han.nl> <200507141313.06464.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 14 Jul 2005 13:42:13 +0200
In-Reply-To: <200507141313.06464.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Thu, 14 Jul 2005 13:13:06 +0200")
Message-ID: <87ll497gx6.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [FILE] Tune generation tool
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
X-List-Received-Date: Thu, 14 Jul 2005 11:54:25 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Thursday 14 July 2005 11:45, Marco Gerards wrote:
>> Right, but what if we want to add contirubted modules that have a
>> serious use, for example?  Things that are useful but can/will not
>> added to the rest of GRUB 2.
>
> Why cannot they be added? Modules should be categorized according to their 
> functions. Can you give me an example?

Something that uses code from another project perhaps?  Or something
that does not fit cleanly in the rest of GRUB or so.  Perhaps a SCSI
driver or so.  If you think everything can go into the main directory
of GRUB 2, having fun/ is not a problem for me.

--
Marco



