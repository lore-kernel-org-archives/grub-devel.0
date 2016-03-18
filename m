Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agor5-0000ik-Je
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 03:29:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50782)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agor3-0000iP-Ca
	for grub-devel@gnu.org; Fri, 18 Mar 2016 03:29:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agor2-0000o4-MT
	for grub-devel@gnu.org; Fri, 18 Mar 2016 03:29:53 -0400
Received: from mail-ig0-x22b.google.com ([2607:f8b0:4001:c05::22b]:36760)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agor2-0000o0-HC
	for grub-devel@gnu.org; Fri, 18 Mar 2016 03:29:52 -0400
Received: by mail-ig0-x22b.google.com with SMTP id nk17so15487466igb.1
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 00:29:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=DnSV421nuVK9F4aBqESwzqqpQzPckOxGljKbG/3eHLs=;
	b=au3Ba6+P6m97hV1SvFGfJajOdOBYY1mapSm8YCxi3ZdfuQzlkZcbcT4ZDmXDjavYXn
	hkCx6Yi30eDh6L6vxVvuGMsifdbfMZtnHeU+GPyhEZ+IaRTrF7yfXONsntZ85eV1oTax
	0xwwnVzNy3ufQATYv3x0mykCKa1sdpvQd6kg//6YmLrvF95KbLWEQdsB84ybqOEF0xul
	QSmNg4XAhxqU5TCWpNxmiih+8vpCViV8y3UF+uK6VMY1zvzq0CkXEgKEkCvxmuVaPL+y
	zLF+dCe43CRMbbz7uxdFxjCUDDjK1JfU+f6L1ApgMGR/Bv4gcx3h+fdj9+lQB9RqvGKQ
	UhFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=DnSV421nuVK9F4aBqESwzqqpQzPckOxGljKbG/3eHLs=;
	b=cOjVhfATFTb+KgmacwlX8Uzl9lUUn2zKL4dc65wdIvCFSgzuE7/ZHs+wVjVOcuMOm3
	6vXRQpF9tUkYhmwpPurb3hFjJ+gBng2VtE/Dhp06vvrQ0Fa9HZMO4QL6Cdb5+ACPE+Aw
	08UrKuXF0DmA/ejSlNnuRSZzNv1dw25naMCs3koTYerlNa5Yf2IqhyGnacojBARwnU1z
	XFopH1xmRuXyGH7tEOF5tGU7Pl+KyzoA9/vQ4I1cecWFO9wF+pVpyIyyOy0IXq9/H4JG
	PkoQSsY/jrGnKkyTVPGEjYA8rv55YYEwUH21Gor/v+POHqrKepCiEcB61pPMhxZhwsEp
	mPHA==
X-Gm-Message-State: AD7BkJK9aNp9OM/zysLw4CgCnrWu9Uz5dzpBtJg1P/K7zSqbIvIYBZaLi7PKFpJ2e0hTREs53rtymEfzLJXXfQ==
MIME-Version: 1.0
X-Received: by 10.50.147.34 with SMTP id th2mr11494564igb.27.1458286191652;
	Fri, 18 Mar 2016 00:29:51 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Fri, 18 Mar 2016 00:29:51 -0700 (PDT)
Date: Fri, 18 Mar 2016 10:29:51 +0300
Message-ID: <CAA91j0UDbSvAcgdNGPw==cptWuQkhb63RtGB7v2mXbLpgy1aLQ@mail.gmail.com>
Subject: sparc64 network autoconfiguration
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 18 Mar 2016 07:29:54 -0000

Documentation says

On sparc64 GRUB is unable to determine which server it was booted from.

Could someone clarify what it means here? sparc64 is ieee1275 that
supports auto configuration for network boot - at least, it has code
to do it. So far the only platform where it is not possible seems to
be uboot (which is also missing from Platform limitations section).

