Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTMNb-0002pY-4q
	for mharc-grub-devel@gnu.org; Tue, 21 Jul 2009 16:56:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTMNZ-0002pB-6l
	for grub-devel@gnu.org; Tue, 21 Jul 2009 16:56:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTMNU-0002kh-Tg
	for grub-devel@gnu.org; Tue, 21 Jul 2009 16:56:04 -0400
Received: from [199.232.76.173] (port=51488 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTMNU-0002kc-Qz
	for grub-devel@gnu.org; Tue, 21 Jul 2009 16:56:00 -0400
Received: from mail-px0-f193.google.com ([209.85.216.193]:56063)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MTMNU-0007VN-4I
	for grub-devel@gnu.org; Tue, 21 Jul 2009 16:56:00 -0400
Received: by pxi31 with SMTP id 31so2292648pxi.14
	for <grub-devel@gnu.org>; Tue, 21 Jul 2009 13:55:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=7WaxCFTmDzPfdz9vH5dxtNNmdmhl80mXou5/0b+/PSA=;
	b=ldmXbF70SKMQtFSvE5AY0v1dC3YbqnGoXQAnwfumaUi5U/MxBR2o3KC1WSKF3ELdcC
	BZrmp45MMarJt+9AtDoTIZ8d2LNtRkvxfyCcLVk8iCgylp19t4RdCZ90edMvi7wPXT3h
	MCiRrL4WYFoLk4D4L20LNgsUvluZisO0N4pA8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=S845LDQIuy1foYIMW2SHeWnqC5Yw5fV+cB8Nd90Rtm8BqQs33GGcbYR+Jj1a1YPT39
	BDQ/HDUZbzXeJlqf0NEIK+b8gCAo+gG+4P8tofM8FjwfaWrvkCzim1i14rt3tSOhsuHx
	wgzj70bGnSokINkik5IQxET1GMXYEaZ92nOIE=
MIME-Version: 1.0
Received: by 10.114.53.3 with SMTP id b3mr150192waa.112.1248209756878; Tue, 21 
	Jul 2009 13:55:56 -0700 (PDT)
In-Reply-To: <ca0f59980907190303k456202efu106d145b4d1e82ba@mail.gmail.com>
References: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
	<4A627C5A.5070700@isaac.cedarswampstudios.org>
	<ca0f59980907190303k456202efu106d145b4d1e82ba@mail.gmail.com>
Date: Wed, 22 Jul 2009 04:55:56 +0800
Message-ID: <ca0f59980907211355q2871e506ke3478a8c18eef6d1@mail.gmail.com>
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
X-List-Received-Date: Tue, 21 Jul 2009 20:56:05 -0000

Update:

Various bug fix
Support EFI platform,
i386-efi: both elf and pe are ok
x86_64-efi: elf ok

BTW, it's very closed to build x86_64-efi using pe64. In order to
build it, you need to download mingw-w64, and link
x86_64-w64-mingw32-gcc.exe to x86_64-gcc.exe, etc, then:

./configure CC=x86_64-gcc --with-platform=efi --target=x86_64

compile ok, grub-mkimage also generate the efi image, but it crash when loading.

The source code have been pushed to my git repository:

http://github.com/bean123/grub

lib branch
-- 
Bean


