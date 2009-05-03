Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0VJk-000056-Uj
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 02:36:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0VJi-0008Tc-1J
	for grub-devel@gnu.org; Sun, 03 May 2009 02:36:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0VJd-0008Oa-If
	for grub-devel@gnu.org; Sun, 03 May 2009 02:36:49 -0400
Received: from [199.232.76.173] (port=47479 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0VJd-0008OR-Cl
	for grub-devel@gnu.org; Sun, 03 May 2009 02:36:45 -0400
Received: from mx20.gnu.org ([199.232.41.8]:5560)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1M0VJc-0000Wz-RG
	for grub-devel@gnu.org; Sun, 03 May 2009 02:36:45 -0400
Received: from ti-out-0910.google.com ([209.85.142.191])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M0VJb-0000cz-Kz
	for grub-devel@gnu.org; Sun, 03 May 2009 02:36:44 -0400
Received: by ti-out-0910.google.com with SMTP id b6so344410tic.10
	for <grub-devel@gnu.org>; Sat, 02 May 2009 23:36:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=1LrgCF1b4S9INWrVgJCe9UOAEcniCFmAMZDSdcZEJXU=;
	b=ZJFvfNyznMQjutNDe0IZf7LsVyOsgFgKm/PXDsij0WVBAr5MF0/1hvwXY+uFwHtAKA
	mPoFp6sh710swdo3qtMRflzZgZnnU0/xCw2v7Hq193saKhdxVwv/mD8CNKg8LI35/3x2
	PWFY7198KbO7xCJkClIFE1MoV7Ysr0bA1UpFY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZQJixp0vFzFCrwJYiUFofvynhX6+RTnb4O5BmD3gwqi7WQK5YllW03+RpSolGtNmZQ
	uPBMZ6ec7RmNxkN18bI175QbFQE2yKy4woh3mPkUB6GDeyL+fo38uqYBaxkPI0+daiqa
	sVDrMIqFzRpL67Zvn05VhbjqxYVwDAYzmuI/k=
MIME-Version: 1.0
Received: by 10.110.42.17 with SMTP id p17mr344278tip.29.1241332599564; Sat, 
	02 May 2009 23:36:39 -0700 (PDT)
In-Reply-To: <d7ead6de0905021620g6459efa9r3deb6434da241f2@mail.gmail.com>
References: <49E509D3.6080108@gmail.com>
	<d7ead6de0904271240j32049255te00033c6312cfc3e@mail.gmail.com>
	<d7ead6de0905021620g6459efa9r3deb6434da241f2@mail.gmail.com>
Date: Sun, 3 May 2009 14:36:39 +0800
Message-ID: <ca0f59980905022336l3c5be47x83f8152b2a5b0352@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] efiemu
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
X-List-Received-Date: Sun, 03 May 2009 06:36:50 -0000

Hi,

There are a few problems with the build script, I'm fixing it now.

First, the build rules for efiemu32.o:

efiemu32.o: efiemu/runtime/efiemu.c
        $(CC) -c -m32 -DELF32 -o $@ -Wall -Werror
efiemu/runtime/efiemu.c -nostdlib -O2 -Iefiemu/runtime -Iinclude

This would break building from a directory other than the root source
path. For example, I usually put the binaries in directory pc:

mkdir pc
cd pc
../configure
make

This would avoid populating the root source directory with hundreds of
build files, it also make it possible to build multiple targets with
the same source tree. For example, pc for i386-pc, efi32 for i386-efi,
efi64 for x86_64-efi. When I want a clean build, I just remove the
directory and recreate it again.

To support building from other directories, the rules should be:

efiemu32.o: efiemu/runtime/efiemu.c
        $(CC) -c -m32 -DELF32 -o $@ -Wall -Werror $< -nostdlib -O2
-I$(srcdir)/efiemu/runtime -I$(srcdir)/include -Iinclude

make would take care of translating $< to the real path, for example
../efiemu/runtime/efiemu.c, and $(srcdir) is the root source
directory.

Also, for 64-bit efiemu, I think it'd be safer to add the
-mno-red-zone option, otherwise it might access the stack using
negative offset from %rsp.

BTW, not all system can build efiemu runtime properly. For example,
cygwin/mingw can't build it at all, even in linux, if gcc-multilib is
not installed, it would fail to build the 32-bit or 64-bit component.
So I add an option --enable-efiemu in configure. The efiemu runtime is
only built when this option is enabled.

On Sun, May 3, 2009 at 7:20 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> commited
>
> On Mon, Apr 27, 2009 at 9:40 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>>
>> Install scripts fixed. Additionally now skipped commands (efiemu_loadcore,
>> efiemu_pnvram) are executed automatically
>>
>> On Wed, Apr 15, 2009 at 12:10 AM, phcoder <phcoder@gmail.com> wrote:
>>>
>>> Hello here is rediff & update of my efiemu patch. Now it's patched on top
>>> of following patch chain:
>>> bootmove->preboot->mmap->acpi
>>> Now to use it do ([32|64] means 32 for 32-bit version, 64 for 64-bit
>>> version):
>>> efiemu_loadcore /grub/loadcore[32|64].o
>>> efiemu_pnvram [pnvram file if any]
>>> efiemu_prepare
>>> <commands to load OS using efiemu>
>>> --
>>>
>>> Regards
>>> Vladimir 'phcoder' Serbinenko
>>
>>
>>
>> --
>> Regards
>> Vladimir 'phcoder' Serbinenko
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Bean


