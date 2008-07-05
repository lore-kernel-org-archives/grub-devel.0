Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFBhr-0007U7-1k
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 13:37:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFBhm-0007Qo-Pl
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:37:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFBhk-0007Qc-Ee
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:37:49 -0400
Received: from [199.232.76.173] (port=44869 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFBhk-0007QY-9T
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:37:48 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:46804)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KFBhj-0003n1-Tq
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:37:48 -0400
Received: by ti-out-0910.google.com with SMTP id u5so204646tia.10
	for <grub-devel@gnu.org>; Sat, 05 Jul 2008 10:37:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Ecy1OEGh5OZ9QQfy/mbyzV2q38oKnS7XZYHZJFzAIh8=;
	b=D4W62/464L7fdWo2cw5OGrgd/SaUCdeg1s1vMPtQh8TG9BbbaTNAPOPtunJmhVPdlH
	YiAZsJbZXGHJ0CI4nNoE9VoqRrAuN0zsa1DWLqa4oAmPRwjYm6ZW3TB940VjJ3/AFQhf
	ePdY3UnqS6aW6FUDuJNig7QnwtOCaepwBKQj0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=IWA4NeB1ewHpnnppcX3sfcm8/TGwRQNDHmdULXaSciyIlq3PBBXHM4iaU+lTyNlXaA
	jCm/ll1cLt6RF+zxXPY4Vbj6KM1Xx1WmpUsZWrInqy24W2UYlA2c0/67XnyLXJpxd5nv
	1BDvZ7avrebSTK1BP3cMUd962/CQo/JtPmdf8=
Received: by 10.110.70.5 with SMTP id s5mr1105940tia.21.1215279465763;
	Sat, 05 Jul 2008 10:37:45 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 5 Jul 2008 10:37:45 -0700 (PDT)
Message-ID: <ca0f59980807051037r231ce7b7i9533f918d8d16620@mail.gmail.com>
Date: Sun, 6 Jul 2008 01:37:45 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807051032y3c76c2depefc882807eef358a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807041946u5c7c174eqd1314ae05e475e43@mail.gmail.com>
	<20080705121501.GB1647@thorin>
	<ca0f59980807051032y3c76c2depefc882807eef358a@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Idea: elimination of the normal mode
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
X-List-Received-Date: Sat, 05 Jul 2008 17:37:50 -0000

On Sun, Jul 6, 2008 at 1:32 AM, Bean <bean123ch@gmail.com> wrote:
>>> About the duplicated commands, we can create a module minicmd to
>>> include the most basic command
>>
>> Then we can't have a rescue shell before heap is initialised and minicmd
>> is loaded.  Should we be concerned about this?
>
> The rescue shell is still there. It's part of the line by line command scanner.

Hi,

Here is another way to look at rescue/normal mode.

rescue mode:
basic console interface + line scanner

normal mode:
advanced console interface (history, completion) + script parser
text menu interface + script parser

-- 
Bean


