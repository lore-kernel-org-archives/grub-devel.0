Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfLpi-0002YP-A8
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 18:46:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfLpd-0002Si-Ok
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:46:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfLpX-0002Jl-NN
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:46:35 -0400
Received: from [199.232.76.173] (port=35739 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfLpX-0002Jb-JO
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:46:31 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:34413)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfLpX-00076w-4P
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:46:31 -0400
Received: by ewy7 with SMTP id 7so1972380ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 15:46:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=JevowAJUPMjzkM/LWQdLC6v+tbl5dp+IM2dYmJSpqB0=;
	b=wi4ytnHpaAoi3kQO9aZorDhtH03gqA6rYk6ZvGmgNOi6aB0RQ9JqtxdNLawiRTL7yI
	6c/kKPdOnm/0AKd5V5+Nirm26ZpI8HeoaRhTRIhzfw4U+Bdpo7EbTHpB+Whyw68QByW1
	h+5CJTYVcunhmlAEtdsjrzegkejdMrPIZSm44=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Zc6Or8yxZAY2F/PKAizqu4MxFQNqhFwL4GyuHLLvq6U1/EVhZb2VzuQM7vJJ6oc+yi
	P+77pbCRoAr3RljGtmvl1DkiY68EBNh0LY9orRbSMvw1SwgnUUU7uEjZuOuKZ4mMyC32
	foO+VyZR+9wjL+1ABb0Svqs9X3aFlEK3e2KNw=
MIME-Version: 1.0
Received: by 10.210.56.2 with SMTP id e2mr4352874eba.31.1251067589531; Sun, 23 
	Aug 2009 15:46:29 -0700 (PDT)
In-Reply-To: <20090812221431.GD11691@riva.ucam.org>
References: <20090812153520.GA11691@riva.ucam.org>
	<d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
	<20090812221431.GD11691@riva.ucam.org>
Date: Mon, 24 Aug 2009 00:46:29 +0200
Message-ID: <d7ead6de0908231546t75088e82v7d15df0feabf8705@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Sun, 23 Aug 2009 22:46:39 -0000

>> Constants are i386-pc specific. In particular left and right shift are
>> distinguished but not ctrl or alt. We should either distinguish them
>> all or none.
>
> The values I picked for the constants were convenient for i386-pc, but
> that's because it's the only architecture that currently needs an
> assembly implementation and it seemed to make sense to me to put the
> harder work of transforming values around into C code.
>
> I'm not sure what you mean by "distinguish" here though. I included
> constants for control and alt that are currently unused, which may
> actually have been a mistake since the original Red Hat patch to GRUB 1
> honoured those too in its hiddenmenu handling. Is that what you mean?
I mean that upper layer code knows whether it was left or right shift
but it doesn't know whether it was left or right alt.
>
>> Going to real mode to retrieve keyboard status is absolutely
>> unnecessary: same info is available in BDA. Perhaps our console driver
>> should switch to BDA altogether but I'm not sure that this will work
>> since grub2 disables interrupts (tests needed) but it definitly works
>> with keyboard status.
>
> OK, fair enough. The attached updated patch makes this change.
>
Why is it still asm? It can be done easily in C.
Actually here we have 2 extremes: nice code (C, transform to nice
flags (only one shift or 2 conrols and alts)) or small code (asm,
crude value). Where we choose the compromise is a question for
maintainer, not me.
Another possibility is to put this code outside of kernel altogether.
It saves bytes but may make approach ugly.

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


