Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRT2A-0000By-4E
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 11:38:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRT27-00006D-QF
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:38:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRT22-0008Tn-R4
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:38:06 -0400
Received: from [199.232.76.173] (port=39346 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRT22-0008Tj-Lt
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:38:02 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:44756)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRT22-0006TP-8I
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:38:02 -0400
Received: by ewy17 with SMTP id 17so73789ewy.42
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 08:38:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=LN0JTIPjHpfAXhoirPUr9bmUpT3bKjs12JRmQ8iT9o4=;
	b=NzxBISbucyDAiDXpSB5YGF/YYwvgBNjnwcjSgt/uQiwolru4GGIrZM3ZKBcjNrXVCk
	scV0Keyu/4+PItfxu6mXwFBqWV5vK0gRCpa+n7bwSN6pIVHRcRRVzoMUgrvL89KBVYwD
	EYrOFbtmjXvW7sx9pkY3gvzG+yXF8pU2xoqSQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BmTVFQklf6NzU8h/LQB3KFJ5hrqG79f0duVlBTp5UvcjRphZMIQdpIh8xzHFOKb775
	Wp4WO17L2qseUYglLdoQ258of6KTsXAMJeSsZXko3qLHmN8qh4t4hU74gR+wfWS6IICn
	vnRjZD/l/I8ctbFFzf09sIstCdaXOqtnYIX/o=
MIME-Version: 1.0
Received: by 10.210.142.6 with SMTP id p6mr9815650ebd.76.1247758681330; Thu, 
	16 Jul 2009 08:38:01 -0700 (PDT)
In-Reply-To: <d7ead6de0906210534v1247d071n642af043cb0fdd79@mail.gmail.com>
References: <d7ead6de0906170627w731eeda4mfc938d493da231c@mail.gmail.com>
	<1245426366.2820.2.camel@mj> <20090621113829.GG27710@thorin>
	<d7ead6de0906210534v1247d071n642af043cb0fdd79@mail.gmail.com>
Date: Thu, 16 Jul 2009 17:38:01 +0200
Message-ID: <d7ead6de0907160838h7047c460se8bf863ea07fc62a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix building bug with --enable-grub-emu-usb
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
X-List-Received-Date: Thu, 16 Jul 2009 15:38:08 -0000

comitted

On Sun, Jun 21, 2009 at 2:34 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
>
>
>>
>> Anyway, given that grub-emu is a debugging/development tool, I'm not sur=
e
>> it's that useful to export those flags to autoconf. =A0We could just liv=
e
>> with #ifdefs in the code IMHO. =A0Distributors are going to ship whateve=
r we
>> choose as default for grub-emu anyway.
>
> Actually the problem isn't grub-emu. It's building system. This was just =
a
> revealer. Build system needs improvements and reorganisation. And we shou=
ld
> remove this bug too because it's one of the obstacles to e.g. declare all
> the=A0 filesystems as a variable in one place
>>
>> --
>> Robert Millan
>>
>> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when
>> (and
>> =A0how) you may access your data; but nobody's threatening your freedom:=
 we
>> =A0still allow you to remove your data and not access it at all."
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


