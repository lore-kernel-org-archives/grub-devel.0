Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWtWz-0002Oh-SC
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 10:56:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWtWx-0002NQ-Ch
	for grub-devel@gnu.org; Fri, 31 Jul 2009 10:56:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWtWs-0002K3-QL
	for grub-devel@gnu.org; Fri, 31 Jul 2009 10:56:23 -0400
Received: from [199.232.76.173] (port=33737 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWtWs-0002Jq-Ja
	for grub-devel@gnu.org; Fri, 31 Jul 2009 10:56:18 -0400
Received: from rv-out-0708.google.com ([209.85.198.248]:2039)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MWtWs-00019x-3s
	for grub-devel@gnu.org; Fri, 31 Jul 2009 10:56:18 -0400
Received: by rv-out-0708.google.com with SMTP id f25so979906rvb.6
	for <grub-devel@gnu.org>; Fri, 31 Jul 2009 07:56:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=E8T+/6ouuRK/9R5qOzmfnI7BHYxv+0NP//dHDjlOodw=;
	b=O7Uz+KxDtOtJ6Fh1HNDYs0bWyjQ2J7CyQGCwC+Ty6fLtPjAvIflfa5IA4YQrMNiEKm
	GEN9mXqVe+CVCaHF8Gx9xUjhiIWnXmcW2KXqY6YnKK84aPoP84q26WxDZjLNBe+4Dfm7
	nMDDLShbozhODPcB2W/OkY4Wv965/ODuAq4QY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rAJSgOimlFlJIe2dqrALmGllqxAdOUnxgL+p0OsQqHGjcoN2u0IMBZxctjgT8gwVTQ
	xvVQwTIJK226+L9tvEZRzfacKySLEg5fC/yeFez0E8m8yxvcBZTgY1OpSQ1xmfoHPyez
	avNf/EQifefnuVHyTYZVB7YZYU45CZn2e7SRo=
MIME-Version: 1.0
Received: by 10.141.5.14 with SMTP id h14mr2066300rvi.176.1249052176087; Fri, 
	31 Jul 2009 07:56:16 -0700 (PDT)
In-Reply-To: <1248700972.3597.12.camel@fz.local>
References: <ca0f59980907171117m77ee8bb9x2607a95359811fff@mail.gmail.com>
	<20090719000602.k42q2e5k5wo4o8oo-cebfxv@webmail.spamcop.net>
	<20090719004027.1xid5g640sww8wkg-cebfxv@webmail.spamcop.net>
	<ca0f59980907190204j228282fete7034df4618c1d04@mail.gmail.com>
	<1248122114.2907.55.camel@mj>
	<ca0f59980907251315w70f92395ha05bd8db70b6b20f@mail.gmail.com>
	<1248692370.3597.8.camel@fz.local> <1248700972.3597.12.camel@fz.local>
Date: Fri, 31 Jul 2009 22:56:16 +0800
Message-ID: <ca0f59980907310756v6d8dfed9k7a2a4788c82270c9@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] xfs bug fix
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
X-List-Received-Date: Fri, 31 Jul 2009 14:56:23 -0000

Hi,

Committed.

-- 
Bean


