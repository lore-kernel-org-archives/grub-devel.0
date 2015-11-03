Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ztg8E-0000Yx-BM
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2015 13:16:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52468)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adurbin@google.com>) id 1Ztff3-0003x7-BL
	for grub-devel@gnu.org; Tue, 03 Nov 2015 12:46:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adurbin@google.com>) id 1Ztff2-0006Re-6k
	for grub-devel@gnu.org; Tue, 03 Nov 2015 12:46:21 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:34297)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adurbin@google.com>) id 1Ztff2-0006R2-11
	for grub-devel@gnu.org; Tue, 03 Nov 2015 12:46:20 -0500
Received: by wmff134 with SMTP id f134so90708636wmf.1
	for <grub-devel@gnu.org>; Tue, 03 Nov 2015 09:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=oHjxhbwHMVYPB/bRKBzKiz6vAptxWhCgNDE5VdHhYSQ=;
	b=Ld0RUAw7H0Meu6nHIoey2EMnrxB3XlpKmRDQF1uDu2bTp5bhWpachWwCnbhASrBsDJ
	8igelfyNA43hxTpKgJGBMXVunMbnUZjHFBHLTfYUyM7kf9u8zSdzluQkPIF9XSWEwu0L
	kUTm95rqKhYful6PU9iZ7erfOg2ldgMlvoSi06sOngLS9USVe1SchoZpL4YJunqXlQok
	cQso8nlrqpuiAZ0lSerb8JeStL7OA2TQWN9tM0DLZCgQsxr94vR6+Hsj8cTgC9OTLwnd
	5M2K6pU42zet+XNl+GmeS6Xw2FbQ7FxS0Rel+WAgn3cNp4+eqLh6QQjxcLHfOxB6cg9C
	R6Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=oHjxhbwHMVYPB/bRKBzKiz6vAptxWhCgNDE5VdHhYSQ=;
	b=VmIn0IjnAF6whp6i4dvVym8W11lURNYXs6xDioPBgyq+IQHMEm+5k8gVCoYnP20JFY
	p5smzkJSCK3t/G46bY3jhWRtvoPHjBq0HRbuWjAKisoJ8g3msGvv6msXuXCNZgEaCYly
	YQ4dPKDIPxyB/TMUBQ7MjpD1TJh9BEPBgR5BMwDXW8JZt+LZNSs7es5/ObcMDa29gYih
	A42ivaiOXCBVOWJJlsO3q3cyWgCyQrA6yPfq4PscH0UJXhfkdO5GQzN+XCG3ezN19yS/
	lA/kSyDENXJAbIAipAawzP4vMWl33fxmnAS7HQS6oCdT92NpIXzIklkWCIAhs6jbkHRj
	GAUQ==
X-Gm-Message-State: ALoCoQkbX5WbPDIvaC7Q8TO4eGhf5HX7dA3k77dlcGgS2yXmumJ0wZknaxeNtl8STmunXs3D1wzg
MIME-Version: 1.0
X-Received: by 10.28.16.1 with SMTP id 1mr19973122wmq.57.1446572778933; Tue,
	03 Nov 2015 09:46:18 -0800 (PST)
Received: by 10.28.127.20 with HTTP; Tue, 3 Nov 2015 09:46:18 -0800 (PST)
In-Reply-To: <CAEaD8JOeDFNDo7-BpuN_TDJRybKhOyiymv4v_OUxGg4ykWo6vQ@mail.gmail.com>
References: <56362757.3070801@gmail.com>
	<CAEaD8JOeDFNDo7-BpuN_TDJRybKhOyiymv4v_OUxGg4ykWo6vQ@mail.gmail.com>
Date: Tue, 3 Nov 2015 11:46:18 -0600
Message-ID: <CAE2855t3OxR+N=U7pMhFr5R5UCfuK64vTBF=K69EOrU-k1zfMQ@mail.gmail.com>
Subject: Re: [coreboot] Dell Dimension 8300 reboots when grub2 cbfs module is
	loaded
From: Aaron Durbin <adurbin@google.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::236
X-Mailman-Approved-At: Tue, 03 Nov 2015 13:16:28 -0500
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	coreboot <coreboot@coreboot.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 Nov 2015 17:46:22 -0000

On Tue, Nov 3, 2015 at 10:28 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> The code itself looks good but I'd like more details. Reading 0xffffffff
> shouldn't cause reboot. Why does it?

It's probably implementation defined reading a multi-byte object from
4GiB-1. Does it wrap? Blow up the machine? Machine check? Transaction
never gets terminated?

>
> Le 1 nov. 2015 3:53 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9=
crit :
>>
>> I was debugging problem reported by user on Dell Dimension 8300 - it
>> rebooted when doing "ls -l". It turned out, the problem was triggered by
>> loading cbfs which probed for header. System has 2GB memory, and attempt=
 to
>> read from address 0xffffffff caused instant reboot. 0xffffffff was retur=
ned
>> by read from non-existing address 0xfffffffc.
>>
>> The proof of concept patch below avoids it, but I wonder what the proper
>> fix is.
>>
>> diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c
>> index a34eb88..a5a2fde 100644
>> --- a/grub-core/fs/cbfs.c
>> +++ b/grub-core/fs/cbfs.c
>> @@ -344,8 +344,9 @@ init_cbfsdisk (void)
>>
>>    ptr =3D *(grub_uint32_t *) 0xfffffffc;
>>    head =3D (struct cbfs_header *) (grub_addr_t) ptr;
>> +  grub_dprintf ("cbfs", "head=3D%p\n", head);
>>
>> -  if (!validate_head (head))
>> +  if (0xffffffff - ptr < sizeof (*head) || !validate_head (head))
>>      return;
>>
>>    cbfsdisk_size =3D ALIGN_UP (grub_be_to_cpu32 (head->romsize),
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --
> coreboot mailing list: coreboot@coreboot.org
> http://www.coreboot.org/mailman/listinfo/coreboot

