Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hNjlV-0003bG-B7
	for mharc-grub-devel@gnu.org; Mon, 06 May 2019 15:59:09 -0400
Received: from eggs.gnu.org ([209.51.188.92]:46338)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hNjlT-0003b5-Gd
	for grub-devel@gnu.org; Mon, 06 May 2019 15:59:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hNjlS-0001HS-D4
	for grub-devel@gnu.org; Mon, 06 May 2019 15:59:07 -0400
Received: from mail-it1-x143.google.com ([2607:f8b0:4864:20::143]:37457)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <neil@nmacleod.com>) id 1hNjlS-0001EO-3Z
	for grub-devel@gnu.org; Mon, 06 May 2019 15:59:06 -0400
Received: by mail-it1-x143.google.com with SMTP id r85so21922073itc.2
	for <grub-devel@gnu.org>; Mon, 06 May 2019 12:59:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=nmacleod-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=3H47x0EyzbiTPL9VVUUap13T8KLNjTdVtppqY30ylQA=;
	b=0hhuRdfPpFGtfq0RQPsKNAafQcwNvM97gtWXwnVGJjyQiF6gPh8tbU8x6+HOJ+r2zV
	5QYFam6HqhDZdS9x+CyZmYAWVnz+oe3XYkRSc2B95cPRRxG6eNEqykg/Z6FUAPrf9j7G
	8NhTchegBLoN3uoZs1oByjXzUkIlV2ebW+3ugODLprbbPEv7/Y0euDm9AsgCeYEa6K8T
	eiznnj843/vHjeEec2Vg3w9GVrmJ8X71//skdNVNP82LU7DhsUwaJbWyKdGPcy+SNutS
	eUUy3oPQtXqftHC9j1+X6c21ujoQZQSFjeOMXKQpTFzwe6Q/7YwG3MrJ/8H+7dqzyccP
	Mm8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=3H47x0EyzbiTPL9VVUUap13T8KLNjTdVtppqY30ylQA=;
	b=qF+DW0Ef0fiLjSd6yau7fx7CnrA6bqxVnorLI2iRa5fn26uXKOUiLbE/VyHHBuxsgt
	DMbg1BfcA5l86YC2CKmm9jaLTAH4khtiHMXmD53shiM+rsETbmtNLBSmps9ifiygKiAR
	X67tUkO727R8f9HQh/lpOZmkDezm+6AzYNCvPsKpX+GK6GYzBHPozA/UPoXkrlbT9m8Q
	Jv0ac0IUlbRT6jPlrX7xhRYnldHDNbx+PQZS7/WjfM3nE7DZTLqD2qJWCAs7NjjqSOhD
	7jQWDqoywrt3lCk3gR4OCQIBXUyR88/FoSihZjSNxC9D3+sEuqKr+Hp0WSr+jte4+g8H
	Isrw==
X-Gm-Message-State: APjAAAXMvq1kDZONd/KsJDMNbr6dgtxRCsKrUbUZq4TpkqbokDvKqxwS
	mQR5aFhl2WgSEy91jiRknevWJey4Pc5XyZzfNmlu2FxxlbU=
X-Google-Smtp-Source: APXvYqzU1v+S/LNUmv1VMpyxYxsomhxNs9kqS7+GHL9vS8fPCLH3ZLAuFTzrUxIoKz3YIdymi7r+LQmm/Nsy4mso6QQ=
X-Received: by 2002:a24:4614:: with SMTP id j20mr17912326itb.72.1557172744905; 
	Mon, 06 May 2019 12:59:04 -0700 (PDT)
MIME-Version: 1.0
References: <CAFbqK8kGy1RuMOBMsqRRiOjX-eVYfru7WKyV27p+MqNpBAxWZQ@mail.gmail.com>
	<cb630a6f-4fcf-435e-c277-dae749661ba1@physik.fu-berlin.de>
	<CAFbqK8moaFr3v=TO+Wa62=7EHz0mx6DNDAdrMC9brMKrtRFYXg@mail.gmail.com>
In-Reply-To: <CAFbqK8moaFr3v=TO+Wa62=7EHz0mx6DNDAdrMC9brMKrtRFYXg@mail.gmail.com>
From: Neil MacLeod <neil@nmacleod.com>
Date: Mon, 6 May 2019 20:58:49 +0100
Message-ID: <CAFbqK8=j9VAJBysHQyrHSq3mpOCgYbEeNOmFdhSx2eEVzxNCCw@mail.gmail.com>
Subject: Re: gcc9.1 and f2fs
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::143
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 06 May 2019 19:59:08 -0000

Hi Adrian

With your patch, grub now fails to build as follows:

fs/f2fs.c: In function 'grub_f2fs_get_block':
fs/f2fs.c:864:43: error: 'offset' may be used uninitialized in this
function [-Werror=maybe-uninitialized]
  864 |     return grub_le_to_cpu32 (inode->i_addr[offset[0]]);
      |                                           ^
cc1: all warnings being treated as errors
make[4]: *** [Makefile:33773: fs/f2fs_module-f2fs.o] Error 1

This is the last 1000 lines of the build log with your patch applied:
http://ix.io/1IfE

And this is the f2fs.c used for the compilation (it includes your
patch): http://ix.io/1IfC

Many thanks
Neil

On Mon, 6 May 2019 at 19:19, Neil MacLeod <neil@nmacleod.com> wrote:
>
> Thanks Adrian - testing with your patch now, will be another hour or
> so until the build is complete (cross-compiling environment with own
> toolchain etc.)
>
> Just a correction, I'm testing with
> 4dd4ceec023111a4ccf69f8de6fa0885c6847a35 (current HEAD) - looks like I
> cut & pasted a rev from a different repo in my original post!
>
> Regards
> Neil
>
> On Mon, 6 May 2019 at 18:59, John Paul Adrian Glaubitz
> <glaubitz@physik.fu-berlin.de> wrote:
> >
> > On 5/6/19 7:15 PM, Neil MacLeod wrote:
> > > Does anyone have a patch?
> >
> > Try the attached patch.
> >
> > Adrian
> >
> > --
> >  .''`.  John Paul Adrian Glaubitz
> > : :' :  Debian Developer - glaubitz@debian.org
> > `. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
> >   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

