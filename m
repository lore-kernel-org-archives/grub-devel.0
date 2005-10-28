Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVKY7-0000mJ-Cy
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2005 23:04:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVKY6-0000lK-1j
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:04:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVKY4-0000jo-Bs
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:04:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVKY4-0000jb-4W
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:04:56 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EVKY3-0005zV-Ud
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:04:56 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id B5CB43C32E16F
	for <grub-devel@gnu.org>; Fri, 28 Oct 2005 05:05:52 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	28 Oct 05 03:05:52 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 28 Oct 2005 05:04:54 +0200
User-Agent: KMail/1.7.2
References: <87pspxtzyu.fsf@student.han.nl> <435A50BE.5030801@gmail.com>
In-Reply-To: <435A50BE.5030801@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200510280504.54438.okuji@enbug.org>
Subject: Re: Scripting support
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
X-List-Received-Date: Fri, 28 Oct 2005 03:04:58 -0000

On Saturday 22 October 2005 04:46 pm, Vladimir Serbinenko wrote:
> I propose the following argorithm. Bison parser transforms the text-form
> to internal form of a linked list of commands with some special commands
> like jump if last value was true, ... . Think about assembler. Then it's
> executed by simple engine that works like CPU: it takes one command from
> a linked list. Executes it and changes the pointer so it points to the
> next command. A command is a structure containing:
>     variable showing it's type (normal command, jump, loop, end of loop,
> ...)
>     union of data necessary for necessary commands
>     pointer to next command.

Ahghh. Please avoid making yet another language. Since the language constructs 
in shell is so few, I don't see much benefit from such a translation.

Okuji


