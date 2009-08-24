Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mfebc-0005ZH-4b
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 14:49:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfebZ-0005WA-Me
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:49:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfebW-0005Rh-32
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:49:21 -0400
Received: from [199.232.76.173] (port=54481 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfebV-0005RS-On
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:49:17 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:63918)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfebV-0002gs-BB
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:49:17 -0400
Received: by bwz22 with SMTP id 22so2153097bwz.42
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 11:49:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=UqHIo34ufCyH4k4pF+SxnDlQBED/WGhlVETgdAsCt6U=;
	b=kn85JOsF1eMhgmEFbhavkXEn8IvWQ1yT5SKFCd6qAa5iqJOuQiug+DlSApDtgo9i0B
	E4Q5tT9LgDj0+XR7bxKW3vA+wgJx9vewqj9CU0M3pgCl7vrXu4ZZDQl75EiLbdl2JAKe
	ZKU5sfamLcD68mDupZQXrdFtCuOhgInW2vmDc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=TwMRMSjlJTZ2cT7mq6v5u3++4lNJeIn4ZFTeQWfESESCbCRtqyM8eDqm6eJj5e/EI6
	eWwClG2epZtwCYTXopTYiDIT6g11JoW3K85oFxni7w5ts1bRM53sqUK6cbBhVPJrNVfQ
	4HCBKWqoWjknHRXHFtnf2YklVL9fRQsnr/wvY=
MIME-Version: 1.0
Received: by 10.204.18.145 with SMTP id w17mr291465bka.42.1251139755586; Mon, 
	24 Aug 2009 11:49:15 -0700 (PDT)
In-Reply-To: <4A92DE2B.9030604@isaac.cedarswampstudios.org>
References: <d7ead6de0908190454p48dc43fche73e968f8523e835@mail.gmail.com>
	<20090819153453.GG7859@thorin>
	<d7ead6de0908190838n635efb79hbfb4b3b45c410885@mail.gmail.com>
	<20090820162856.GE10903@thorin>
	<d7ead6de0908201356w28b393d2pd4982b09fa26289e@mail.gmail.com>
	<20090823103905.GE4130@thorin>
	<d7ead6de0908240435y14077305p93248c85264abdea@mail.gmail.com>
	<d7ead6de0908240505k22cc7d86r93e303bb6992b213@mail.gmail.com>
	<4A92DE2B.9030604@isaac.cedarswampstudios.org>
Date: Mon, 24 Aug 2009 20:49:15 +0200
Message-ID: <d7ead6de0908241149o127902b7mbd3111f63f595b9d@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] import multiboot1 specification in grub trunk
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
X-List-Received-Date: Mon, 24 Aug 2009 18:49:21 -0000

On Mon, Aug 24, 2009 at 8:38 PM, Isaac
Dupree<ml@isaac.cedarswampstudios.org> wrote:
> Vladimir 'phcoder' Serbinenko wrote:
>>>
>>> 8) COPYING contains GPLv2. fdl.texi isn't imported.
>>
>> I'm not a lawyer but following is my analysis
>> AFAICT only example kernel is under GPL (v2 to be precise) the rest is
>> either custom license, unclaimed copyright or non-copyrightable.
>> IMO multiboot specification should be FDL with cover text "Multiboot
>> specification"
>
> It's better IIRC not to have any cover texts or invariant sections if we
> have a choice.
I've checked and it revealed that I had false idea about cover texts.
ACtually the requirement I wanted to impose is that modified copies
can't have the title "Multiboot Specification". Sorry for using
incorrect idea.

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


