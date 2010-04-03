Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NyABW-00071C-0H
	for mharc-grub-devel@gnu.org; Sat, 03 Apr 2010 16:43:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NyABT-000717-P4
	for grub-devel@gnu.org; Sat, 03 Apr 2010 16:43:11 -0400
Received: from [140.186.70.92] (port=55479 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NyABR-0006zt-Ka
	for grub-devel@gnu.org; Sat, 03 Apr 2010 16:43:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rout.mail@gmail.com>) id 1NyABQ-0003H3-E5
	for grub-devel@gnu.org; Sat, 03 Apr 2010 16:43:09 -0400
Received: from mail-fx0-f212.google.com ([209.85.220.212]:33786)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rout.mail@gmail.com>) id 1NyABQ-0003Gx-9H
	for grub-devel@gnu.org; Sat, 03 Apr 2010 16:43:08 -0400
Received: by fxm4 with SMTP id 4so1242370fxm.26
	for <grub-devel@gnu.org>; Sat, 03 Apr 2010 13:43:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:received:message-id
	:subject:to:content-type:content-transfer-encoding;
	bh=DhKUD25NIQynyqQ6XpZtt+xABK8fhQmW6MnU4+c3pZo=;
	b=PQEqloSuX0h1hmCy2/mxp3a5URASrh3+tKv6iuUHcjQ+U7jfmTYxIGBuSE5FNqF5td
	96xS+xV39uup5oloCtcBXpDppWwjn3+potKC23Yw2tn3+xgIoLFQ5g+O16yrQLwFGJ6d
	NSVXbTNdwtId+929MA1A/vX8hZ2ZPvXM1laW0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=G6nURsbT4pizlKxR9ph3i113IX9GREOmmBRjQZTiPLtWAStdj9xnnxgHd/irKDY+sY
	G/Vty2ifBd/Cmm+L0HLlPpZffVo3ccXVZvXcKHx3OixvN77bVPM3E5ssOFWtZ5q+4lwZ
	pElLXicLw3CYeza0fvSZZ8oU/3+5xZdd5iXhU=
MIME-Version: 1.0
Sender: rout.mail@gmail.com
Received: by 10.103.49.18 with HTTP; Sat, 3 Apr 2010 13:42:47 -0700 (PDT)
In-Reply-To: <4BB7A38E.5040805@gmail.com>
References: <s2u46ebe57a1004031306l77b9aca0vaecb01cd151ebc4@mail.gmail.com> 
	<4BB7A38E.5040805@gmail.com>
From: =?UTF-8?Q?Bernon=2C_R=C3=A9mi?= <rout.mail+grub@gmail.com>
Date: Sat, 3 Apr 2010 22:42:47 +0200
X-Google-Sender-Auth: 9215a1fe60ff35bb
Received: by 10.102.216.24 with SMTP id o24mr2007859mug.67.1270327387136; Sat, 
	03 Apr 2010 13:43:07 -0700 (PDT)
Message-ID: <m2i46ebe57a1004031342x3659c3edqcccc344fdb59e62d@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub UEFI memory allocation patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 03 Apr 2010 20:43:12 -0000

Actually, I've read the answer you made to someone who had the same
memory issue as I had, and I tried the newreloc branch, but it doesn't
even build when targeting efi platform. The "loader/i386/efi/linux.c"
file is missing in this branch.

I will look for explanation  about this part of code, in the mailing
list archives, however, as i said, the fix works fine for me. The only
error i have noticed, occurs on shutdown, and also occurs when i boot
using elilo.

Regards,
R=C3=A9mi Bernon


