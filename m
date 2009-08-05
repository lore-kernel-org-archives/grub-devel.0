Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYe5A-0005qy-7g
	for mharc-grub-devel@gnu.org; Wed, 05 Aug 2009 06:50:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYe58-0005qW-9C
	for grub-devel@gnu.org; Wed, 05 Aug 2009 06:50:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYe52-0005g0-Ri
	for grub-devel@gnu.org; Wed, 05 Aug 2009 06:50:52 -0400
Received: from [199.232.76.173] (port=59648 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYe52-0005ff-IW
	for grub-devel@gnu.org; Wed, 05 Aug 2009 06:50:48 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:35806)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MYe52-0007WT-6c
	for grub-devel@gnu.org; Wed, 05 Aug 2009 06:50:48 -0400
Received: by fxm12 with SMTP id 12so2983378fxm.20
	for <grub-devel@gnu.org>; Wed, 05 Aug 2009 03:50:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=6wbIW1q48xrwzYXq9slus8+dVblCNXyG+tLGixvQNWc=;
	b=WIFvNFXOrR5cEiKw2KHDQFHbqqIW1DvUl89/YXOVICr70EYeXqSjJieL/mrxWK02Jl
	vBr4WO3qaP6DeRGcKk47Gw9ezrBSgnD8wMsOlNvHRAz68/LjZQzzL8zLDCqztQhgxbm3
	m+xv7XakrnshPfINezkc1QamyZx2GuBiIDCVY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=I5+Py6IWZDsCcro5d6/ku62awFQhqJgPZwbzqgLRmpGkrqflko1h9mae5KXWc2a8nd
	JXuJUNx7wnHuyrV1+Iemp+E2ANz2sLe2ypX9bPp+HpJV3ofiCsYw7E+3OjlDpIU/GLX3
	ILjVuEkyJJYzAo3RW2IctrueA0vQN3ISOivPU=
MIME-Version: 1.0
Received: by 10.204.60.212 with SMTP id q20mr738252bkh.200.1249469446421; Wed, 
	05 Aug 2009 03:50:46 -0700 (PDT)
In-Reply-To: <1249453109.3549.6.camel@fz.local>
References: <1248617131.25072.13.camel@fz.local>
	<20090728181234.GI32726@thorin> <1248857003.3729.0.camel@fz.local>
	<20090731160546.GF14675@thorin> <1249057611.3635.11.camel@fz.local>
	<20090804211955.GA16346@thorin> <1249453109.3549.6.camel@fz.local>
Date: Wed, 5 Aug 2009 12:50:46 +0200
Message-ID: <d7ead6de0908050350t6bb44689n570fe6a883e7829c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] use UUID to map system devices to grub devices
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
X-List-Received-Date: Wed, 05 Aug 2009 10:50:55 -0000

> Vladimir said FreeBSD doestn't support multipath.
Unless I mistyped I said exactly the opposite:
http://www.freebsd.org/cgi/man.cgi?query=geom_fox&apropos=0&sektion=0&manpath=FreeBSD+7.0-RELEASE&format=html
>
>
> --
> Felix Zielcke
> Proud Debian Maintainer
>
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


