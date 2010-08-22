Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1On7bz-00054N-JL
	for mharc-grub-devel@gnu.org; Sun, 22 Aug 2010 06:17:11 -0400
Received: from [140.186.70.92] (port=44564 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1On7bw-00052a-Ey
	for grub-devel@gnu.org; Sun, 22 Aug 2010 06:17:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1On7bv-0008U7-AM
	for grub-devel@gnu.org; Sun, 22 Aug 2010 06:17:08 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:63253)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1On7bv-0008Tr-61
	for grub-devel@gnu.org; Sun, 22 Aug 2010 06:17:07 -0400
Received: by eyg7 with SMTP id 7so3054185eyg.0
	for <grub-devel@gnu.org>; Sun, 22 Aug 2010 03:17:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=3LGsbgA/37twURhj85ofHcs3PcmsqSY4m2Clx0YM5lA=;
	b=b9DvRJkpaXTaUmp126N2XtEvRPw6PdlrxYcuLoYFrJBz8mvne0kq3OiHkbXX/P2fYK
	1VNHBdT1fD3LsRwGyldtk6Y9tdc7ubpJGKiuIKuHt9Xsz/EPPgEnMpN/fSsG0aGqJ1CE
	t4E1gyeaF54AGNQtfl60rdRWcZxPvuAA+txZY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=xbUL5SNpmJJqegwxxw7RYk7fmk0TmGOmyTBpq5YZiv7h40YvLmBCB5sNpnKZlOkIrw
	m/rPQWnO5I/ZLUUfDwWdUpDV2VrVUMnQN5LJqkYz0rDthh9fKt7jSakDcal6nHVRRE7t
	5W4oLccfeU2bfwVn6w5qwUuqHYf1CXkH0we4k=
MIME-Version: 1.0
Received: by 10.213.62.206 with SMTP id y14mr2284474ebh.34.1282472224723; Sun,
	22 Aug 2010 03:17:04 -0700 (PDT)
Received: by 10.14.119.144 with HTTP; Sun, 22 Aug 2010 03:17:04 -0700 (PDT)
In-Reply-To: <AANLkTiky55bX==Hz3RSJVmN_kEyoERK9xMRjxTBbgDTa@mail.gmail.com>
References: <AANLkTiky55bX==Hz3RSJVmN_kEyoERK9xMRjxTBbgDTa@mail.gmail.com>
Date: Sun, 22 Aug 2010 15:47:04 +0530
Message-ID: <AANLkTinR+gzLOXCLZUxFypSmh9sYKpGyJGnCekZMtqLU@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Compile error - grub2 EXP branch i386-efi
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 22 Aug 2010 10:17:09 -0000

On Sun, Aug 22, 2010 at 12:43 PM, KESHAV P.R. <skodabenz@gmail.com> wrote:
> The following error occurs while compiling grub2 exp branch with (in
> Archlinux x86_64 with GCC 4.5.1)
>
> make: *** No rule to make target `include/grub/machine/loader.h',
> needed by `kernel_syms.lst'. =A0Stop.
> =A0 =A0Aborting...
>


It seems, other than x86_64-efi, i386-pc and emu, build is failing on
all other platforms.



bvk.chaitanya

