Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdiAg-0005R0-Iz
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 06:13:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdiAd-0005Og-Ku
	for grub-devel@gnu.org; Wed, 19 Aug 2009 06:13:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdiAY-0005Mx-N2
	for grub-devel@gnu.org; Wed, 19 Aug 2009 06:13:31 -0400
Received: from [199.232.76.173] (port=47423 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdiAY-0005Mq-DB
	for grub-devel@gnu.org; Wed, 19 Aug 2009 06:13:26 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:52939)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdiAY-0007iO-4Y
	for grub-devel@gnu.org; Wed, 19 Aug 2009 06:13:26 -0400
Received: by fxm26 with SMTP id 26so3321479fxm.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 03:13:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=AqlEpWgw8ynRiZa9msUjfk0tNZAL6Bn2RZ82TP5yKUg=;
	b=jc13uPt19hLyL4WRjvgZBQnQWTbs9Jx2i7JbfqmhmteSr/IR6WVgV7Z36ovNsJhShn
	1SV6YqY8O5St4D69AzDUarjP9Fmb7IdZQizVQ6ruct9G7q/L6dZWVTj75U/Vdu4S74ui
	9/5zyHfZd7svEqwJ0v4njztw9EcMq3Qth54qU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Qe/dFjXj080C8zkuHr+Vu0WmEUO0X0q1mWby0Wo0B3vczZhRYhP6YPA5NE+mWyo1pE
	BWT6ZFUyrLE9UOXqxNTQlOpTvr4Po0YonQmNjyQGPgdXRjFi1sjiBNxhnyLszwToFBlH
	vXdwE1qC4dN9deJtxXsNtKHJ95+mBtxQgst9U=
MIME-Version: 1.0
Received: by 10.204.7.220 with SMTP id e28mr4797311bke.210.1250676803969; Wed, 
	19 Aug 2009 03:13:23 -0700 (PDT)
In-Reply-To: <a5d587fb0908190258j464d033t13791cdd5afa3847@mail.gmail.com>
References: <ca0f59980908190205w3dbbe42eva9a13c6836663a8b@mail.gmail.com>
	<d7ead6de0908190245p111497d3j4edb5e108ffbb01f@mail.gmail.com>
	<a5d587fb0908190258j464d033t13791cdd5afa3847@mail.gmail.com>
Date: Wed, 19 Aug 2009 12:13:23 +0200
Message-ID: <d7ead6de0908190313n192b368dlc20f5e8fcf61b846@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Redesign of the menu system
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
X-List-Received-Date: Wed, 19 Aug 2009 10:13:32 -0000

>> To have level or tree-like model you can use '.' as a name separator
>> it will make the system uniform with current FreeBSD booting.
>
> XML/CSS is not the easiest format to work with but a bunch of
> variables which represent a tree is not nice either.
>
> However, apt has settings format that allows to specify variables both
> separately and as trees (using {} nested blocks).
>
Do you mean sth like
set root {
  branch {
     value = key;
  }
}
?
This would effectively promote 'set' to a keyword of grub-sh scripting
language but I'm ok with this.
>
> Thanks
>
> Michal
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


