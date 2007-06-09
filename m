Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HwwYb-0004oR-C5
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2007 04:44:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HwwYZ-0004lb-8H
	for grub-devel@gnu.org; Sat, 09 Jun 2007 04:44:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HwwYX-0004js-8s
	for grub-devel@gnu.org; Sat, 09 Jun 2007 04:44:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HwwYX-0004jW-2p
	for grub-devel@gnu.org; Sat, 09 Jun 2007 04:44:21 -0400
Received: from ug-out-1314.google.com ([66.249.92.174])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HwwYW-0005ef-C2
	for grub-devel@gnu.org; Sat, 09 Jun 2007 04:44:20 -0400
Received: by ug-out-1314.google.com with SMTP id 34so1242998ugf
	for <grub-devel@gnu.org>; Sat, 09 Jun 2007 01:44:19 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ZLLSmzIIIq3MxHRGxqFHzB/U8+caUrLFqnk66ZmsrXQ/SPqZB2AFlEwxx3gPWKEeX3SB+pvVeQ52dM1QfCmXgU95iPMsTtDC/mBub9SyIc7wHvdKQgjPzTPsCukKQJOSA155BuqkpRJhA/R4p1Scgpn18rslLyKKZOT5IXittqI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=CZuqldc7O1SwJIFjaQQq0DFIy70oahbwEMq7C4ZUl2TiYVeoJxk2vUGfpXL3RaCx61EcLcpwZuFisLwU2eFL1QICx0ScYsPp3+Ggoebu3ad3Sm5SrPtQt7wjDEpmKz3VPm1+rtFNLRi5LhfHMjK8VdW4eJGfE7SUFx/SCM+ZANQ=
Received: by 10.78.201.2 with SMTP id y2mr1529331huf.1181378659056;
	Sat, 09 Jun 2007 01:44:19 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Sat, 9 Jun 2007 01:44:19 -0700 (PDT)
Message-ID: <8c0c43de0706090144p3b188c2bo683eb84a9d48610e@mail.gmail.com>
Date: Sat, 9 Jun 2007 04:44:19 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8c0c43de0706090024pa8e9429m6db1a01b371d5660@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070608040212.GA2257@ws3.vdp.com>
	<20070609053747.GA9868@ws3.vdp.com>
	<8c0c43de0706090001p58ec6fb4nf5d6ed14da6dd4a1@mail.gmail.com>
	<8c0c43de0706090024pa8e9429m6db1a01b371d5660@mail.gmail.com>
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
X-List-Received-Date: Sat, 09 Jun 2007 08:44:23 -0000

On 09/06/07, Alex Roman <alex.roman@gmail.com> wrote:
> Hmm, after some further thought, I think it would make more sense to
> put it in grub_env_set function because that allows the feature to be
> use throughout the grub2 source code... It could be useful in some
> places...

I'm trying to code this feature but I'm noticing something peculiar...

In command.c, function set_command I do the following just before "var
= args[0];":

grub_printf( "args[0]: %s\n", args[0] );

If args[0] contains a '$', the string is displayed up until the $, not
inclusive. Any other character is fine.

Does '$' get considered as a line-ending or command-ending character?
If so, we can't implement this feature because we don't get access to
anything after the '$'...


Thanks!

-- 
Alex Roman <alex.roman@gmail.com>


