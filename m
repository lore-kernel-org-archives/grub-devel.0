Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjDvW-0006bh-Di
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 11:08:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjDvU-0006ZG-Tz
	for grub-devel@gnu.org; Thu, 03 Sep 2009 11:08:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjDvQ-0006ST-Ab
	for grub-devel@gnu.org; Thu, 03 Sep 2009 11:08:40 -0400
Received: from [199.232.76.173] (port=36516 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjDvQ-0006SH-4p
	for grub-devel@gnu.org; Thu, 03 Sep 2009 11:08:36 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:64663)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MjDvP-0005zY-Ho
	for grub-devel@gnu.org; Thu, 03 Sep 2009 11:08:35 -0400
Received: by bwz20 with SMTP id 20so879563bwz.42
	for <grub-devel@gnu.org>; Thu, 03 Sep 2009 08:08:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Z+xbzvp3swUwHPyUJclPIOg0tzCBqdQK22Cg1SlSTW0=;
	b=H6vbYQHgIOgQkLprmaaZ6iU4nkMZ99r3mJ255gPMJcINMPZ9aTk0GnNiS/IOVqE1nJ
	FNr1xJn1OffOZwT+2QLDnTds9rAbfcPKjNGOHD2PzwxPjbpb6BXyFZ+l5CpHYIE8FDd9
	88KUtxpKw+TuCVdQBRFWxv2/qo3mLA8lqpkI0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=FAvk/VdBGSf2bEiMqM08huL9Kh8WPkh0IfAUPOcuygKtBxzhaARpCSD57I5Gu3emfr
	uvQj1THy8/Q3pLszxY61jXUg2L7MaKFzMgSAgQl0hNYN8uVNN3lFK6YxEQ4C4yAV/eI4
	XyyDCmx7iA/IBbsdwtUdYPFfXU3EolDzxIGNc=
MIME-Version: 1.0
Received: by 10.204.154.142 with SMTP id o14mr7917524bkw.125.1251990514479; 
	Thu, 03 Sep 2009 08:08:34 -0700 (PDT)
In-Reply-To: <20090901.152618.221299341.davem@davemloft.net>
References: <d7ead6de0909010642yd2e4a96r565ce5328d65b078@mail.gmail.com>
	<ca0f59980909010843w2bf56745j138f479732b1f721@mail.gmail.com>
	<69BDFFD8-BF4F-4BFD-AE3C-A0C9A1A90A49@zetam.org>
	<20090901.152618.221299341.davem@davemloft.net>
Date: Thu, 3 Sep 2009 17:08:34 +0200
Message-ID: <d7ead6de0909030808y6088bbafx3223925814d1d8af@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Eliminate NESTED_ATTR_FUNC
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
X-List-Received-Date: Thu, 03 Sep 2009 15:08:41 -0000

On Wed, Sep 2, 2009 at 12:26 AM, David Miller<davem@davemloft.net> wrote:
> From: Yves Blusseau <blusseau@zetam.org>
> Date: Tue, 1 Sep 2009 21:30:01 +0200
>
>>
>> Le 1 sept. 09 =E0 17:43, Bean a =E9crit :
>>
>>> IMO, if we are to tackle the NESTED_FUNC_ATTR issue, we should do it
>>> properly by removing nested function, this also has other advantages,
>>> like allowing to run tools on systems like OSX that doesn't allow to
>>> execute code in stack by default.
>>
>> Agree with Bean, it's the last "issue" that made that we can't run
>> tool on OSX directly.
>
> I agree too, fixing the root issue would be a much better
> cure for this rather than alienating everyone who happens
> to be using older tools on their computer.
>
I can't agree with designating nested functions as root issue. Imagine
tomorrow we discover a bug in "for" loop compiling. This wouldn't be a
reason to replace all "for"s with "while"s. The root issue is compiler
bug and it should be fixed
The root issue is a compil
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


