Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OfbSJ-0004cL-2o
	for mharc-grub-devel@gnu.org; Sun, 01 Aug 2010 12:32:07 -0400
Received: from [140.186.70.92] (port=49578 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OfbS8-000254-GZ
	for grub-devel@gnu.org; Sun, 01 Aug 2010 12:32:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OfXO7-0006oK-4I
	for grub-devel@gnu.org; Sun, 01 Aug 2010 08:11:32 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:50515)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OfXO7-0006o7-0z
	for grub-devel@gnu.org; Sun, 01 Aug 2010 08:11:31 -0400
Received: by iwn2 with SMTP id 2so3895330iwn.0
	for <grub-devel@gnu.org>; Sun, 01 Aug 2010 05:11:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=m3OEGVkkTYA8UWKcyjxRzOpOJeSTkY+qKW6O95zqUmA=;
	b=fFaTSO5f1e+h/NFqkDhMFTVX/kK22NiKUhH0lFvc+BH7NC7orVeMTCedSP40DbrZHH
	mLvoqcpMHp+mFJ6dqHAG9VTTZzG8+bYQjZUtLU+vqrDKpWjxP0qE4rKjtHTbeeu/iFrh
	L2mSS+iWAm5afMn2nns7OD32bjUMMK5taVrQA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=mcsW2NCjC0e3UtGJtsU42HkzconKdokuT6mrz3M906wvpoGXYJC9UKdAGLnZ/7dZVB
	BKWwC2BOrG2hdLn1Gc/DM3vvMR7MAUKTqbFn3yqNz5aA1x5ub+Plbl63YujdlcToy7wb
	O3+wQ6m/pl2OKTH+my3ZPCqgyy0UGFPpyVjws=
MIME-Version: 1.0
Received: by 10.231.144.15 with SMTP id x15mr5288907ibu.73.1280664688997; Sun, 
	01 Aug 2010 05:11:28 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.152.140 with HTTP; Sun, 1 Aug 2010 05:11:28 -0700 (PDT)
Date: Sun, 1 Aug 2010 14:11:28 +0200
X-Google-Sender-Auth: pDhfmbdCLQ6QGRvGO5pEXdxcPLI
Message-ID: <AANLkTineFX69Zp68Fp5AK9gJxSh3W3HVbTO_fkBLMfk=@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: system-installed libzfs.h and libnvpair.h (Re: [PATCH] Enable 
	`grub-probe -t device' resolution on ZFS)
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
X-List-Received-Date: Sun, 01 Aug 2010 16:32:03 -0000

2010/7/30, Robert Millan <rmh@gnu.org>:
> Unfortunately there are availability problems with libzfs.h and libnvpair.h.
>  On
> FreeBSD they're not installed system-wide.  On OpenSolaris I can't see them
> installed either (although in this one I'm probably missing something).

I figured what's going on.  Original headers depend on a few
OpenSolaris-specific definitions.  It's mostly trivial stuff, but FreeBSD
developers opted for wrapping those headers around compatibility
glue instead of patching them, and as a result these headers aren't
usable outside their compatibility build environment.

I sent a report for <sys/nvpair.h> to OpenSolaris BTS:
https://defect.opensolaris.org/bz/show_bug.cgi?id=16697#c0

