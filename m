Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZTEK-0007SW-Vf
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 13:27:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZTEJ-0007RN-Lu
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:27:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZTEF-0007PL-3m
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:27:47 -0400
Received: from [199.232.76.173] (port=46845 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZTEE-0007PI-UF
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:27:42 -0400
Received: from rv-out-0708.google.com ([209.85.198.246]:12270)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MZTEE-0008SD-Fx
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:27:42 -0400
Received: by rv-out-0708.google.com with SMTP id f25so619394rvb.6
	for <grub-devel@gnu.org>; Fri, 07 Aug 2009 10:27:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=xQAFgjWlqq1ok+aW98SeCEW+kRq+B03H/6YE/ZMpIIw=;
	b=xdEO0LiflmIXDI/H/cCCvkhz3shj+JLZpl9e7ZRR+yW0XSywzInFN4yiWYCB/Zn9S2
	jDK1iUasi34Xrw3V8K27FO2g8c64JkxplMbXytbFAcUMnjPEHCknokCnIox24iKU0qmR
	kWcseetNVQY3fk9NGWirmhGxi2L7ARoD3Pf2E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=VY1MQnXMmdd9YUMmwB5E3np5C7Ip/8dw2wTS0dI1YeAEewD0OQ2GEEsQlMo28E0EQr
	3xDGUUb9My0Th5UAXpujFAh4AEkrbP+OcEpOx4iSF3MBaT2MUjccLQjTpP3wmo2Y3g4y
	oaiz+4taadTBE7hHGrYFs3cc8913QU0xYnz38=
MIME-Version: 1.0
Received: by 10.141.50.4 with SMTP id c4mr554752rvk.291.1249666061439; Fri, 07 
	Aug 2009 10:27:41 -0700 (PDT)
In-Reply-To: <4A7C5431.5080201@t-online.de>
References: <20090807134614.GA8719@thorin>
	<d7ead6de0908070701lf0c082w92245d27f49fc256@mail.gmail.com>
	<d7ead6de0908070706k5b594aech51d263164a6e7bc8@mail.gmail.com>
	<4A7C5431.5080201@t-online.de>
Date: Sat, 8 Aug 2009 01:27:41 +0800
Message-ID: <ca0f59980908071027s7764455udea7d603c5c32583@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Solving the grub-pe2elf problem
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
X-List-Received-Date: Fri, 07 Aug 2009 17:27:48 -0000

Hi,

You could also check out my new object format at
http://github.com/bean123/grub, lib branch. It supports conversion of
pe/elf/mach-o object file to a grub specific format, so that you can
use native build tool in Linux/OSX/Windows, no need for linker and
converter. It also reduce compile time by half and generate module
file much smaller that the current format.

On Sat, Aug 8, 2009 at 12:20 AM, Christian
Franke<Christian.Franke@t-online.de> wrote:
> Vladimir 'phcoder' Serbinenko wrote:
>>
>> If you see pe2elf as being too much of a burden we may switch to
>> objconv: http://www.agner.org/optimize/. It's already used in
>> conjunction with Apple Mach-O toolchain. It's not a GNU project but is
>> licensed under GPL.
>>
>
> Thanks for the hint, I will try objconv it soon.
>
> --
> Regards,
> Christian Franke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Bean


