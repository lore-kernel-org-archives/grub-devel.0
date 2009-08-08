Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZnJ6-0002t4-LY
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 10:54:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZnJ4-0002rQ-E3
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:54:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZnIz-0002nQ-O8
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:54:01 -0400
Received: from [199.232.76.173] (port=51472 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZnIz-0002nM-KR
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:53:57 -0400
Received: from rv-out-0708.google.com ([209.85.198.249]:58284)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MZnIz-0006ij-6b
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:53:57 -0400
Received: by rv-out-0708.google.com with SMTP id f25so835741rvb.6
	for <grub-devel@gnu.org>; Sat, 08 Aug 2009 07:53:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=QtnaQRN+pSXTC3/Z/KaBnbNrwC+vjlrWc5L0GOdbDC4=;
	b=Ob/dlWeAntLnLgox+61uhCCBPeQ7E4ZF+S+K1DVgs1kOKv7nEg5hTPNZNvUHmWXB5t
	ZlFepLdUJbtuqawgvePs3ae9vLIMWsSKWUZseuXzlvmVEnx7yBC770QBrGMifsQOijfK
	pFKTjQiDxoe84W/bLn2yOSLMwjsV5xnjdycvE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Wyl8ZPta36x5jC1waCYlxRYy6TgCtWmLrhXk+qTXJ8LZIHF/t96HXmKpetEW1jtrSP
	cj7HYEOq8BiDkUBZWCb+DHngWasRGJdKAlWVB2LS0YHQWgau5axELa6DT96ep7SOtUi3
	ITX21rgWVRPYNhdr5BO+gUYISs5jlANnUW7v8=
MIME-Version: 1.0
Received: by 10.140.134.15 with SMTP id h15mr4352rvd.270.1249743236299; Sat, 
	08 Aug 2009 07:53:56 -0700 (PDT)
In-Reply-To: <d7ead6de0908080747v535b300bq32422b975d9bc8c0@mail.gmail.com>
References: <A0F6CD8D-6607-43E6-8299-4F7B8045F47A@zetam.org>
	<ca0f59980908080744v688846e4sa81881ec7cded995@mail.gmail.com>
	<d7ead6de0908080747v535b300bq32422b975d9bc8c0@mail.gmail.com>
Date: Sat, 8 Aug 2009 22:53:56 +0800
Message-ID: <ca0f59980908080753oa74245cy8d18cb58b5fc1cd0@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Report: compil error on OSX for target=i386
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
X-List-Received-Date: Sat, 08 Aug 2009 14:54:02 -0000

On Sat, Aug 8, 2009 at 10:47 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Sat, Aug 8, 2009 at 4:44 PM, Bean<bean123ch@gmail.com> wrote:
>> Hi,
>>
>> I also encounter this problem with apple gcc 4.0, the fix is to replace:
>>
>> asm volatile ("jmp *%2" : : "b" (0), "S" (real_mode_mem), "g"
>> (params->code32_start));
>>
>> With:
>> =A0asm volatile ("movl %0, %%ecx" : : "m" (params->code32_start));
>> =A0asm volatile ("movl %0, %%esi" : : "m" (real_mode_mem));
>>
>> =A0asm volatile ("xorl %%ebx, %%ebx" : : );
>> =A0asm volatile ("jmp *%%ecx" : : );
> This code has absolutely no guaranty to work since C can change
> registers between asm parts. In long term I was planning to replace
> this code with use of relocator framework

Hi,

I've examined the generated code with otool and it doesn't insert
extra instruction. Anyway, it would be nice if you can make it more
fail proof.

--=20
Bean


