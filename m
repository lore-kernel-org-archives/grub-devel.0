Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KR4Bk-0002kJ-RY
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2008 08:01:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KR4Bi-0002i0-BN
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:01:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KR4Bg-0002fx-Bw
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:01:49 -0400
Received: from [199.232.76.173] (port=37565 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KR4Bg-0002fk-5C
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:01:48 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:9809)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KR4Bf-0006R8-Ax
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:01:47 -0400
Received: by ti-out-0910.google.com with SMTP id u5so214453tia.10
	for <grub-devel@gnu.org>; Thu, 07 Aug 2008 05:01:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=tS9WSmZw5hFw8i8pW9MDhyfugR4jVdSsuBRpYwhF5Yg=;
	b=mBqCrivs8ZUs0qvfguQhDJRJMKx2UTzKMeZX35Lv4Er0xefbh6dj8OHHuZ5PO7p76y
	Y+zMbpRxcf1KVVyTTVCGZ0KkuMSznD2DZl9KF2BB7x/QaaBH+J/TH9473FcVSAL5nh5z
	1Vx9K/iP0cYiSETW5jCaQmjYYyPLGVVV13TrM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=cWzNv4io15xzrQ4Efssa50Npf6guFBgdOG2MelU2LWFyXTQQv3TA7ARdxAuZvk4b2a
	nfNc/ZRDoA8AuYgo3F30jy6H2pHUMMyyxTVmY+q89mpWli6YkvaXTk82KRRegg/HbS2W
	nwzy2HwjTI+wUKdls4I03PcsLN+j5QPJhTQbQ=
Received: by 10.110.16.13 with SMTP id 13mr3936952tip.24.1218110505627;
	Thu, 07 Aug 2008 05:01:45 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 7 Aug 2008 05:01:45 -0700 (PDT)
Message-ID: <ca0f59980808070501o4e40062av1bba85d076b3d9d9@mail.gmail.com>
Date: Thu, 7 Aug 2008 20:01:45 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1218106686.4009.13.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1217809888.6283.27.camel@fz.local>
	<1218106686.4009.13.camel@fz.local>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Current SVN is (still ?, again ?) broken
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
X-List-Received-Date: Thu, 07 Aug 2008 12:01:50 -0000

On Thu, Aug 7, 2008 at 6:58 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Montag, den 04.08.2008, 02:31 +0200 schrieb Felix Zielcke:
>> I just tried to compile the Debian packages with the currently SVN
>> version and it failed:
>>
> And again, I did a clean `svn co' to compile the full suite of debian
> packages and this time i386-efi failed:
>
> cc -Ikern/i386/efi -I/home/fz/grub/grub2-1.96+20080807/kern/i386/efi -I. -Iinclude -I/home/fz/grub/grub2-1.96+20080807/include -Wall -W  -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes -Wundef -Wstrict-prototypes -g -Os -m64 -fno-stack-protector -mno-stack-arg-probe -fno-builtin -m64 -MD -c -o kernel_mod-kern_i386_efi_init.o /home/fz/grub/grub2-1.96+20080807/kern/i386/efi/init.c
> /home/fz/grub/grub2-1.96+20080807/kern/i386/efi/init.c:28:26: error: grub/cpu/tsc.h: No such file or directory
> /home/fz/grub/grub2-1.96+20080807/kern/i386/efi/init.c: In function 'grub_machine_init':
> /home/fz/grub/grub2-1.96+20080807/kern/i386/efi/init.c:34: warning: implicit declaration of function 'grub_tsc_init'
> make[1]: *** [kernel_mod-kern_i386_efi_init.o] Error 1

Hi,

I have fixed missing file in build script i386-efi.rmk and
i386-ieee1275.rmk, it should work now. x86_64-efi.rmk is still broken,
I will take a look at it later.

But I don't have 32-bit efi hardware to test, would someone please
verify that if the new tsc code work in efi ?

-- 
Bean


