Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDGJ7-0004KA-NL
	for mharc-grub-devel@gnu.org; Mon, 30 Jun 2008 06:08:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDGJ5-0004JL-Jo
	for grub-devel@gnu.org; Mon, 30 Jun 2008 06:08:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDGJ4-0004Ii-VO
	for grub-devel@gnu.org; Mon, 30 Jun 2008 06:08:23 -0400
Received: from [199.232.76.173] (port=59608 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDGJ4-0004Ia-Nx
	for grub-devel@gnu.org; Mon, 30 Jun 2008 06:08:22 -0400
Received: from po-out-1718.google.com ([72.14.252.155]:41378)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KDGJ4-0003S9-BR
	for grub-devel@gnu.org; Mon, 30 Jun 2008 06:08:22 -0400
Received: by po-out-1718.google.com with SMTP id c31so3579704poi.1
	for <grub-devel@gnu.org>; Mon, 30 Jun 2008 03:08:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=+c0CflYHUyBQ69NjR2toIfG7HDoTYi+gkSSbSCjOelY=;
	b=V4Xizdb7+CLOIq0Q5dWdzLd9XuvwmOZBxJldvus19eO9JgrSTSJC4feWsa8JY3DnG0
	BehANEAy2l1NKDUuSZKbGqhUvO/65ENenjUtORXrzy5/5s63oWTKGPyDtbckjA3giP7j
	9QzW4KjXApZAQjF05mZMuXYILoZ1UnlXyu1OI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=YAdLsF4fnndxJpnyGJ6w8Ya6YTz+bqInx9pZLe/zAuYJgvMb6JtZTaOwFgGUEB1wNe
	82pkc7hlDUAzZ2SK62uo2JCsZ/QVcPx6OQUPmKcK3jXTuBpPSxL0CTcrB6XfwxecLjBY
	AvxDbD9yXMHgOIk9r17HL8c3ZZzxiYBlM18Co=
Received: by 10.110.109.19 with SMTP id h19mr4308853tic.58.1214820500645;
	Mon, 30 Jun 2008 03:08:20 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 30 Jun 2008 03:08:20 -0700 (PDT)
Message-ID: <ca0f59980806300308n7736b0b9ma97d6cc9d92771eb@mail.gmail.com>
Date: Mon, 30 Jun 2008 18:08:20 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806171045y3da6fcf7k3919e1b91e1b4e3b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806170844g2e67b35bt5f76b732ee170d2e@mail.gmail.com>
	<20080617173900.GA21729@thorin>
	<ca0f59980806171045y3da6fcf7k3919e1b91e1b4e3b@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Patch for the open hackware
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
X-List-Received-Date: Mon, 30 Jun 2008 10:08:24 -0000

On Wed, Jun 18, 2008 at 1:45 AM, Bean <bean123ch@gmail.com> wrote:
> On Wed, Jun 18, 2008 at 1:39 AM, Robert Millan <rmh@aybabtu.com> wrote:
>> On Tue, Jun 17, 2008 at 11:44:36PM +0800, Bean wrote:
>>> +  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_CANNOT_INTERPRET))
>>> +    {
>>> +      grub_addr_t addr;
>>> +      grub_uint32_t len;
>>> +
>>> +      addr = HEAP_MAX_ADDR - HEAP_MIN_SIZE;
>>> +      len = HEAP_MIN_SIZE;
>>> +
>>> +      if (grub_claimmap (addr, len) < 0)
>>> +        return grub_error (GRUB_ERR_OUT_OF_MEMORY,
>>> +                           "Failed to claim heap at 0x%llx, len 0x%llx\n",
>>> +                           addr, len);
>>> +
>>> +      grub_mm_init_region ((void *) addr, len);
>>> +    }
>>> +  else
>>> +    grub_available_iterate (heap_init);
>>>  }
>>
>> This skips all the checks in heap_init(), which were intended for situations
>> that could also apply to Open Hackware.  Would be better if you call
>> heap_init() with the desired parameters instead.
>
> Hi,
>
> You're right, this is the new patch.
>
> btw, I also include the previous elf header patch. It's working in
> linuxbios, olpc and ppc, I guess it should be all right.

Hi,

If no one objects, I'd like to commit this soon.

-- 
Bean


