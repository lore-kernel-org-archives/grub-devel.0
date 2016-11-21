Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c8x7c-0000fV-5I
	for mharc-grub-devel@gnu.org; Mon, 21 Nov 2016 17:31:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49531)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1c8x7Y-0000dI-77
	for grub-devel@gnu.org; Mon, 21 Nov 2016 17:31:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1c8x7X-0005MV-CJ
	for grub-devel@gnu.org; Mon, 21 Nov 2016 17:31:28 -0500
Received: from mail-qk0-x231.google.com ([2607:f8b0:400d:c09::231]:35029)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ignat@cloudflare.com>)
	id 1c8x7X-0005MG-7x
	for grub-devel@gnu.org; Mon, 21 Nov 2016 17:31:27 -0500
Received: by mail-qk0-x231.google.com with SMTP id n204so371641286qke.2
	for <grub-devel@gnu.org>; Mon, 21 Nov 2016 14:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=vNTEiSaoa7KUiJ1BCMhrGEX8Xobcr00i0Qq6sgl/0NU=;
	b=CF/e/wccOICLCj05UfO72KZ4lnOnlZRFsn1V+mlWqfi1Pdh/KZ1Q8guj2nRqK+4anx
	AAsQANCgIgrbwxg2zXHzyMqQZrMH5t5QzsgWAYwtuBIZfLjOmwVRtIufET9WQ8OddTF3
	LbI4I87ODzk04Q85uG5sj07FuieYTuyodg2eI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=vNTEiSaoa7KUiJ1BCMhrGEX8Xobcr00i0Qq6sgl/0NU=;
	b=OUXQ4vOmbdnX8ZWi02KpGGJV4aecED3rwDlw7uK7mE0t8SxEcLvWTYEs9zWO3Ht+GK
	VtYjeqws+3E6MEAVfG11Pa0ebiv+XkgM94bDZBIBLCtUzrQecKTz5iTQ+tsZb7tUuR0r
	CVNT9iFhEoXmUHmghC7e23AK+FUXzV+z9cVejjh9F6S6u42U47LntpygMrIZrgR/33NL
	5WkpAqL1pfEc/p4tPIE//P58r0rGc8kb3JgjsaumpKfoc5FEsaeY6SeQdTripEy9MrWP
	p3TPKe1+1JzjArcxJhpzKN0TKvx6Qwe9zT4CznhgCJA9HoMM0b5Z8530/uhPKRxtQ6rE
	dzAw==
X-Gm-Message-State: AKaTC027KOOIfyv3ilpLmgIVppiJL5VT3iHgSrmKkLRtehH4ZAd9WYSk417gH2G/RZyi2XDB8qPTpKisZ2sQ8atz
X-Received: by 10.55.140.132 with SMTP id o126mr21310353qkd.227.1479767486670; 
	Mon, 21 Nov 2016 14:31:26 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.49.97 with HTTP; Mon, 21 Nov 2016 14:31:26 -0800 (PST)
In-Reply-To: <CADtfRCWc2tVTHn3_MRZUkCzP-AkzYij=wuQ=VikJk3JdNoC0HQ@mail.gmail.com>
References: <1479470408-33746-1-git-send-email-ignat@cloudflare.com>
	<20161121144556.GC22877@router-fw-old.local.net-space.pl>
	<CADtfRCWc2tVTHn3_MRZUkCzP-AkzYij=wuQ=VikJk3JdNoC0HQ@mail.gmail.com>
From: Ignat Korchagin <ignat@cloudflare.com>
Date: Mon, 21 Nov 2016 23:31:26 +0100
Message-ID: <CALrw=nFoW59MfsVzx9yJqHqTVNO0JhbuT=h7qG+mzOsk_=PhvA@mail.gmail.com>
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
	(repost)
To: Jon McCune <jonmccune@google.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Andrey Borzenkov <arvidjaar@gmail.com>, Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 21 Nov 2016 22:31:29 -0000

On Mon, Nov 21, 2016 at 6:56 PM, Jon McCune <jonmccune@google.com> wrote:
> On Mon, Nov 21, 2016 at 6:45 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
>>
>> On Fri, Nov 18, 2016 at 12:00:08PM +0000, Ignat Korchagin wrote:
>> > Reposting this, as requested by Daniel and rebasing on current tree.
>> >
>> > Currently GRUB2 verify logic searches PGP keyid only in unhashed
>> > subpackets of PGP signature packet. As a result, signatures generated with
>> > GoLang openpgp package (https://godoc.org/golang.org/x/crypto/openpgp) could
>> > not be verified, because this package puts keyid in hashed subpackets and
>> > GRUB code never initializes the keyid variable, therefore is not able to
>> > find "verification key" with id 0x0.
>
>
> I think it would be wise to include a brief argument citing the OpenPGP RFC
> that this change is compliant. Compatibility with an existing implementation
> is valuable, but let's make sure the appropriate code is being changed. (I
> haven't looked carefully myself.)
>
> Thanks,
> -Jon
>
>

This change is compliant with RFC 4880. According to p 5.2.3 only
"Signature Creation Time" subpacket "MUST be present in the hashed
area". All other subpacket types may be present either in hashed or
unhashed areas. Currently, GRUB assumes, that the "Issuer" subpacket
is in unhashed area (by default put there by gpg tool), but other PGP
implementations like (https://godoc.org/golang.org/x/crypto/openpgp)
may put it in the hashed area.

