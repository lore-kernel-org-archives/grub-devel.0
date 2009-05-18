Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6ANS-0001VF-OY
	for mharc-grub-devel@gnu.org; Mon, 18 May 2009 17:28:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6ANP-0001Rw-Pw
	for grub-devel@gnu.org; Mon, 18 May 2009 17:28:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M6ANK-0001N9-5d
	for grub-devel@gnu.org; Mon, 18 May 2009 17:28:02 -0400
Received: from [199.232.76.173] (port=48591 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M6ANJ-0001Mr-Ub
	for grub-devel@gnu.org; Mon, 18 May 2009 17:27:57 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:48867)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M6ANJ-0004e6-9k
	for grub-devel@gnu.org; Mon, 18 May 2009 17:27:57 -0400
Received: by bwz5 with SMTP id 5so3651463bwz.42
	for <grub-devel@gnu.org>; Mon, 18 May 2009 14:27:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PZCOg0Xj0LLQ4yat60wQGwdgNp0q9oLPPD4P0lRknpk=;
	b=OM4JvJCSnLTNb9oVhz1wLtboSacevdBvFghOH44Mpm6QrNQPdqbQTZnKPnvw+6XalL
	toWJlRQj/6kslQWCt8PUyURreGhkAi82hmkdch0KjIWLCj2Qu9hqMGaQAy8ay0Jlgcj6
	3mIy4vIEDtb3XrozdTgunDNRsDoSg53A8OPdU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BgrMpGWJZvoiE5hDnAG/JBSsfkLckgHUQNKZUcKjJNTSzkr3rPJLBNUeraHvggSF+C
	nPq5q2JbdTLoVQPoTTN1PpXbTyfVvfXjck5pMlydy0XJfqMl1dwOqRLXwVg4QTvtNzgC
	DYa+BuBkZchQmq7dygu/VhhKSyeUSY4rUAOvg=
MIME-Version: 1.0
Received: by 10.204.120.70 with SMTP id c6mr7122097bkr.144.1242682076500; Mon, 
	18 May 2009 14:27:56 -0700 (PDT)
In-Reply-To: <4A11CF7C.8090303@t-online.de>
References: <20090517053338.32177.43678.stgit@ct.roinet.com>
	<d7ead6de0905170313n52cc457cr47897be47db68b19@mail.gmail.com>
	<4A11CF7C.8090303@t-online.de>
Date: Mon, 18 May 2009 23:27:56 +0200
Message-ID: <d7ead6de0905181427v54eb173eyc6b78eb83e1911c9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Use common linker script for all i386-pc systems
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
X-List-Received-Date: Mon, 18 May 2009 21:28:04 -0000

On Mon, May 18, 2009 at 11:13 PM, Christian Franke
<Christian.Franke@t-online.de> wrote:
> Vladimir 'phcoder' Serbinenko wrote:
>>
>> Hello.
>>
>> On Sun, May 17, 2009 at 7:33 AM, Pavel Roskin <...> wrote:
>>
>>>
>>> This allows us to remove checks for the linker symbols for the beginnin=
g
>>> and the end of the .bss section. =A0Instead, we use the names from the
>>> linker script. =A0Another benefit is a better unification of the build
>>> system.
>>>
>>>
>>
>>
>
> Good idea. Patch works on Cygwin. Does it work on Linux, FreeBSD, ... ?
I will test it on Linux
>
> The variable TARGET_IMG_LDFLAGS_AC can also be removed, see attached patc=
h.
>
> The linker script is actually identical to the script from my first Cygwi=
n
> patch. It can be further simplified if desired.
>
Could you instead first have a look at my apple cc patch so we can
integrate it first instead of having conflicting patches
>
> 'grub_start_addr'
AFAIK this one can be removed
> and '.globl start, _start' are also not used.
Please keep them. They are required for at least some compilers to
work. If you look at my apple cc patch you'll see I had to add
start/_start in some files
>
>
> --
> Christian Franke
>
>
> diff --git a/configure.ac b/configure.ac
> index a048828..e799a79 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -212,15 +212,13 @@ AC_MSG_CHECKING([for option to link raw image])
> =A0if test -f "${srcdir}/conf/${target_cpu}-${platform}.lds"; then
> =A0 TARGET_IMG_LDSCRIPT=3D'$(top_srcdir)'"/conf/${target_cpu}-${platform}=
.lds"
> =A0 TARGET_IMG_LDFLAGS=3D"-Wl,-T${TARGET_IMG_LDSCRIPT}"
> -
> =A0TARGET_IMG_LDFLAGS_AC=3D"-Wl,-T${srcdir}/conf/${target_cpu}-${platform=
}.lds"
> =A0else
> =A0 TARGET_IMG_LDSCRIPT=3D
> =A0 TARGET_IMG_LDFLAGS=3D'-Wl,-N'
> - =A0TARGET_IMG_LDFLAGS_AC=3D'-Wl,-N'
> =A0fi
> =A0AC_SUBST(TARGET_IMG_LDSCRIPT)
> =A0AC_SUBST(TARGET_IMG_LDFLAGS)
> -AC_MSG_RESULT([$TARGET_IMG_LDFLAGS_AC])
> +AC_MSG_RESULT([$TARGET_IMG_LDFLAGS])
>
> =A0# For platforms where ELF is not the default link format.
> =A0AC_MSG_CHECKING([for command to convert module to ELF format])
> @@ -379,11 +377,6 @@ grub_PROG_OBJCOPY_ABSOLUTE
> =A0grub_PROG_LD_BUILD_ID_NONE
> =A0grub_ASM_USCORE
> =A0if test "x$target_cpu" =3D xi386; then
> - =A0if test ! -z "$TARGET_IMG_LDSCRIPT"; then
> - =A0 =A0# Check symbols provided by linker script.
> - =A0 =A0CFLAGS=3D"$TARGET_CFLAGS -nostdlib $TARGET_IMG_LDFLAGS_AC
> -Wl,-Ttext,8000,--defsym,___main=3D0x8100"
> - =A0fi
> - =A0CFLAGS=3D"$TARGET_CFLAGS"
> =A0 grub_I386_ASM_PREFIX_REQUIREMENT
> =A0 grub_I386_ASM_ADDR32
> =A0 grub_I386_ASM_ABSOLUTE_WITHOUT_ASTERISK
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


