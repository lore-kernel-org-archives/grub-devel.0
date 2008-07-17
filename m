Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJK5J-000494-UX
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 23:23:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJK5I-00048f-NY
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:23:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJK5I-00048I-6U
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:23:12 -0400
Received: from [199.232.76.173] (port=37272 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJK5I-00048C-16
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:23:12 -0400
Received: from ag-out-0708.google.com ([72.14.246.247]:51571)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJK5H-0004W9-Os
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:23:11 -0400
Received: by ag-out-0708.google.com with SMTP id 31so4650071agc.10
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 20:23:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=wMGQNIyVZF571ChlB0akShaV8y8CkvZn36WVQP/Q+nw=;
	b=sryhGl62NCppM1ESNSyIDGVhQBeby6YsD5DOIbOLAgQoHbW8sf2zJM5di5DWjUe/2/
	kD55ZyfcamnTbJvc58hv4T2QFfWTYmSveZmNArvYrr/Fgp/77tnMCoToi1ZXsSVEo2VA
	HJbNhIxsYf38o+aODVZbaDLU6i8pvN7yPRqh4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=EFCB/gUSn2J//FLrqkC/SIauX6MN2K/wi54JA70GU22kjDDaAyz86NJaHkrbtYBnOH
	88qBu7XISkLumNfcwKOKmczog7csxfHZk5+8UDqPBexUD0hk9dF6WUTJ1qrMctMRUf31
	Y/4uqE50bE4z9Gd1D7cquEsHaAT2XU8WlCWFs=
Received: by 10.110.16.13 with SMTP id 13mr693115tip.24.1216264990142;
	Wed, 16 Jul 2008 20:23:10 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 16 Jul 2008 20:23:10 -0700 (PDT)
Message-ID: <ca0f59980807162023j2ec3b8d3v19fda94502cf0c6a@mail.gmail.com>
Date: Thu, 17 Jul 2008 11:23:10 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87wsk24ww3.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<ca0f59980806300306i636b51ffk9906b37a510832f2@mail.gmail.com>
	<87d4lu6cc8.fsf@xs4all.nl>
	<ca0f59980807031142y78218dd6l2cfb14859dabfdb3@mail.gmail.com>
	<87wsk24ww3.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Loading windows in macbook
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
X-List-Received-Date: Thu, 17 Jul 2008 03:23:13 -0000

On Fri, Jul 4, 2008 at 2:59 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
>> On Fri, Jul 4, 2008 at 2:40 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
>>> Hi,
>>>
>>> Bean <bean123ch@gmail.com> writes:
>>>
>>>> Oh, actually a20 of macbook can be disabled with fast a20 port 92.
>>>> However, the current a20 code do the keyboard controller test before
>>>> trying port 92, which cause it to hang. To fix it, I only need to
>>>> adjust the order of tests.
>>>
>>> What is the order you propose?  I wouldn't mind such a fix since the
>>> Intel Mac is quite popular, although changing this might break GRUB on
>>> other systems...
>>
>> Hi,
>>
>> Currently, the order is
>>
>> bios
>> keyboard controller
>> fast a20 port
>>
>> The second test would hang macbook, so I suggest
>> bios
>> fast a20 port
>> keyboard controller
>>
>> I don't know if it will break other system. The fast a20 port code is
>> simple enough, it reads from port 92, modify and write it back, system
>> that don't support it shouldn't be affected, unless they use port 92
>> for other purpose.
>
> This seems to be a sane order.  I would favor your solution to this
> problem.  Please wait a while before you commit this, so Okuji can
> comment on this in case he disagrees.

Hi,

If no one objects, I'd commit this soon.

-- 
Bean


