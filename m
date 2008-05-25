Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0J6d-0008PW-5f
	for mharc-grub-devel@gnu.org; Sun, 25 May 2008 12:29:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0J6b-0008OW-Uq
	for grub-devel@gnu.org; Sun, 25 May 2008 12:29:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0J6Y-0008O6-G9
	for grub-devel@gnu.org; Sun, 25 May 2008 12:29:57 -0400
Received: from [199.232.76.173] (port=50553 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0J6Y-0008O3-AK
	for grub-devel@gnu.org; Sun, 25 May 2008 12:29:54 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:5082)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K0J6X-0005Cp-SK
	for grub-devel@gnu.org; Sun, 25 May 2008 12:29:54 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1962928tia.10
	for <grub-devel@gnu.org>; Sun, 25 May 2008 09:29:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=wMkyYKMiyMUXu2ZXaDmJR243IPUNtcekvaKZaZs55kc=;
	b=Aae9yn3pfl9o/ZqHofpOz2NDyWNUuqxRt3q1JaeBJXT5JXikPeQ4xcQPxocKQkAxdjS50EeO1nlQ+2jvMt3mbN9cujeI8HfcFFUv/B/qTQzBeEJQbINwWO/cqcX5hyLumK+/NGdspyhDdayMEzHZTsD9mE8E+B8KGQVMJ9uat+c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=bBA9iyaG7xYCujnbZ83JRajtaFkz6tFHIJZ/5rwJTcUrECSsR5+RPj3NLGZ292UVIYikplxnrT1uF4pM/2w7AQXPJaDrj/OGOR42b79IMIIrWI8/xlwtyCSGHB93y6FSYeUqBptuyUYFiDXo6Cm4OsDToacSOnjVT9h4sbH7Sbo=
Received: by 10.110.105.10 with SMTP id d10mr478837tic.52.1211732992142;
	Sun, 25 May 2008 09:29:52 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 25 May 2008 09:29:52 -0700 (PDT)
Message-ID: <ca0f59980805250929y44fb4930kd3e7d99285ad3eb9@mail.gmail.com>
Date: Mon, 26 May 2008 00:29:52 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48398A66.5010902@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
	<48398A66.5010902@isaac.cedarswampstudios.org>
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
X-List-Received-Date: Sun, 25 May 2008 16:29:58 -0000

On Sun, May 25, 2008 at 11:48 PM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>
>> Hi,
>>
>> I just wonder if anybody is working on x86_64 EFI support ? If none,
>> I'd like to add it soon, as it's essential for grub2 to work with
>> Apple's 64-bit Intel Mac.
>
> not me, but I'll help you test it, as I have one of those machines
> (currently I'm using a nearly-a-year-old CVS version of grub2 in Apple's
> emulated BIOS mode, rather than using the EFI support which didn't work for
> me at the time).
> Is it essential -- or does building an x86 EFI binary work just as well?
> (oh, since I'm running a 32-bit Linux on my 64-bit machine right now, I'm
> not sure if I'll actually be a useful tester?)

I have tried the old ia32 image created by grub-mkimage, it doesn't
work, neither does the old refit (<0.10). New refit create fat image
containing both ia32 and x86_64, it works, but don't know how
compatible it is in non Apple firmware. I also write a pure x86_64
sample, it works as well.

>
>> BTW, I notice that grub-mkimage for efi convert elf to efi internally,
>> how about use the gnu-efi tool chain, this could make it more portable
>> between ia32 and x86_64.
>
> Is its license sufficiently compatible?  Is it maintained sufficiently (or
> else, can we take on some of the maintainership burden?)

I'm no expert on license, but it's a shared library, we only need to
use its interface, I guess this should be ok.

-- 
Bean


