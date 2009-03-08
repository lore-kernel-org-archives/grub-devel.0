Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LgII8-0006ux-PD
	for mharc-grub-devel@gnu.org; Sun, 08 Mar 2009 08:39:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LgII6-0006ul-Mt
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:39:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LgII2-0006uZ-LW
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:39:37 -0400
Received: from [199.232.76.173] (port=49057 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LgII2-0006uW-JB
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:39:34 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:46951)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LgII1-0006oq-MP
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:39:34 -0400
Received: by ti-out-0910.google.com with SMTP id j3so697685tid.10
	for <grub-devel@gnu.org>; Sun, 08 Mar 2009 05:39:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Lu/JRBk63pSPP7/xu8KEfoc2R9EoRhJn0eze2Er/So4=;
	b=bwJQwQd5bk8qeu7gVGGZVQVnVfyKtPMDFq/B5sRq5IyVJ8/tl1BaCB6PmBOXl0cuCb
	x10Vd9qV/PosJOc3m7EJuAV9AwG47ZR4hnC5HYRQnFlCCardbkr6s6zTlZU2JQFR/xgl
	y2Xf8IqNA+AZADF7GJbHWAxCKMGZKFhJmWtX8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=xrMNjcLnhJhAh/PzSwWL9bd/+vMSazd5Q4x1I3ryWxmn8WFg7OK5SEODIbuNU4XlWQ
	cyi35lcoUxvuMsub1aUKcxlmuKWbQFpJGeWwvQzJNqLCjKlL8bU+QxJkTErI43jQ3ueT
	uLGOTmncQ1L0I7ZOlHiK9fDM8wJi1QI+Ict+0=
MIME-Version: 1.0
Received: by 10.110.84.3 with SMTP id h3mr7255374tib.5.1236515966415; Sun, 08 
	Mar 2009 05:39:26 -0700 (PDT)
In-Reply-To: <20090308122857.GA28676@thorin>
References: <ca0f59980903050940g5d728f04h292f30ab3dbd19c3@mail.gmail.com>
	<ca0f59980903070925w29ea04d5se67a3dce8241ae6d@mail.gmail.com>
	<20090308122857.GA28676@thorin>
Date: Sun, 8 Mar 2009 20:39:26 +0800
Message-ID: <ca0f59980903080539t60f136b3o682b3399934767e9@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Unify rescue and normal commands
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
X-List-Received-Date: Sun, 08 Mar 2009 12:39:38 -0000

On Sun, Mar 8, 2009 at 8:28 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Mar 08, 2009 at 01:25:37AM +0800, Bean wrote:
>> Hi,
>>
>> This is an update version of the patch:
>>
>> 1, Add new base class grub_prio_list, which represent a named list
>> with priority parameter:
>>
>> struct
>> {
>> =A0 next;
>> =A0 name;
>> =A0 prio;
>> }
>>
>> The list would be sorted by name, then by priority, it would ensure
>> that first one found is of the highest priority.
>>
>> Now grub_command is a subclass of grub_prio_list, and use its function
>> to insert/remove items.
>>
>> grub_list -> grub_named_list -> grub_prio_list -> grub_command.
>>
>> 2, sync with svn r2021
>>
>> 3, Misc bug fixes.
>
> Could you send patches as inline attachments? =A0It's cumbersome to revie=
w them
> when they're inside a zip file.

Hi,

Oh, the patch is too big, I got rebound when using plain file.

--=20
Bean


