Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mf7pT-0006Bx-5B
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 03:49:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mf7pR-00069J-7j
	for grub-devel@gnu.org; Sun, 23 Aug 2009 03:49:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mf7pM-000646-1z
	for grub-devel@gnu.org; Sun, 23 Aug 2009 03:49:28 -0400
Received: from [199.232.76.173] (port=35278 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mf7pL-000643-Te
	for grub-devel@gnu.org; Sun, 23 Aug 2009 03:49:23 -0400
Received: from mx20.gnu.org ([199.232.41.8]:44032)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1Mf7pL-0004Dt-8V
	for grub-devel@gnu.org; Sun, 23 Aug 2009 03:49:23 -0400
Received: from rv-out-0708.google.com ([209.85.198.250])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mf7pJ-0004B3-UO
	for grub-devel@gnu.org; Sun, 23 Aug 2009 03:49:22 -0400
Received: by rv-out-0708.google.com with SMTP id f25so761372rvb.6
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 00:49:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=hWdWjfP/iDtmdJEIe+e1f7ffvw5a59xMOZavOJNVvd0=;
	b=kVuTda4uDaofMvcAaH+IVoRpRNkMOI1B+Rl8Q7Fo+ZJiePEbAhLWwuyuVV0m8AIYh9
	bBmqob29/1qZnTMzdJYsPxF9k1pIf3V6vzjUCAh93g6US9TGraWaA5F7iAHY+LMHV4fr
	ADtPlaZIgEZBrsuATPPg8HTo5haNoVEo+HN6o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rS2h3+OqaQu6XsuQNeTyHIJw/1coHOvCxjSTf251HHiotGeBdKLM595isdkl3qXjn7
	u8y6KGvDxQOh/rQGKIcbm1lmte8geLOm1lr9ovhDoMaDALRS0ooEQRz13yHYqvXQq7uw
	V5Ekxpez23EBFqehOtflnUyiALegqisew6KME=
MIME-Version: 1.0
Received: by 10.141.52.15 with SMTP id e15mr1517819rvk.219.1251013759738; Sun, 
	23 Aug 2009 00:49:19 -0700 (PDT)
In-Reply-To: <ca0f59980908220208s355dc19jfc082908b30a4586@mail.gmail.com>
References: <ca0f59980908210347hb4fd026h8d9e3cd209809384@mail.gmail.com>
	<ca0f59980908220208s355dc19jfc082908b30a4586@mail.gmail.com>
Date: Sun, 23 Aug 2009 15:49:19 +0800
Message-ID: <ca0f59980908230049m57c97dc0ved8decae9efb02d2@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [GITGRUB] Support new object format for powerpc-ieee1275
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
X-List-Received-Date: Sun, 23 Aug 2009 07:49:29 -0000

Hi,

Update:

Support ppc mach-o object file, now you can compile grub2
powerpc-ieee1275 in OSX.

As Xcode have included powerpc cross compiler, you don't need to
install extra software, just use the following configure command:

./configure --with-platform=ieee1275 --target=powerpc
TARGET_CC=powerpc-apple-darwin9-gcc-4.0.1

With this patch, new object format support is basically finished, now
you can compile the following targets in Windows, OSX and Linux:

Windows:
all i386 targets, x86_64 targets (needs mingw-w64)

OSX:
all i386, x86_64 and powerpc targets.

Linux:
all i386, x86_64 (needs multilib), and powerpc (need cross compiler) targets

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


