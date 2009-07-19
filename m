Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSb3c-0004hM-NR
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 14:24:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSb3a-0004gx-08
	for grub-devel@gnu.org; Sun, 19 Jul 2009 14:24:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSb3V-0004gl-8W
	for grub-devel@gnu.org; Sun, 19 Jul 2009 14:24:17 -0400
Received: from [199.232.76.173] (port=46070 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSb3V-0004gi-4k
	for grub-devel@gnu.org; Sun, 19 Jul 2009 14:24:13 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:42900)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSb3U-00033F-2N
	for grub-devel@gnu.org; Sun, 19 Jul 2009 14:24:12 -0400
Received: by fxm12 with SMTP id 12so150865fxm.42
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 11:24:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ouveVytgHEwkUmzOm7gMVUur6RlUgQjJjzUm/I1WCk8=;
	b=Y52YDmAGs3GxyxuYto/b/GUsJEde5MTRnJ3l1+MiKnoPj/ZqZg0d0gAsGJS30CZgYH
	CJ1sjTL1e3kZ0wlUdxxtmdA21tQ0EvqPNgzP78o7HwfOhxjdnIAi09Rs9rH6ayZ8NSMC
	EffPVhk0JmIRsWS5g/U8ds8aXYWeohSNYiJgo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=XIWA9m5LEpJm4zCqfciih6mf5d9i1AYVL86RolJWbfeRVd4vDCdOYzIASqRdn+jlt+
	XEy08W9ENER2uUY8bfRn8UiSvHOLTQvQRccbaMVHQVA+FpQsdo336+N2DmjhCknYwKL5
	Qs/y6gtpz6jlG0Upjpjtnkv5LjCEZH9tsx0Y8=
MIME-Version: 1.0
Received: by 10.204.51.210 with SMTP id e18mr3455495bkg.69.1248027851016; Sun, 
	19 Jul 2009 11:24:11 -0700 (PDT)
In-Reply-To: <1248025527.2519.8.camel@mj>
References: <20090715234038.31016.40532.stgit@mj.roinet.com>
	<20090715234045.31016.49690.stgit@mj.roinet.com>
	<d7ead6de0907160924i4ed9f791q2905353794368de3@mail.gmail.com>
	<20090718181821.GC8867@thorin> <1248025527.2519.8.camel@mj>
Date: Sun, 19 Jul 2009 20:24:10 +0200
Message-ID: <d7ead6de0907191124r62be7c7dp68b8adb7ace9e9e5@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 2/2] Disable lzo compression, lzma is doing its job just 
	fine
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
X-List-Received-Date: Sun, 19 Jul 2009 18:24:18 -0000

> There then there is an issue of user choice. =A0I think we are offering
> too many choices without explaining what's behind it.
>
> I could say lzo is "old and proven" and lzma is "new and more
> effective", but since lzo is disabled by default and there are no
> complaints about it, keeping lzo becomes pointless.
lzo is faster than lzma but I did a small count and seen that
decompression time is around 10 ms on 31 KiB image on slow computer.
Difference of few ms doesn't pay off
>
> I don't think we are going to see compression much more effecting than
> lzma to justify keeping the infrastructure for more than one compression
> algorithm.
Now I agree with you. No further oppositions from me
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


