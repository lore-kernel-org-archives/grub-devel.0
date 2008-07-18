Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJjMV-0005fq-Ng
	for mharc-grub-devel@gnu.org; Fri, 18 Jul 2008 02:22:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJjMT-0005fg-NK
	for grub-devel@gnu.org; Fri, 18 Jul 2008 02:22:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJjMT-0005fN-3b
	for grub-devel@gnu.org; Fri, 18 Jul 2008 02:22:37 -0400
Received: from [199.232.76.173] (port=33385 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJjMS-0005fK-UH
	for grub-devel@gnu.org; Fri, 18 Jul 2008 02:22:36 -0400
Received: from mx20.gnu.org ([199.232.41.8]:33917)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1KJjMS-0008DA-A4
	for grub-devel@gnu.org; Fri, 18 Jul 2008 02:22:36 -0400
Received: from ti-out-0910.google.com ([209.85.142.191])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJjMR-0006nr-3Q
	for grub-devel@gnu.org; Fri, 18 Jul 2008 02:22:35 -0400
Received: by ti-out-0910.google.com with SMTP id u5so176536tia.10
	for <grub-devel@gnu.org>; Thu, 17 Jul 2008 23:22:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=hTDlE6j1+egrrL5HfBRyoWNqwJwav3QgWT5CGM50UMM=;
	b=fBZwdGh1LFfsv6U1jWHnlKvVJuhd3v8PvVwsAZbgqK2rN3JyhNuB84cLemSuzrWy6f
	4VgYU2MmySPTgJ4JhTE4OFvLwnGCWWg6yERTsS4QbWPFXMGoMppi4AEiuxlzyxi+vghd
	IgsR9m7ztJcvEf4x2Kqv5YoB9VoDkUYXis0nU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=fLaA19UHyeXJvSHaU00e2PGHwJyGs7Admnbx06Mgo8e9EVfTGSMYAvm8dLyzruiyHi
	xHYvwI0xe1vNvMzpsE4NE1U1XgaxpJOwU9ey5NefYMDuyZkd03Aq0EbKPCxvqixBetNi
	8myvoHSlnpCvPuJJ2kSKXSfobCLhhfngjsjb4=
Received: by 10.110.109.12 with SMTP id h12mr2246737tic.51.1216362151697;
	Thu, 17 Jul 2008 23:22:31 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 17 Jul 2008 23:22:31 -0700 (PDT)
Message-ID: <ca0f59980807172322t4eeac29fne9c65aaecfbe6aae@mail.gmail.com>
Date: Fri, 18 Jul 2008 14:22:31 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807172318w11441436md1d23c394a29de0c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080718013855.f0poewmohkwckcog-cebfxv@webmail.spamcop.net>
	<ca0f59980807172318w11441436md1d23c394a29de0c@mail.gmail.com>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Warnings in kern/dl.c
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
X-List-Received-Date: Fri, 18 Jul 2008 06:22:37 -0000

On Fri, Jul 18, 2008 at 2:18 PM, Bean <bean123ch@gmail.com> wrote:
> On Fri, Jul 18, 2008 at 1:38 PM, Pavel Roskin <proski@gnu.org> wrote:
>> Hello, Bean!
>>
>> I think this change from the x86_64 EFI patch should be reverted:
>>
>>        * kern/dl.c (GRUB_CPU_SIZEOF_VOID_P): Changed to
>>         GRUB_TARGET_SIZEOF_VOID_P.
>>
>> It causes warnings when compiling grub-emu on x64_64 for i386:
>>
>> kern/dl.c: In function 'grub_dl_resolve_symbols':
>> kern/dl.c:357: warning: cast from pointer to integer of different size
>> kern/dl.c:368: warning: cast from pointer to integer of different size
>> kern/dl.c:370: warning: cast to pointer from integer of different size
>> kern/dl.c:376: warning: cast from pointer to integer of different size
>> kern/dl.c:378: warning: cast to pointer from integer of different size
>> kern/dl.c:382: warning: cast to pointer from integer of different size
>> kern/dl.c:384: warning: cast to pointer from integer of different size
>> kern/dl.c:389: warning: cast from pointer to integer of different size
>>
>> I'm really close to eliminating all warnings, and such additions are not
>> making me happy.
>>
>> The warnings could be suppressed somehow, but I don't think it's the right
>> thing to do.  64-bit grub-emu cannot load 32-bit modules (and vice versa).
>>  64-bit grub-emu could load 64-bit modules in principle, although we don't
>> compile them.   We could compile special grub-emu modules, but I would not
>> spend any serious effort on it.
>>
>> Anyway, I would prefer that we compile support for loading 64-bit modules
>> and possibly catch some useful warnings relevant to 64-bit platforms (even
>> if our target is 32-bit).  It's better than to "implement"
>> cross-architecture loading of modules that would not work anyway by filling
>> the code with casts.  It's better than to tolerate several warnings.  Either
>> increases the risk that a real warning would be missed.
>
> Hi,
>
> This is used for cross complication. For example, when we compile
> x86_64-efi in i386, the host system is i386, but target system is
> 64-bit. I have been compiling the efi image using this method, there
> is no problem.
>
> As for grub-emu, does it matter if we can't load external modules ?
> The import module are all static linked. Besides, some of the modules
> depend on real mode component, so we can't load them anyway.

Hi,

BTW, there is another way to solve this. For grub-emu, we define
GRUB_TARGET_SIZEOF_VOID_P the same as GRUB_CPU_SIZEOF_VOID_P, doesn't
that fix the problem ?

-- 
Bean


