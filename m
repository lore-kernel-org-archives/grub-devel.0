Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeRjT-00060i-2y
	for mharc-grub-devel@gnu.org; Fri, 21 Aug 2009 06:52:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeRjQ-0005x2-AD
	for grub-devel@gnu.org; Fri, 21 Aug 2009 06:52:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeRjL-0005nO-4Q
	for grub-devel@gnu.org; Fri, 21 Aug 2009 06:52:27 -0400
Received: from [199.232.76.173] (port=49780 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeRjK-0005n4-V6
	for grub-devel@gnu.org; Fri, 21 Aug 2009 06:52:23 -0400
Received: from rv-out-0708.google.com ([209.85.198.250]:60738)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MeReN-0006gR-Im
	for grub-devel@gnu.org; Fri, 21 Aug 2009 06:47:15 -0400
Received: by rv-out-0708.google.com with SMTP id f25so302458rvb.6
	for <grub-devel@gnu.org>; Fri, 21 Aug 2009 03:47:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=XWEPhK3gOS8j1fw/SYxTvytwIovN8m/DQiRun3Bh67M=;
	b=u9J5atgQjwczhhqLPuqJArFBc72Rvxv8inLvbeL1faZS9dlIUaqBOQIQQ/ZyvJe0ci
	hNQ4ufOSHILdBaT/ngM/8ZEkp/RWUxVr1zx4qNN0//fCDN1RKFedqNmRXpmVh2+JvdOr
	4LYuHEQVYns0IJyxaMlGWZSWcUhnSNvuTO+ig=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=YoM9ryVvukpavvvCqdzuHiSolaXj9AW9llrrYpJCo1oDX6FSthaHI2Fy4YCMiTFlXh
	uHqeg1t51/IzJFm7HuVhWweHkIGoINOgQOkQUEqnz9lmpgxoNoN+4eR/Kcb/aP1xHEXI
	nvYi2sJFK5I6bEW8j+kzmIzCBjgpoDru/1nbY=
MIME-Version: 1.0
Received: by 10.140.141.20 with SMTP id o20mr516291rvd.18.1250851633652; Fri, 
	21 Aug 2009 03:47:13 -0700 (PDT)
Date: Fri, 21 Aug 2009 18:47:13 +0800
Message-ID: <ca0f59980908210347hb4fd026h8d9e3cd209809384@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [GITGRUB] Support new object format for powerpc-ieee1275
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
X-List-Received-Date: Fri, 21 Aug 2009 10:52:28 -0000

Hi,

Support new object format for powerpc-ieee1275 platform, I create the
image with cross compile in i386 environment, so that the elf
converter should be endianness safe.

There are still some problem, but they don't seems to be related to
the new object format, as it also exist in svn code. Claim memory
seems to fail, so the image halts pretty soon, tested with OpenBios
with qemu-ppc and ppc mac mini. And the calls to "output-device
output" in ofconsole would generate an exception, just comment it out
for now.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


