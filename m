Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0wZN-0005h4-7f
	for mharc-grub-devel@gnu.org; Tue, 27 May 2008 06:38:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0wZH-0005eX-Ea
	for grub-devel@gnu.org; Tue, 27 May 2008 06:38:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0wZC-0005bV-6f
	for grub-devel@gnu.org; Tue, 27 May 2008 06:38:09 -0400
Received: from [199.232.76.173] (port=56579 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0wZB-0005b5-Ds
	for grub-devel@gnu.org; Tue, 27 May 2008 06:38:05 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:19480)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K0wZA-0002WZ-R8
	for grub-devel@gnu.org; Tue, 27 May 2008 06:38:05 -0400
Received: by ti-out-0910.google.com with SMTP id u5so2865060tia.10
	for <grub-devel@gnu.org>; Tue, 27 May 2008 03:38:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=wLDsyNIACLWiAqM7qWQsz0VwhyjRM0xFJFKTvPdzN0Y=;
	b=l0awPPyA65zuTe7J2hg1ahLf76ew0U6oNBpBW725vVP74lYNoJAH6HljQogNO+j2FBYO/YMtSBNMU4Nd3ail2fr+hd40LKB+YTFIwyouNcWsyUsR8EbtHcEHCUwx+nwtXqZ4XV/hIXwCaUV1duUELa04E4ka8GhvAVKNA+6rz9o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=pLWa1Y/5Tlzyq5vg/Iy6jgT/ilggoE0XlRwxyWcIXUxjMKQJhsHbXz+qg/CPsrHDWhGAWm+k66bIAKxGInAkIz2PPMRFK9oA0I7scWZxjmIIiaMvm90sHZu8ij0c3qFe39BTp9p1oRxlZEXAJLR8uDeTEKAxCkK3a6UylM+USek=
Received: by 10.110.57.6 with SMTP id f6mr172648tia.38.1211884682153;
	Tue, 27 May 2008 03:38:02 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 27 May 2008 03:38:02 -0700 (PDT)
Message-ID: <ca0f59980805270338qfd3492cnc100759195b51a42@mail.gmail.com>
Date: Tue, 27 May 2008 18:38:02 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <483BDDD2.1010608@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
	<48398A66.5010902@isaac.cedarswampstudios.org>
	<ca0f59980805250944h31c183a6lfe0cbb09007b6aa9@mail.gmail.com>
	<483ABA62.6080308@isaac.cedarswampstudios.org>
	<ca0f59980805260723r12e3b828y7a45b89c48786fe7@mail.gmail.com>
	<483B0B53.1090001@isaac.cedarswampstudios.org>
	<ca0f59980805261243k5a4baf59m61d6b8539bcc4c64@mail.gmail.com>
	<483BDDD2.1010608@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: x86_64 EFI support for grub2 ?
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
X-List-Received-Date: Tue, 27 May 2008 10:38:13 -0000

On Tue, May 27, 2008 at 6:09 PM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>
>> BTW, you can check out the firmware info in "About rEFIt" icon in the
>> refit boot menu. Here is my info:
>>
>> EFI Revision 1.10
>> Platform: x86_64 (64 bit)
>> Firmware: Apple 1.10
>>
>> I guess your firmware is 32-bit, even though the cpu is 64-bit.
>
> Dunno.  All my rEFIt says about itself of substance in that "About rEFIt" is
> that it's version 0.9.  Is yours one of those newer ("Santa Rosa") MacBooks
> that require at least refit 0.10? (I think it's because those firmwares
> require 64-bit EFI image)

I use the latest version 0.11.

>
> [rEFIt] "Version 0.10 (June 14, 2007):
>    * Supports the new "Santa Rosa" generation of MacBook Pro models.
>    * All binaries built as "fat" 32-bit and 64-bit. (May not work on
> non-Apple EFI firmwares.)" http://refit.sourceforge.net/history.html

That must be it. I can't use refit < 0.10.

>
> But we (GRUB) aren't refit -- we just need to know that we can't use that
> kind of multi-arch image to support all x86 and x86-64 EFI platforms.

Yes, we can't create multi-arch image. We need to maintain them
seperately, i386-efi and x86_64-efi.

-- 
Bean


