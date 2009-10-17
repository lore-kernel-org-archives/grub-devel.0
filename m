Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MzBtU-0007Gn-Dx
	for mharc-grub-devel@gnu.org; Sat, 17 Oct 2009 12:12:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MzBtS-0007GC-Mw
	for grub-devel@gnu.org; Sat, 17 Oct 2009 12:12:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MzBtO-0007FX-Bx
	for grub-devel@gnu.org; Sat, 17 Oct 2009 12:12:34 -0400
Received: from [199.232.76.173] (port=50790 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MzBtO-0007FU-3n
	for grub-devel@gnu.org; Sat, 17 Oct 2009 12:12:30 -0400
Received: from mail-fx0-f228.google.com ([209.85.220.228]:35629)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1MzBtN-0004DZ-Qa
	for grub-devel@gnu.org; Sat, 17 Oct 2009 12:12:29 -0400
Received: by fxm28 with SMTP id 28so3521133fxm.42
	for <grub-devel@gnu.org>; Sat, 17 Oct 2009 09:12:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=A2Oyy53FpaGz8mVHx4x6El0QmQKQZgnrlk0v1USOJ8I=;
	b=gmj214dPPKtkgk1OIQsdjSs+Ny2rEiqsLZcrcembdLSP4XqWfXWhioeqBH8CMQWOHD
	IlX8LRWD2O9i8+m3816l0FfMI7M7jxGRb+RVVuz1AtcHSv8AWLu5MRxZDam9hllBhZVH
	HMhhGqt2fHQ8TKAAYPwCHZiRdp8u7B0YjzMXg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=v/kY2v7rgxzMD7qet9mZcjSwbwr7IOBSb+4ifGDNolKmVOahmV4Rx7Ye6azaESYOHF
	lHO35DKa9GlSstPRKQisD3JUExOVKLzRB+p1/FRhTqgB0DwyTkjvnpXcjjHSipOo9OkI
	OxS1HuirSZgABWVYHhWKk4UZGQvTX+7vtwMA4=
MIME-Version: 1.0
Received: by 10.239.183.32 with SMTP id s32mr260811hbg.170.1255795948783; Sat, 
	17 Oct 2009 09:12:28 -0700 (PDT)
In-Reply-To: <4AD9B3FB.9000904@gmail.com>
References: <4AD87D15.7060408@gmail.com> <4AD8D305.5000806@gmail.com>
	<20091016205258.GA8496@thorin> <4AD8E0CF.9080509@gmail.com>
	<20091016215343.GA9378@thorin> <4AD8F11D.1030007@gmail.com>
	<20091017112545.GA3556@thorin> <4AD9ADE9.3020004@gmail.com>
	<20091017120013.GA4040@thorin> <4AD9B3FB.9000904@gmail.com>
Date: Sat, 17 Oct 2009 11:12:28 -0500
Message-ID: <2e59e6970910170912h332e1077n2fc26afb4bd64928@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Refuse to install on XFS destroying its superblock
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
X-List-Received-Date: Sat, 17 Oct 2009 16:12:34 -0000

On Sat, Oct 17, 2009 at 7:09 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Robert Millan wrote:
>> On Sat, Oct 17, 2009 at 01:43:37PM +0200, Vladimir 'phcoder' Serbinenko =
wrote:
>>
>>> Robert Millan wrote:
>>>
>>>> On Sat, Oct 17, 2009 at 12:18:05AM +0200, Vladimir 'phcoder' Serbinenk=
o wrote:
>>>>
>>>>
>>>>> =C2=A02009-10-16 =C2=A0Vladimir Serbinenko =C2=A0<phcoder@gmail.com>
>>>>>
>>>>> + =C2=A0* util/i386/pc/grub-setup.c (setup): Refuse to overwrite XFS =
superblock.
>>>>> + =C2=A0(options): New option --destroy-xfs.
>>>>> + =C2=A0(main): Handle --destroy-xfs.
>>>>>
>>>>>
>>>> I gave this some more thought, and I think this could be less ad-hoc. =
=C2=A0We're
>>>> treating XFS as if it were a "weird", unique thing just because it isn=
't biased
>>>> towards DOS-style boot like most filesystems are.
>>>>
>>>> Instead, I've done something more generic, using our standard filesyst=
em
>>>> probing engine which should be more reliable than a single memcmp.
>>>>
>>>>
>>>>
>>> The danger is that fs_probe may reject filesystem as valid just because
>>> it's newer than expected.
>>>
>>
>> What do you mean with "reject filesystem as valid"?
>>
>>
> Sorry for being unclear. I just meant that if some XFS structures are
> updated then our xfs driver won't recognise it as xfs


Then instead of blacklisting xfs, why not whitelist filesystems which
are known to have usable blocks for embedding (doesn't the number of
blocks vary with filesystem anyway?) and an override parameter
(--into-unrecognized-fs).

>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


