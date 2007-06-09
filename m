Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hx2Xw-0007tV-F4
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2007 11:08:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hx2Xu-0007rZ-R9
	for grub-devel@gnu.org; Sat, 09 Jun 2007 11:08:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hx2Xt-0007nm-24
	for grub-devel@gnu.org; Sat, 09 Jun 2007 11:08:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hx2Xs-0007nR-VF
	for grub-devel@gnu.org; Sat, 09 Jun 2007 11:08:04 -0400
Received: from ug-out-1314.google.com ([66.249.92.173])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1Hx2Xs-0007qY-Rx
	for grub-devel@gnu.org; Sat, 09 Jun 2007 11:08:05 -0400
Received: by ug-out-1314.google.com with SMTP id 34so1293498ugf
	for <grub-devel@gnu.org>; Sat, 09 Jun 2007 08:08:03 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=L4YinlDqsUrt16cgolWR/ehdw0M7+c5SQ2Q8k5DkeEw34rzrTVWozh/ZZeR6RpNMyJGmBpbkQgeySqEA4gzFNWrxv5yDC1BT/9rw5oy2OyGUglXY0BJ8/F9ru5E4LEXhStW3CuduTwoACJPzqn+DsoYCF9ZLM7ogeHBJiVaq8Ww=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=OfSY1kySP7QPK9hty7K+qpsquO1lz6iX/+9pqmhXdkrO8Gch8P2ZzOpPcA+LTu5NFR7PQxPVP5yxT+5+pA6VHdwT1BAqqgAZtquEpYvKhajwt2Yc6mOnzPnKb9RITTrbbXnoo2IuJZjwUPGctXOjNPvwx+6thYInJmTBzPMnFu4=
Received: by 10.78.183.15 with SMTP id g15mr1585974huf.1181401683307;
	Sat, 09 Jun 2007 08:08:03 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Sat, 9 Jun 2007 08:08:03 -0700 (PDT)
Message-ID: <8c0c43de0706090808j7355217al817984e7503a4b5a@mail.gmail.com>
Date: Sat, 9 Jun 2007 11:08:03 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8c0c43de0706090144p3b188c2bo683eb84a9d48610e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070608040212.GA2257@ws3.vdp.com>
	<20070609053747.GA9868@ws3.vdp.com>
	<8c0c43de0706090001p58ec6fb4nf5d6ed14da6dd4a1@mail.gmail.com>
	<8c0c43de0706090024pa8e9429m6db1a01b371d5660@mail.gmail.com>
	<8c0c43de0706090144p3b188c2bo683eb84a9d48610e@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Variable assignment not working as expected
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
X-List-Received-Date: Sat, 09 Jun 2007 15:08:07 -0000

On 09/06/07, Alex Roman <alex.roman@gmail.com> wrote:
> I'm trying to code this feature but I'm noticing something peculiar...
>
> In command.c, function set_command I do the following just before "var
> = args[0];":
>
> grub_printf( "args[0]: %s\n", args[0] );
>
> If args[0] contains a '$', the string is displayed up until the $, not
> inclusive. Any other character is fine.
>
> Does '$' get considered as a line-ending or command-ending character?
> If so, we can't implement this feature because we don't get access to
> anything after the '$'...

Furthermore, if I enter, say:
set A=$

In grub-emu, I get a segmentation fault!

-- 
Alex Roman <alex.roman@gmail.com>


