Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZSAw-0003mv-NF
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 11:15:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZSAu-0003mb-HI
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:15:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZSAu-0003mI-1N
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:15:40 -0400
Received: from [199.232.76.173] (port=34995 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZSAt-0003mF-Q6
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:15:39 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:64149)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KZSAs-0003na-VN
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:15:39 -0400
Received: by ti-out-0910.google.com with SMTP id u5so740519tia.10
	for <grub-devel@gnu.org>; Sat, 30 Aug 2008 08:15:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=NsaxBeyIVbNbUHJ4jup9YmixX9Lx5F/XYfcjoJl86E8=;
	b=nSN40ATcHp7Zy9fGv1GZ73isCNCFMNkfn8B65UDzUtL6PkAkx6zcruB3IfhJKPtp8u
	G2Poo+pNtcA5zLRQVod6ZTqyhV9WjTO2+OL+1Fp9BMRqm4CxbOAtSCAJqELQPYF50CoN
	eaKP37G/K8sKskfloSNgSGvtqLIBkT6EWoZ+A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=o6Lm8Ec0VvLx+jnrIknDpTLQu93iGjXZfOeDfYi18duiOxws0uG+zI7yfCIRKcJ58e
	ILvzhs29fjl3SSs1llO4Ecd65iwRmMRTJawVG8pXkRK/XSCuqHc0JXmG2KRmtWg8WnOL
	YzFesWejWYBKeSTpL45QRCWir6I6n+X4kHck0=
Received: by 10.110.8.5 with SMTP id 5mr4860640tih.3.1220109335665;
	Sat, 30 Aug 2008 08:15:35 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Sat, 30 Aug 2008 08:15:35 -0700 (PDT)
Message-ID: <ca0f59980808300815r4756e449n2a1e6fec6d974a84@mail.gmail.com>
Date: Sat, 30 Aug 2008 23:15:35 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080830124058.GI16775@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808290415t38abcb1n5f068e68853161f4@mail.gmail.com>
	<20080830124058.GI16775@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Idea: Move kernel to upper memory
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
X-List-Received-Date: Sat, 30 Aug 2008 15:15:40 -0000

On Sat, Aug 30, 2008 at 8:40 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Fri, Aug 29, 2008 at 07:15:43PM +0800, Bean wrote:
>> Hi,
>>
>> The traditional memory is quite small, and is used by real mode apps.
>> By moving grub2 kernel to upper memory, it's possible to keep it after
>> dos started, and we can invoke grub2 service using interrupts. One
>> important usage is to provide disk related function to dos via int 13,
>> for example, loopback device, ata/usb disk or linux software raid. It
>> would also be possible to reenter grub2 at any time.
>>
>> I have thought of a method to implement this. First, we put kernel
>> code in a module kernel.mod. The platform initialization code is
>> separated and placed in startup.img. Startup.img would do things like
>> getting memory map, relocate real mode trunk and save the information
>> in a platform dependent structure. It then pass it to the first
>> module, which would be kernel.mod. kernel.mod relocates itself and
>> other embedded modules to upper memory, then calls the entry point for
>> further tasks.
>>
>> One advantage of this scheme is that symlist.c is not longer needed.
>> Kernel is a module, other module can use its exported function. And
>> platform dependent data and function, such as efi system table, x86
>> interrupt call, etc, can be passed using a structure.
>
> On one hand, I think being useful as a kind of "driver library" for DOS-based
> systems (specially FreeDOS) would be a cool thing.  Our hardware drivers
> would become more exposed and we could get more people to test them.
>
> On the other, I think we should be careful about going too much out of our
> way.  GRUB is a bootloader, and its main strength is that it works well at
> what it does.  For example, some have tried to make Linux work as a
> bootloader, but it doesn't work well, because it hasn't been built from
> the ground up for this purpose.
>
> Similarly, other projects strive to provide a free BIOS [1], like SeaBIOS.
> For the same reasons, I think SeaBIOS is better suited for being a BIOS than
> GRUB is.
>
> The first concern that comes to mind is how would GRUB coexist with the
> payload area which precisely starts at 0x100000.  But I expect we'd face
> many unexpected issues.
>
> Another approach with similar result could be to ditch the legacy interface
> and provide the glue that would allow FreeDOS to link directly with GRUB.
> Maybe that would be as much useful?
>
> [1] Not to be confused with a core initialization program, such as coreboot

Hi,

Yep, come to think of it, this method may be too complicated to be
useful.There are easier way to do similar thing.

Speaking of library, I think we can provide a dynamic library for core
grub2 function. Apps written properly can be executed in both native
os and grub2. For example:

int main()
{
  grub_printf ("Hello world\n");
  return 0;
}

gcc hello.c -o hello -lgrub2

-- 
Bean


