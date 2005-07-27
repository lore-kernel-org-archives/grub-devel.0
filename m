Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DxdIe-00055F-0j
	for mharc-grub-devel@gnu.org; Wed, 27 Jul 2005 00:13:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DxdH0-0004mT-3T
	for grub-devel@gnu.org; Wed, 27 Jul 2005 00:12:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DxdGm-0004fi-P4
	for grub-devel@gnu.org; Wed, 27 Jul 2005 00:11:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DxdGm-0004be-2o
	for grub-devel@gnu.org; Wed, 27 Jul 2005 00:11:48 -0400
Received: from [64.78.119.247] (helo=smtp4.suscom.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DxdEc-0007NS-UT
	for grub-devel@gnu.org; Wed, 27 Jul 2005 00:09:35 -0400
Received: from localhost (unknown [127.0.0.1])
	by smtp4.suscom.net (Postfix) with ESMTP id 77C5315013A
	for <grub-devel@gnu.org>; Tue, 26 Jul 2005 23:58:16 -0400 (EDT)
Received: from smtp4.suscom.net ([127.0.0.1])
	by localhost (smtp4.suscom.net [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id 15342-01-7 for <grub-devel@gnu.org>;
	Tue, 26 Jul 2005 23:58:12 -0400 (EDT)
Received: from [10.0.1.4] (ip13.194.susc.suscom.net [216.45.194.13])
	by smtp4.suscom.net (Postfix) with SMTP id 6BE26150135
	for <grub-devel@gnu.org>; Tue, 26 Jul 2005 23:58:12 -0400 (EDT)
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <42D580AA.90705@yahoo.fr>
References: <42D4129A.6010802@yahoo.fr> <87fyuiadbf.fsf@student.han.nl>
	<42D580AA.90705@yahoo.fr>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <f8f79f6ccd6c57e48bd0686311358450@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 26 Jul 2005 23:58:11 -0400
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-Virus-Scanned: amavisd-new at suscom.net
Subject: Re: missing prefix not fatal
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
X-List-Received-Date: Wed, 27 Jul 2005 04:13:42 -0000

On Jul 13, 2005, at 4:59 PM, Vincent Pelletier wrote:
>>> Index: kern/dl.c
>>> ===================================================================
>>> RCS file: /cvsroot/grub/grub2/kern/dl.c,v
>>> retrieving revision 1.10
>>> diff -u -p -r1.10 dl.c
>>> --- kern/dl.c	14 Feb 2005 18:41:33 -0000	1.10
>>> +++ kern/dl.c	12 Jul 2005 18:51:52 -0000
>>> @@ -618,7 +618,10 @@ grub_dl_load (const char *name)
>>>     return mod;
>>>
>>>   if (! grub_dl_dir)
>>> -    grub_fatal ("module dir is not initialized yet");
>>> +    {
>>> +      grub_error(0,"module dir is not initialized yet");
>>> +      return 0;
>>> +    }
>>
>>
>> Can you explain this?
>
> Hollis told me it should have been only an error.
> I was getting this fatal in the early stages of porting (after I got 
> the
> ieee calls working and before I got the mm.c problems).
> So I left it in the final patch.
> Hollis, could you confirm / infirm that ?

What do you mean "confirm"? This is simply not a fatal error. If you 
don't have a prefix, you cannot load modules, and that's all.

I need this same change as I've been trying to boot on qemu. It should 
be committed.

-Hollis



