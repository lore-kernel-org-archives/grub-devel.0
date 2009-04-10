Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ls4y2-0001GV-Eh
	for mharc-grub-devel@gnu.org; Thu, 09 Apr 2009 20:51:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ls4y0-0001F1-49
	for grub-devel@gnu.org; Thu, 09 Apr 2009 20:51:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ls4xv-0001AC-3O
	for grub-devel@gnu.org; Thu, 09 Apr 2009 20:51:35 -0400
Received: from [199.232.76.173] (port=57680 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ls4xu-00019z-UG
	for grub-devel@gnu.org; Thu, 09 Apr 2009 20:51:31 -0400
Received: from wf-out-1314.google.com ([209.85.200.174]:46301)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1Ls4xu-0005Aj-Cd
	for grub-devel@gnu.org; Thu, 09 Apr 2009 20:51:30 -0400
Received: by wf-out-1314.google.com with SMTP id 23so834042wfg.24
	for <grub-devel@gnu.org>; Thu, 09 Apr 2009 17:51:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=2PWnRuJ7zgD1stJg5dNvyFjDNkiUrJByJdAEnlVHD8w=;
	b=eTXJ4N46rdUoJQ5OSGDM0U+WGdSlY1+A1JnsPN5KSye/P0uVZsBH3ShmnHJTHxtnw6
	M+acxar3aV5R5+H2HQG59I6hHCl6dbghYUWzCpmwyZGinhUkXVq43v2yroB8NjZKHoa6
	cTIFyWua/XCMpUo6A7ZgIjrGN+NiU5RlXooFk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=oxRUt4Ph6ERFcjgIUNjSkmouuCBLB5NmbTXEAO3yWm9Hs1YwcMngwYJ8liXVGPw3bK
	5o8BBXxIuYb7JvZRKLr/8NLlQqIxJ1tWyj5HkPTlU8IcYDqgrzREXFnohDTyt3pHB5EC
	DCE4C/vbUiayGlr+3CmVbh2jshgaEuO7XYbeE=
MIME-Version: 1.0
Received: by 10.143.41.5 with SMTP id t5mr1075154wfj.134.1239324688580; Thu, 
	09 Apr 2009 17:51:28 -0700 (PDT)
In-Reply-To: <200904100839.45084.okuji@enbug.org>
References: <7abf96460904072108g4f682722xd441a8cffad4a8ad@mail.gmail.com>
	<cone.1239318369.346408.3361.1000@toolshiner.phx1.kidfixit.com>
	<49DE82BA.2080505@gmail.com> <200904100839.45084.okuji@enbug.org>
Date: Fri, 10 Apr 2009 10:51:28 +1000
Message-ID: <7abf96460904091751xe0df469s2f0445b6eec95969@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 - Please add support for 64-bit FreeBSD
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
X-List-Received-Date: Fri, 10 Apr 2009 00:51:36 -0000

Hello

Thanks everyone for your replies.

I know for a fact that FreeBSD 32-bit can work with GRUB2
(http://forums.freebsd.org/showthread.php?t=3194&page=2).

I have asked Djn (I'd created a topic asking how to install FreeBSD
onto Logical Partitions, and he had worked out how to do so... with
32-bit, but couldn't work out 64-bit, which is why I am here) to reply
to this mailing list, either through me, or personally.

In the meantime, hopefully that forum topic will answer some of your questions.

I will investigate the FreeBSD bootloader, and see what sections may
be ported to GRUB2.

Thanks for all antecedent & subsequent replies,

Chip D. Panarchy

On Fri, Apr 10, 2009 at 9:39 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Friday 10 April 2009 08:20:26 phcoder wrote:
>> Your info helps, I'll have a look at the issue. Depending on how much
>> work is needed it may be desirable to copy the code from bsd loader. as
>> it's under bsd-licence it's gpl-compatible. Could just the maintainers
>> confirm that it's ok to include some chunks of this code?
>
> Not quite preferrable, but still acceptable. If feasible, please steal only
> ideas.
>
> Regards,
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


