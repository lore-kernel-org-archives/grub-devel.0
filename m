Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXGHB-0000K1-1V
	for mharc-grub-devel@gnu.org; Sat, 01 Aug 2009 11:13:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXGH8-0000JL-Ty
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:13:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXGH4-0000Hi-1B
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:13:34 -0400
Received: from [199.232.76.173] (port=50284 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXGH3-0000Hf-Ho
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:13:29 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:34053)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MXGH3-0008HZ-5U
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:13:29 -0400
Received: by bwz22 with SMTP id 22so2178254bwz.42
	for <grub-devel@gnu.org>; Sat, 01 Aug 2009 08:13:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=uDlEhD3e3vco2t/I2NtINMCM66wObrd6D3TumfLnF5I=;
	b=d55yykeQkiSoVDE/eYzCR1M8aoCHYOvpz5qUfx27HOpRQdYt5AsKVQLwiDWwZ52WaB
	vgzP3tCkyom5RC7kvB844aFja/7HNUuBCiIon7WWiSSeEXiTl1vADwCdL4qCquJ9869D
	JJ0jSyMwvacsj90A7g+Y9IMtOz3Mjy6MCcRDU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ta+/5gRB0Uda7I/r2vZfhp1z1m5A0Av+tteLx/odqzw7Q1586pfbFr9PDnkM2Q4q90
	PrfVhLDcyVnCOggl1W+NVOXdHdegIdHVqm/SIkUVIjQpGi6Yb45TvgjGuQxTjlhynjrE
	LYsq3rH1otBRdiK6Ks2Yh7dW8cORzML8AeqhY=
MIME-Version: 1.0
Received: by 10.204.60.194 with SMTP id q2mr4649273bkh.150.1249139607818; Sat, 
	01 Aug 2009 08:13:27 -0700 (PDT)
In-Reply-To: <20090801150529.GD23133@thorin>
References: <d7ead6de0908010623v530b0796i40812926456ba996@mail.gmail.com>
	<20090801143415.GD22989@thorin>
	<d7ead6de0908010737x319a647eodb696abd6f6d56a@mail.gmail.com>
	<20090801150529.GD23133@thorin>
Date: Sat, 1 Aug 2009 17:13:27 +0200
Message-ID: <d7ead6de0908010813j6c39661i573f14aad16b3f56@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Don't pass filename in multiboot command line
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
X-List-Received-Date: Sat, 01 Aug 2009 15:13:35 -0000

On Sat, Aug 1, 2009 at 5:05 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sat, Aug 01, 2009 at 04:37:40PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> > I agree with this. =A0But please wait a few days to give everyone a ch=
ance
>> > to read it.
>> >
>> > Regarding the patch:
>> >
>> > There's a much simpler way to address this. =A0Just add something like=
:
>> >
>> > =A0cmdline_argv =3D argv + 1;
>> > =A0cmdline_argc =3D argc - 1;
>> >
>> > at the beginning, and then use cmdline_argv and cmdline_argc instead o=
f
>> > correcting the off-by-one every time.
>> Correcting the numbers is actually smaller part of the patch. The most
>> of it is to make empty commandlines to be handled correctly (this
>> couldn't happen previously)
>
> Either there's an extra argv member that is always present and we want
> to remove, or there's the possibility that the command-line is empty.
> AFAICS we can't have both problems.
>
No. Now we have an extra element that is always present and we want to
remove but when we remove command line can be empty and code must
handle it correctly.

> argv[0] corresponds to the filename, right? =A0In that case, it's not pos=
sible
> to run multiboot without argv[0] (or at least, we shouldn't allow it). =
=A0Then
> we can remove it unconditionally.
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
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


