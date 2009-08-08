Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZjFt-0001da-49
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 06:34:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZjFm-0001b0-AR
	for grub-devel@gnu.org; Sat, 08 Aug 2009 06:34:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZjFg-0001YR-HM
	for grub-devel@gnu.org; Sat, 08 Aug 2009 06:34:21 -0400
Received: from [199.232.76.173] (port=49127 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZjFg-0001YG-1v
	for grub-devel@gnu.org; Sat, 08 Aug 2009 06:34:16 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:61547)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MZjFe-000215-FL
	for grub-devel@gnu.org; Sat, 08 Aug 2009 06:34:14 -0400
Received: by fxm1 with SMTP id 1so1525004fxm.31
	for <grub-devel@gnu.org>; Sat, 08 Aug 2009 03:34:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=stqrBqYi321zEOiQip60MN8woPu4+qtx7ud5o9E0MGo=;
	b=eYK761blsVJ06Uo8jqfwnZAtv3I+oZvtz+1rXlWl6UIWqP/YGc0ml4KfGZaYbA7jFF
	cRcV5OBhYLGswNAMJLedP4fDHxFqMgA4KN5FPuQIdNSZRV0YU+IuepnYY8JpkZV1FeSQ
	GghWojkgXQvpGGl4szZ2eCTMXnI/5EjDTSXYw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=k2f23tRnH+WgvBXEeLPIl1V5kwynFeEXEajegGoMAzsNg/p7O5JuJdN2z3uXfOPilZ
	onxnEKcYIM0Lp7OIcazHeC28QbdonrT3w0gfNMN5WW1d4c6ZGowpSLAM3ly005cpJQ4t
	9snF1xn8e4DOFjYXTeq3dLlm7IF05ZAD4EWHc=
MIME-Version: 1.0
Received: by 10.204.70.196 with SMTP id e4mr4082628bkj.65.1249727652803; Sat, 
	08 Aug 2009 03:34:12 -0700 (PDT)
In-Reply-To: <20090808115706.4abe8c49@shiva.selfip.org>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
	<d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
	<5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
	<20090807113750.GL6695@thorin>
	<5277f7fa0908070457p4e417eb4ga09987f10f93f1cf@mail.gmail.com>
	<48f46e890908072025q53c652b1w649b96c6874fa1f4@mail.gmail.com>
	<20090808115706.4abe8c49@shiva.selfip.org>
Date: Sat, 8 Aug 2009 12:34:12 +0200
Message-ID: <d7ead6de0908080334y5efc5c1dm124abbdd6734aa2a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Sat, 08 Aug 2009 10:34:26 -0000

> I don't know if it is a coincident but your timing to share these info is directly connected with my problem.
> I am presently trying to collect some live iso in my usb stick and like to call those by grub2. gparted is one of them.
> I have in mind to use gparted iso but you have already mentioned that it can't be. Is there any other work around within grub to cope with these type of iso ?
It's not a question about grub but about initrd being or not being
able to loopmount. Ask gparted live guys to add this feature to their
scripts
>
> Thanks for sharing
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


