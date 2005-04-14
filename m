Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DLvVI-0006O3-TX
	for mharc-grub-devel@gnu.org; Wed, 13 Apr 2005 23:58:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DLvV8-0006LK-Vb
	for grub-devel@gnu.org; Wed, 13 Apr 2005 23:58:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DLvUx-0006Gu-2i
	for grub-devel@gnu.org; Wed, 13 Apr 2005 23:58:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DLvUv-0006E1-JP
	for grub-devel@gnu.org; Wed, 13 Apr 2005 23:58:33 -0400
Received: from [209.86.89.69] (helo=smtpauth09.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DLvJY-00009u-Tk
	for grub-devel@gnu.org; Wed, 13 Apr 2005 23:46:49 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth09.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DLvJ2-0005Do-MH
	for grub-devel@gnu.org; Wed, 13 Apr 2005 23:46:16 -0400
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <87d5t5pyb1.fsf@student.han.nl>
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
	<200504071617.11721.okuji@enbug.org>
	<87oecqfyac.fsf@student.han.nl>
	<200504071846.37030.okuji@enbug.org>
	<87d5t5pyb1.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <e76c902244df471d5bbd07bd1a8dd6f2@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 13 Apr 2005 22:46:15 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79c0704cd780abf8f4e171e7717c8453e2350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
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
X-List-Received-Date: Thu, 14 Apr 2005 03:58:51 -0000

On Apr 8, 2005, at 1:39 AM, Marco Gerards wrote:

> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>
>>> This should not be the case.  Not if both tab, ls, linux, etc work
>>> from pwd.  In that case you can cd somewhere and everything you use 
>>> is
>>> in the current dir.  And there are relative (../foo) and absolute
>>> (/foo) paths.
>>
>> The question is how to "ls" devices. For TAB, you could prefix '(' for
>> completion. For "ls", "ls (" looks very strange for me.
>
> We could make a switch for this (`ls --devices', or `ls -d') or a new
> command called `lsdev'.  If we do this everything will work like
> expected, I think.

I think I like this idea a lot. It would also be nice if the various 
file-based commands (like cat and cmp) also looked at the current 
working directory as well.

lsdev (or lsdisk?) also makes a lot of sense to me.

-Hollis



