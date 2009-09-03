Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjIHm-0006bO-Hc
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 15:47:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjIHk-0006bI-Jy
	for grub-devel@gnu.org; Thu, 03 Sep 2009 15:47:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjIHf-0006ZM-Mi
	for grub-devel@gnu.org; Thu, 03 Sep 2009 15:47:55 -0400
Received: from [199.232.76.173] (port=33751 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjIHf-0006Z5-Fb
	for grub-devel@gnu.org; Thu, 03 Sep 2009 15:47:51 -0400
Received: from mx20.gnu.org ([199.232.41.8]:55342)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Seth.Goldberg@Sun.COM>)
	id 1MjIHf-0002O6-2I
	for grub-devel@gnu.org; Thu, 03 Sep 2009 15:47:51 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MjIHd-0000b2-J4
	for grub-devel@gnu.org; Thu, 03 Sep 2009 15:47:49 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n83JllWO011459
	for <grub-devel@gnu.org>; Thu, 3 Sep 2009 12:47:48 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KPE00L00UXTBR00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	03 Sep 2009 12:47:47 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KPE006SDUZNWR40@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 03 Sep 2009 12:47:47 -0700 (PDT)
Date: Thu, 03 Sep 2009 12:45:32 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <ca0f59980909031220v53e9dba7qdd597f66d934a5e3@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909031245160.557336@oretfbsg.Jrfg.Fha.PBZ>
References: <ca0f59980909031220v53e9dba7qdd597f66d934a5e3@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-Detected-Operating-System: by mx20.gnu.org: Solaris 10 (beta)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Bug fix for loadenv.c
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
X-List-Received-Date: Thu, 03 Sep 2009 19:47:57 -0000

Hi,

   Maybe that compiler has been configured with -fdelete-null-pointer-checks as 
the default?

  --S

Quoting Bean, who wrote the following on Fri, 4 Sep 2009:

> Hi,
>
> This is the bug fix for command/loadenv.c. Here is a small program to
> illustrate what happen:
>
> #include <stdio.h>
> #include <stdlib.h>
>
> struct data
> {
>  struct data *next;
>  int length;
> };
>
> struct data *
> new_data ()
> {
>  struct data *p;
>
>  p = malloc (sizeof (*p));
>  p->length = 1;
>  p->next = 0;
>
>  return p;
> }
>
> int
> main ()
> {
>  int index;
>  struct data *head, *p;
>
>  head = new_data ();
>  for (p = head, index = 0; p; p = p->next, index += p->length)
>    printf ("%d\n", index);
>
>  return 0;
> }
>
> Compile it with gcc-4.0 from OSX:
> i686-apple-dawin8-gcc-4.0.1 -Os test.c
>
> The assembly dump shows:
>
> L4:
> 	movl	%edi, 4(%esp)
> 	movl	-28(%ebp), %eax
> 	movl	%eax, (%esp)
> 	call	L_printf$stub
> 	movl	(%esi), %esi
> 	addl	4(%esi), %edi
> 	jmp	L4
>
> Why would it uses unconditional jumps ? I think it's some over
> optimization in gcc. We have index += p->length after p = p->next, if
> p is null, p->length would be invalid, so gcc figure that p would
> never be null and the end condition is always false. In fact, the bug
> is in the code itself, even if it tests p, in OS environment, access
> null pointer is not allowed, so index += p->length can't be executed
> anyway.
>
> The correct way is:
>
>  for (p = head, index = 0; p;)
>  {
>    printf ("%d\n", index);
>   p = p->next;
>  if (p)
>   index += p->length;
>  }
>
>
> -- 
> Bean
>
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
>


