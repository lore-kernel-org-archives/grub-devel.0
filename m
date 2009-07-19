Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MScvW-0007Rb-SB
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 16:24:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MScvV-0007Qz-Kp
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:24:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MScvS-0007Pk-1t
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:24:05 -0400
Received: from [199.232.76.173] (port=49631 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MScvR-0007Pg-Qe
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:24:01 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:52037)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MScvR-0003QI-Dz
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:24:01 -0400
Received: by bwz19 with SMTP id 19so2044738bwz.42
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 13:23:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=F5Hm3hGF4ppc9IwD6f+vQ4La50kNxhpblvZy/uaoeJA=;
	b=eEdczYDZQiT8jOpfaXFEvgNQmi8ixbJClbw8EZsWnN17XqEgO0eJMCpCUK/uxmTTX3
	iHPMx9m4ebSxWTxP8Qne41oNqBhvS6+EE6Q1yKV9ChT3fW/tWz0gCmk4WYJ9XzA2wKPM
	P+j1s8mF8k9TkroQYe77Mo55KAU5Fn4zh4Kqk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=JnRKNvM0drDB2+ey3i9UGaFh8USAZcLPRVoBqJzLB3DKZ4JpumvgO8MkWNlT5FBUAU
	PfdV8zoWbRwx+EQdEv9TfgXXqnzmWOaYzgsfvp6fBkzkTmHRFIw9hIYx7I0LANeDfDzM
	IAejNboxXyuPRLgJitGvvql1sx4NuhIA2twUI=
MIME-Version: 1.0
Received: by 10.204.65.1 with SMTP id g1mr3593705bki.57.1248035037984; Sun, 19 
	Jul 2009 13:23:57 -0700 (PDT)
In-Reply-To: <1248033367.2519.11.camel@mj>
References: <d7ead6de0907171230m2c196f1bh6d28013547d1f974@mail.gmail.com>
	<d7ead6de0907171535q12e3e542m47ac33ea59dadf67@mail.gmail.com>
	<20090719011129.nnkkuesb4cwwwoos-cebfxv@webmail.spamcop.net>
	<d7ead6de0907190620ia3933c7mcf23418ee776a3fd@mail.gmail.com>
	<d7ead6de0907190834o6a4ede59m3d1eae6ba490b688@mail.gmail.com>
	<1248033367.2519.11.camel@mj>
Date: Sun, 19 Jul 2009 22:23:57 +0200
Message-ID: <d7ead6de0907191323o7d2e8c0aidd75cad779d9af2a@mail.gmail.com>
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
X-List-Received-Date: Sun, 19 Jul 2009 20:24:06 -0000

On Sun, Jul 19, 2009 at 9:56 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Sun, 2009-07-19 at 17:34 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> >> It's better to split fixes from the new features.
>> Attached patches
>> >>
>> >> I don't have afs images around. =A0It would be great if you test all =
new
>> >> functionality with valgrind. =A0It's very good at finding mistakes in=
 the
>> >> code.
>> >>
>> > I will do. I use the publically-available image from
>> > http://web.syllable.org/pages/get-Syllable.html#emulate
>
> I could not use those images directly, but I installed Syllable on a
> virtual hard drive under qemu.
Sorry, I'm so accustomed to convert vmware image to raw images before
mounting them or using grub-fstest. To do so use:
> qemu-img convert image.vmdk image.img
>=A0I could successfully read the image with
> the patches. =A0I tried grub-fstest under valgrind, and it was fine.
Yes, I did it too and valgrind only issued some warnings about my -O3
libraries and found a memory leak caused by pc_partition_map_parse.
This function anyway will be removed with my nested partition patch
(BTW I rediffed and resent it and it works fine here (plain and bsd
configurations). Tomorrow I'll test it with opensolaris).
>
> Thanks for the patches!
>
You're welcome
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


