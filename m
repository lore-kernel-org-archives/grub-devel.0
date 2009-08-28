Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh3EP-0001Ye-K7
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 11:19:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh3EO-0001Xz-97
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:19:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh3EJ-0001Tu-L0
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:19:11 -0400
Received: from [199.232.76.173] (port=52814 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh3EJ-0001Tg-Du
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:19:07 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:65376)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh3EJ-0002kV-1O
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:19:07 -0400
Received: by bwz22 with SMTP id 22so1966506bwz.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 08:19:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Vla+tCUwL0h7U+pXYl6Z0zjBE9RxT24GVysjh50HKXE=;
	b=WSMDkl+ebFMlt0T7yriod8h2DdKWYkdnkwRxYXoFWLm9MnRX2u7r3b+u7ab3Iv2/Jf
	U7ajjBVI9urTwOHgieVwwXVUszvZc9AG9TvB2oHR1sSnWmCL9bp5N1z20Uj2AhQtLcgI
	uvKqghs4OoIHcHxtCz9CHO8dQLw0cGzk5vOnU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=VG7HlP/7ij84Zj4FR4DQFG2sSRJz8jb6O2LPeX9XFUQPSk7b2kzKO8qKWYq0k+eXCV
	Q9TuoFzfHQw7dT26mBY5gIIitFK5eOmbafYpriOYIPR/wShGnU/aJs+ZJ90XPH/3Orox
	RCTtpUEV26sblVYHGhop9+Bvk4lQjxHYDRY34=
MIME-Version: 1.0
Received: by 10.204.160.70 with SMTP id m6mr998481bkx.212.1251472745665; Fri, 
	28 Aug 2009 08:19:05 -0700 (PDT)
In-Reply-To: <20090621110527.GA27710@thorin>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
	<48f46e890906182308i67d33260w7e5c6ea71ab3c44c@mail.gmail.com>
	<d7ead6de0906190453y7e5754cdm32f1931495afc56a@mail.gmail.com>
	<20090621110527.GA27710@thorin>
Date: Fri, 28 Aug 2009 17:19:05 +0200
Message-ID: <d7ead6de0908280819j60d985c2l99d723e12689b296@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] bless command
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
X-List-Received-Date: Fri, 28 Aug 2009 15:19:12 -0000

On Sun, Jun 21, 2009 at 1:05 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Fri, Jun 19, 2009 at 01:53:18PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> On Fri, Jun 19, 2009 at 8:08 AM, Peter Cros <pxwpxw8@gmail.com> wrote:
>>
>> > Hi again,
>> >
>> > Could the hfspbless patch be updated and hopefully committted to provi=
de
>> > the hfspbless module as standard in grub2.
>> >
>> =A0Attached to this e-mail and on my personal git repository in branch b=
less
>> the rediff. I was thinking of adding ppc mac support but haven't done it=
 yet
>> I think we can incorporate apple intel support without the ppc counterpa=
rt
>> yet. Does anyone object?
>
> Hi!
>
> Please observe the usual hierrachy, i.e. ieee1275-specific stuff in a iee=
e1275/
> directory, same for powerpc-specific stuff, etc.
>
Actually it's not so platform-specific. It's just a value which stored
in fs in a bit different places and not something to do with the
platform itself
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


