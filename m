Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QBuSG-0006mN-E3
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2011 15:49:52 -0400
Received: from eggs.gnu.org ([140.186.70.92]:55475)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goswin-v-b@web.de>) id 1QBuSE-0006mH-Pc
	for grub-devel@gnu.org; Mon, 18 Apr 2011 15:49:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <goswin-v-b@web.de>) id 1QBuSD-0001xz-NE
	for grub-devel@gnu.org; Mon, 18 Apr 2011 15:49:50 -0400
Received: from fmmailgate01.web.de ([217.72.192.221]:34398)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goswin-v-b@web.de>) id 1QBuSD-0001xq-8F
	for grub-devel@gnu.org; Mon, 18 Apr 2011 15:49:49 -0400
Received: from smtp04.web.de  ( [172.20.0.225])
	by fmmailgate01.web.de (Postfix) with ESMTP id AAB5018C2FE4C;
	Mon, 18 Apr 2011 21:49:42 +0200 (CEST)
Received: from [78.43.204.177] (helo=frosties.localnet)
	by smtp04.web.de with asmtp (TLSv1:AES256-SHA:256) (WEB.DE 4.110 #2)
	id 1QBuS6-0002dp-00; Mon, 18 Apr 2011 21:49:42 +0200
Received: from mrvn by frosties.localnet with local (Exim 4.72)
	(envelope-from <goswin-v-b@web.de>)
	id 1QBuS5-0002Ko-Qb; Mon, 18 Apr 2011 21:49:41 +0200
From: Goswin von Brederlow <goswin-v-b@web.de>
To: "Vladimir coder\/phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: Would a cleanup+extending of docs/multiboot.h be acceptable?
In-Reply-To: <4D9F215E.8010203@gmail.com> (Vladimir Serbinenko's message of
	"Fri, 08 Apr 2011 16:53:18 +0200")
References: <87r59efek1.fsf@frosties.localnet> <4D9DB463.20903@gmail.com>
	<87y63mnmja.fsf@frosties.localnet> <4D9DD0CD.5040904@gmail.com>
	<87y63motm0.fsf@frosties.localnet> <4D9DF982.3010505@gmail.com>
	<87mxk0ls6t.fsf@frosties.localnet> <4D9F215E.8010203@gmail.com>
User-Agent: Gnus/5.110009 (No Gnus v0.9) XEmacs/21.4.22 (linux, no MULE)
Date: Mon, 18 Apr 2011 21:49:41 +0200
Message-ID: <87mxjn1gru.fsf@frosties.localnet>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Sender: goswin-v-b@web.de
X-Sender: goswin-v-b@web.de
X-Provags-ID: V01U2FsdGVkX1+MTZLNIxY9UZ5JOZia3jlAD41AbSyF+Jb7WnQ3
	mhJvCAyCDGtWfI4WQAVdNwqegWwGg016PO1hkdzWOPrWzaESNc E/WGMbsFE=
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4-2.6
X-Received-From: 217.72.192.221
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Goswin von Brederlow <goswin-v-b@web.de>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Apr 2011 19:49:52 -0000

Hi,

haven't heard from you in a few days now. So here is some progress report=
:

"Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com> writes:

> On 08.04.2011 16:43, Goswin von Brederlow wrote:
>> "Vladimir '=C3=8F=E2=80=A0-coder/phcoder' Serbinenko" <phcoder@gmail.c=
om> writes:
>>
>>> On 07.04.2011 19:32, Goswin von Brederlow wrote:
>>>> I see that you have added 32bit MIPS support. No 64bit x86_64 suppor=
t
>>>> though. So my trampoline + 64bit kernel stuff would still be interes=
ting
>>>> to people.
>>> We already have the needed infrastructure to load in 64-bit mode. Hav=
e a
>>> look at loader/i386/bsd.c. Mostly you just need to use
>>> grub_relocator64_boot and not grub_relocator32_boot. The main issue i=
s
>>> clear specification of intended behaviour.
>> I'm adding an implementation of this to kvm, proof of concept kind of
>> way. For that I'm assuming the following changes to the specs:
>>
>> // Why is this in steps of 4?
>> #define MULTIBOOT_ARCHITECTURE_X86_64  8
>> #define MULTIBOOT_ARCHITECTURE_MIPS64  12
>>
> Because the lower 2 bits pertain to the number of bits on platform.
> 0 -> 32
> 1 -> 64
> 2 -> 16
> 3 -> everything else
> Are you familiar with mips? Unlike on x86, mips32 and mips64 don't refe=
r
> to different modes but mips32 is a subset of mips64. So unless you're
> familiar with mips, leave this part out for now.

I implemented 64bit support in qemu-kvm now. This comes in 2 flavours:

1) 64bit elf file with multiboot1 header or MULTIBOOT_ARCHITECTURE_I386

The file is loaded and the entry point is jumped to in 32bit mode. The
only new thing here is that kvm doesn't refuse to load an 64bit elf
file. The kernel must still follow the multiboot specs for 32bit images
and manage the transition to 64bit itself. The advantage of this is that
compiling a 64bit kernel as 64bit elf file (with just a little 32bit
startup code thrown in) is a lot simpler than putting 64bit code into a
32bit elf.

2) True 64bit kernel

I've added

  #define MULTIBOOT_ARCHITECTURE_X86_64  1

If this is set in the header the kernel entry point is jumped to in
64bit mode with an identity mapping for the lower 4GB ram. The
bootloader magic and tags pointer are passed in registers acording to
the C calling convention on x86_64. Only thing missing is the stack. The
startup code becomes as simple as this:

  multiboot_entry:
	/* Initialize the stack pointer.  */
	movl	$(stack + STACK_SIZE), %esp

	/* Now enter the C main function...  */
	call	EXT_C(cmain)

Addresses (except for the mmap tag that already has 64bit fields) are
32bit so the kernel needs to be compiled below 4GB.

You can test this with the patches in

  http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D621529

I've included a example kernel based on the 32bit kernel from the specs.
Just a few adjustements in casts and using va_list for printf() to fit
the x86_64 C calling conventions.


I've been wondering if we could add a 64bit flag to the multiboot1 specs
that would call the entry point in 64bit while leaving all data
structure as is. But if multiboot2 has it then personally I don't need
it in older loaders.

>> All structures remain as they are. That means that addresses must be
>> below 4GB (maybe even 2GB or sign extention screws things up) unless
>> they are defined as 64bit (memory mappings use 64bit, entry point only
>> 32bit). The kernel + modules must be loaded below 4GB (2GB?).
>>
> No. For 64-bit mode all fields must be extended to 64-bit and kernel an=
d
> modules can be loaded anywhere

If you intend to do this then please make those changes soon so I can
finish the patches for qemu-kvm.



As for other changes I think it would be nice to have a tag for the
stack. This would allow the kernel image to specify an initial stack and
allow using a C function as entry point.

And last I think you forgot to change struct
multiboot_header_tag_module_align. That has the same definition as
struct multiboot_header_tag_framebuffer and "depth" doesn't make sense
for module alignment.

MfG
        Goswin

