Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaDn4-00059B-3c
	for mharc-grub-devel@gnu.org; Sun, 09 Aug 2009 15:10:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaDn2-000596-FX
	for grub-devel@gnu.org; Sun, 09 Aug 2009 15:10:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaDmy-00058u-Ay
	for grub-devel@gnu.org; Sun, 09 Aug 2009 15:10:44 -0400
Received: from [199.232.76.173] (port=46602 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaDmy-00058r-4s
	for grub-devel@gnu.org; Sun, 09 Aug 2009 15:10:40 -0400
Received: from rv-out-0708.google.com ([209.85.198.245]:45970)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MaDmx-0007rq-Re
	for grub-devel@gnu.org; Sun, 09 Aug 2009 15:10:40 -0400
Received: by rv-out-0708.google.com with SMTP id c5so534351rvf.2
	for <grub-devel@gnu.org>; Sun, 09 Aug 2009 12:10:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=9ePiZ36sry/QZYFDlE//vIS948b96xJL3Gd28vXUaRM=;
	b=bMUG/7ULiqFVUhWSqnkSnPJ2aFKk09R5UgP/Zm0Pjp1Nd/eLGodI4pS1ih/izFsI30
	7UqF9fFpOqnE+zQw7xvqXbJ+8Gb1EknoSJ37uCdcQIfgpSl2CvDYOMvBbUS7bv5vjA3y
	2Cqlz6jFkCdrmAfKvAy3BYraW2ktEYcZBoNuA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=DNUskyRYZ8CPtmoykDBiwW8HmZ4V5mGzklHwOeT0etXMcNoNc/iKGo1AZEvYt+ubbX
	QWTqE8ob88ohIQNHNzPyG6oUfrUuV1yoM4hWCupm6HYbzsB4PEZtLflMH8ZnvbJs/6yt
	zxbLpn/6f5pHsqG67wZ1b+0JRpGB2JolueTSg=
MIME-Version: 1.0
Received: by 10.140.192.11 with SMTP id p11mr52711rvf.92.1249845038013; Sun, 
	09 Aug 2009 12:10:38 -0700 (PDT)
In-Reply-To: <ca0f59980908071018j4e8bbc54w12be5a2b564525e0@mail.gmail.com>
References: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
	<1248270128.10302.14.camel@accesodirecto.casa>
	<ca0f59980907220752g57cd049di5eb26162737c0d19@mail.gmail.com>
	<ca0f59980907251233w7e69551doad36f3911f3fed3e@mail.gmail.com>
	<ca0f59980907271141t149d2136td5f2b0e6ea382eac@mail.gmail.com>
	<ca0f59980907280400k7c7bbeccj17a546c524288229@mail.gmail.com>
	<ca0f59980907300751g7d9ef6a4lac4533a4c4e380a2@mail.gmail.com>
	<ca0f59980907311110w418faea8yafbeccca393d0404@mail.gmail.com>
	<ca0f59980908051059n6822eb56j140f14e33a52c445@mail.gmail.com>
	<ca0f59980908071018j4e8bbc54w12be5a2b564525e0@mail.gmail.com>
Date: Mon, 10 Aug 2009 03:10:37 +0800
Message-ID: <ca0f59980908091210v576a60e6o5f3cd86e6f577e3d@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New object format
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
X-List-Received-Date: Sun, 09 Aug 2009 19:10:44 -0000

Hi,

Update:

Add support for i386-ieee1275, i386-qemu and i386-coreboot, now the
x86 platform is complete, you can build either one of it in
Linux/OSX/Windows:

Note: grub-mkfont doesn't compile in OSX, so you should add
--disable-grub-mkfont, grub-emu could also cause problem in
OSX/Windows, you can use --disable-grub-emu to disable it.

Here are some information on how to compile them:

i386-pc: (Linux/OSX/Windows)
./configure --with-platform=pc
make
.
i386-efi: (Linux/OSX/Windows)
./configure --with-platform=efi
make

i386-ieee1275 (Linux/OSX/Windows)
./configure --with-platform=ieee1275
make

i386-qemu (Linux/OSX/Windows)
./configure --with-platform=qemu
make

i386-coreboot (Linux/OSX/Windows)
./configure --with-platform=coreboot
make

x86_64-efi
Linux: (needs gcc-multilib on 32-bit system)
./configure --with-platform=efi --target=x86_64
make

OSX:
./configure --with-platform=efi --target=x86_64
make

Windows: (needs mingw-w64)
./configure --with-platform=efi --target=x86_64-w64-mingw32
make

-- 
Bean


