Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJmjq-0002yy-NH
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2005 02:13:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJmji-0002u9-VE
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:12:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJmjg-0002sS-5B
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:12:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJmjf-0002ni-EW
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:12:55 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DJn9y-0001Le-OE
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:40:06 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id A3DDFA0FB
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 08:39:16 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 31883-10 for <grub-devel@gnu.org>;
	Fri,  8 Apr 2005 08:39:14 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id C90ABA0F0
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 08:39:14 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 93E06C04A
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 08:39:14 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
	<200504071617.11721.okuji@enbug.org> <87oecqfyac.fsf@student.han.nl>
	<200504071846.37030.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 08 Apr 2005 08:39:14 +0200
In-Reply-To: <200504071846.37030.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Thu, 7 Apr 2005 18:46:36 +0200")
Message-ID: <87d5t5pyb1.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: partition layouts - "root"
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
X-List-Received-Date: Fri, 08 Apr 2005 06:13:02 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

>> This should not be the case.  Not if both tab, ls, linux, etc work
>> from pwd.  In that case you can cd somewhere and everything you use is
>> in the current dir.  And there are relative (../foo) and absolute
>> (/foo) paths.
>
> The question is how to "ls" devices. For TAB, you could prefix '(' for 
> completion. For "ls", "ls (" looks very strange for me.

We could make a switch for this (`ls --devices', or `ls -d') or a new
command called `lsdev'.  If we do this everything will work like
expected, I think.

--
Marco



