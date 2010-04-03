Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NyAZm-0006rg-AM
	for mharc-grub-devel@gnu.org; Sat, 03 Apr 2010 17:08:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NyAZk-0006rb-Mw
	for grub-devel@gnu.org; Sat, 03 Apr 2010 17:08:16 -0400
Received: from [140.186.70.92] (port=47865 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NyAZi-0006rJ-Bw
	for grub-devel@gnu.org; Sat, 03 Apr 2010 17:08:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rout.mail@gmail.com>) id 1NyAZg-00058F-Ou
	for grub-devel@gnu.org; Sat, 03 Apr 2010 17:08:14 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:62151)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rout.mail@gmail.com>) id 1NyAZg-00058B-I2
	for grub-devel@gnu.org; Sat, 03 Apr 2010 17:08:12 -0400
Received: by fg-out-1718.google.com with SMTP id l26so781760fgb.12
	for <grub-devel@gnu.org>; Sat, 03 Apr 2010 14:08:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:received:message-id
	:subject:to:content-type:content-transfer-encoding;
	bh=7d5TxtTwGVAobO3gfhyZBGlM2qvNMm51nBECxkPjOng=;
	b=H6RXrs/KrftJuiKCU/tqbakNyFmZ2Erbx310/YRxO65Ow6HPIieCScy6+MQpeCNEBw
	mX0piNrUQOOEv/3bO/irZvuM/GMwB4MiiuR6dWSFTqQeKSUYcaEmn0573wDanH8qsKIi
	E6vSWVvaZdBf/Kyt4bLsZwLJtdl4bLz2w9Kkg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=ehVfJWtjPsQ649UjH60pjJDClQ/i7doVeE+j7MKBoPrSbhQS0cVCStOgbe8j1qfHU3
	eFArlr0JBtwQSuEhF4yclepX/xgD5ypiHiYcNjQ67mEhx4Pn//dQd6usPH5oyB88qjkw
	33mJI6Bhv7ILk7MvAAlLLHAf0uyNrmdB5uIwY=
MIME-Version: 1.0
Sender: rout.mail@gmail.com
Received: by 10.103.49.18 with HTTP; Sat, 3 Apr 2010 14:07:51 -0700 (PDT)
In-Reply-To: <4BB7AC4E.7090002@gmail.com>
References: <s2u46ebe57a1004031306l77b9aca0vaecb01cd151ebc4@mail.gmail.com> 
	<4BB7A38E.5040805@gmail.com>
	<m2i46ebe57a1004031342x3659c3edqcccc344fdb59e62d@mail.gmail.com>
	<4BB7AC4E.7090002@gmail.com>
From: =?UTF-8?Q?Bernon=2C_R=C3=A9mi?= <rout.mail+grub@gmail.com>
Date: Sat, 3 Apr 2010 23:07:51 +0200
X-Google-Sender-Auth: 90bed45110fdf778
Received: by 10.103.86.39 with SMTP id o39mr2041389mul.58.1270328891106; Sat, 
	03 Apr 2010 14:08:11 -0700 (PDT)
Message-ID: <s2u46ebe57a1004031407s2ae84e88o92ca0deb93f7f064@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub UEFI memory allocation patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 03 Apr 2010 21:08:16 -0000

That's fine. I suspected that this required a specific kernel
configuration, as you have confirmed. I will try again the newreloc
branch.
Thanks.

Regards,
R=C3=A9mi Bernon

2010/4/3 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Bernon wrote:
>> Actually, I've read the answer you made to someone who had the same
>> memory issue as I had, and I tried the newreloc branch, but it doesn't
>> even build when targeting efi platform. The "loader/i386/efi/linux.c"
>> file is missing in this branch.
>>
>>
> It was a mismerge. I've fixed it. Recently I was working on making this
> branch mergeable into experimental and for this it needed some
> restructure. I recommend trying r2130 of newreloc
>> I will look for explanation =C2=A0about this part of code, in the mailin=
g
>> list archives, however, as i said, the fix works fine for me.
> Even if it does it needs a special support from kernel and doesn't allow
> to handle e.g. FreeBSD so when it will be mergeable (probably next week)
> your fix will be obsolete
>> =C2=A0The only
>> error i have noticed, occurs on shutdown, and also occurs when i boot
>> using elilo.
>>
>> Regards,
>> R=C3=A9mi Bernon
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


