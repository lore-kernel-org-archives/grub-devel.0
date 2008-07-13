Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHqDr-0001b8-Uk
	for mharc-grub-devel@gnu.org; Sat, 12 Jul 2008 21:17:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHqDp-0001b2-Jo
	for grub-devel@gnu.org; Sat, 12 Jul 2008 21:17:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHqDo-0001aq-6p
	for grub-devel@gnu.org; Sat, 12 Jul 2008 21:17:52 -0400
Received: from [199.232.76.173] (port=33339 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHqDo-0001an-1T
	for grub-devel@gnu.org; Sat, 12 Jul 2008 21:17:52 -0400
Received: from ag-out-0708.google.com ([72.14.246.246]:4717)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KHqDn-0006Yv-PR
	for grub-devel@gnu.org; Sat, 12 Jul 2008 21:17:51 -0400
Received: by ag-out-0708.google.com with SMTP id 31so5470715agc.10
	for <grub-devel@gnu.org>; Sat, 12 Jul 2008 18:17:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Jozt+LgNYJWkoKW6q/Zh2qAdzeEnO9msT5/tAsqQgec=;
	b=ejkWFxQ0qEMjzs0UfjtM5Xy11WdWyh6PjZRpb0gyWpTmJnFNxqqaYVocQ/i6rGQqs5
	6u0llw2Y3mTw8grOoTdqdkNEApR2IP/f2UzOiLvhfngW29hIIzpIcnZtLLEFupPiyhdu
	drLMXDe+9BDnVZg2wCCWTG3bKjKja3nCwNqQU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=HPL8rygQo9Ba5KOOpJrFBEGjp57Om2xsw8XAHhHWU24RWOCTdp/Fn5OWpcaAjdIcT8
	vNxm6hrM8F0DbIeFaKRTeN8ONDg8hNHnCLiyq/OhzL4/Nen3XJxGIsZsr7Zi/f2SVDjJ
	RvGdwnVqwSnFEoCYqQVXRzZEA0+XiaCgfDGds=
Received: by 10.110.47.17 with SMTP id u17mr7588808tiu.46.1215911870270;
	Sat, 12 Jul 2008 18:17:50 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 12 Jul 2008 18:17:50 -0700 (PDT)
Message-ID: <ca0f59980807121817k3bfce02bn19ca63451f99a4f9@mail.gmail.com>
Date: Sun, 13 Jul 2008 09:17:50 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807111042j5667907fnee903974b3f89e33@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
	<D3847051B34641FA9E3E67FBBDEF6C01@fz>
	<ca0f59980807110025m3ad93c8at706dcde24131dd97@mail.gmail.com>
	<AE1B09919A134F0E9D76869E67654202@fz>
	<ca0f59980807110117ycd1b586s5ed66d60e7e46e9f@mail.gmail.com>
	<2A763A121BC1406BB029D5488C4E5A10@fz>
	<ca0f59980807110834n669da078w4716098c394376ea@mail.gmail.com>
	<E0B76BA4E5C34D31A5439C439C463045@fz>
	<ca0f59980807111042j5667907fnee903974b3f89e33@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ext4 extent support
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
X-List-Received-Date: Sun, 13 Jul 2008 01:17:54 -0000

On Sat, Jul 12, 2008 at 1:42 AM, Bean <bean123ch@gmail.com> wrote:
> On Sat, Jul 12, 2008 at 1:11 AM, Felix Zielcke <fzielcke@z-51.de> wrote:
>> From: "Bean" <bean123ch@gmail.com>
>> Sent: Friday, July 11, 2008 5:34 PM
>>>
>>> Hi,
>>>
>>> This patch should fix the problem.
>>>
>>> --
>>> Bean
>>>
>>
>>
>> Hello,
>>
>> yeah, it works fine now.
>> Thanks very much
>
> Hi,
>
> Thanks for your testing, if there is no objection, I'd commit it soon.

Committed.

-- 
Bean


