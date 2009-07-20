Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSpIm-00011A-Cz
	for mharc-grub-devel@gnu.org; Mon, 20 Jul 2009 05:36:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSpIj-0000ym-6L
	for grub-devel@gnu.org; Mon, 20 Jul 2009 05:36:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSpIe-0000ug-9c
	for grub-devel@gnu.org; Mon, 20 Jul 2009 05:36:52 -0400
Received: from [199.232.76.173] (port=46532 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSpId-0000uP-Hl
	for grub-devel@gnu.org; Mon, 20 Jul 2009 05:36:47 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:41793)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSpId-0001ID-41
	for grub-devel@gnu.org; Mon, 20 Jul 2009 05:36:47 -0400
Received: by fxm12 with SMTP id 12so30671fxm.42
	for <grub-devel@gnu.org>; Mon, 20 Jul 2009 02:36:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=hkktZyprI4IQ3RWBCF0GbV9nIvEHFkrXUVKH+zi+Hyo=;
	b=WqHM2GZZeRvorqUCnYOWkoHXr7z19cEdnrTrFs2Jc8FzG96QAfFNqPPjfEZLQ+d3A1
	MIemHR7uyU35kQf6/nXoyVJHmhXWZxukw1r4oYpf3UwPFPu/3UTFYXKlS5QyHgU6BU1D
	uFlBitnD4nUlycZ1IKVP9qiR1Rh584SL63a3o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=lDiA3sqMPTY7JkwIvaWKtb6HyxZLFkEwbU61PwNpvWB+otDTZ7WgE8fNAkQWU5AGgi
	mI0IFvHKpaD25iczJBYIAWcxaOO4tQXjxQxt4+4h2m+AIBlK22gWMud+z9BDmv/qCeYE
	T5uXPDLHfe7TgyraqbSHnjgoFMwmpeQs8zUKo=
MIME-Version: 1.0
Received: by 10.204.59.14 with SMTP id j14mr4177262bkh.39.1248082606193; Mon, 
	20 Jul 2009 02:36:46 -0700 (PDT)
In-Reply-To: <1248036456.2519.48.camel@mj>
References: <d7ead6de0907171230m2c196f1bh6d28013547d1f974@mail.gmail.com>
	<d7ead6de0907171535q12e3e542m47ac33ea59dadf67@mail.gmail.com>
	<20090719011129.nnkkuesb4cwwwoos-cebfxv@webmail.spamcop.net>
	<d7ead6de0907190620ia3933c7mcf23418ee776a3fd@mail.gmail.com>
	<d7ead6de0907190834o6a4ede59m3d1eae6ba490b688@mail.gmail.com>
	<1248033367.2519.11.camel@mj>
	<d7ead6de0907191323o7d2e8c0aidd75cad779d9af2a@mail.gmail.com>
	<1248035572.2519.34.camel@mj>
	<d7ead6de0907191340x2415c1cbi9c1e27522067c298@mail.gmail.com>
	<1248036456.2519.48.camel@mj>
Date: Mon, 20 Jul 2009 11:36:46 +0200
Message-ID: <d7ead6de0907200236x3780a6e4m8f0e1ad6946456c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] AFS fixes and improvements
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
X-List-Received-Date: Mon, 20 Jul 2009 09:36:53 -0000

On Sun, Jul 19, 2009 at 10:47 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Sun, 2009-07-19 at 22:40 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> > I prefer not to fix minor memory leaks by huge patches. =A0I have a pa=
tch,
>> > I just wanted to look at the possibility to use grub_kzalloc() and
>> > allocating data as part of the partition.
>> Well nested partition patch changes the way how partitions are handled
>> and fix for memory leak probably wouldn't stay long and will just
>> cause an unnecessary rediffing. I prefer to commit a big patch and
>> then look if memory leak remains and if it's the case fix the memory
>> leak
>
> I think we should release 1.97 first. =A0Sorry, I know that it's bad to
> sit on a pile of code, but in my opinion, the nested partition patch is
> too intrusive at this point.
>
For the release we prepared a lot of improvements for FreeBSD support.
Hopefully it will attract new FreeBSD users. Supporting nested
partitions required to abandon the syntax like (hd0,a) even if the
syntax (hd0,1,a) could be preserved. If we release 1.97 now without
nested partition patch it would be much more difficult in the future
to break the compatibility with (hd0,a) format. So I would prefer to
get nested partition patch in first before releasing 1.97
> I was planning a detailed review of that patch, but I didn't have a
> chance.
>
> --
> Regards,
> Pavel Roskin
>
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


