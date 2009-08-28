Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh4zb-0007Vj-Qc
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 13:12:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh4zZ-0007Su-H1
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:12:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh4zU-0007Mp-Pg
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:12:01 -0400
Received: from [199.232.76.173] (port=45488 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh4zU-0007Mj-HR
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:11:56 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:34061)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh4zU-00074u-6Q
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:11:56 -0400
Received: by fxm26 with SMTP id 26so2055677fxm.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 10:11:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=JT+ssvDpoeoGpTmFEF3RgIjkI4ziSyrO9N486Yc8qHY=;
	b=Wcx1d+IcGAvi51HKqA47qCI9qrWjp+3aaeZBTIPDjnJKy2kKxTRYIv5po9tLJpHqbj
	W7AhsDzfBHAUSM2y3+1E3oLQlpT7seUL/0d0m8oKlc2G5nwfnnbZ01oyopk84wudO4MA
	CZW+D28t+f79WCWIBUbmLfLBFGD9mpWBmpmQQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=PckAo5uxYzbSAgoBZWHuXEDll/CoCrs8q9N4a86ifsbCCQPRVqfOcnofH+TUV/HE3r
	WGZy5WAC825M+CS0KzYRlgc8vtQD/QrJGzPViVcGUNAatSs+shkDiO7llldJ3jlKqJAa
	dXtirmr710Pu+mb59rW6HH5GnuzI5LhLB+Qhk=
MIME-Version: 1.0
Received: by 10.204.26.134 with SMTP id e6mr1146116bkc.87.1251479515164; Fri, 
	28 Aug 2009 10:11:55 -0700 (PDT)
In-Reply-To: <20090826004036.GE25183@thorin>
References: <d7ead6de0908241348x53faa279kf2c4d9c51a13e35c@mail.gmail.com>
	<20090826004036.GE25183@thorin>
Date: Fri, 28 Aug 2009 19:11:55 +0200
Message-ID: <d7ead6de0908281011x6c7833a8oc16a20464826cff3@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bitmap scale support.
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
X-List-Received-Date: Fri, 28 Aug 2009 17:12:01 -0000

On Wed, Aug 26, 2009 at 2:40 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Mon, Aug 24, 2009 at 10:48:26PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> + =A0int dy;
>> + =A0for (dy =3D 0; dy < dh; dy++)
>> + =A0 =A0{
>> + =A0 =A0 =A0int dx;
>> + =A0 =A0 =A0for (dx =3D 0; dx < dw; dx++)
>> + =A0 =A0 =A0 =A0{
>> + =A0 =A0 =A0 =A0 =A0grub_uint8_t *dptr;
>> + =A0 =A0 =A0 =A0 =A0grub_uint8_t *sptr;
>> + =A0 =A0 =A0 =A0 =A0int sx;
>> + =A0 =A0 =A0 =A0 =A0int sy;
>> [...]
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_uint8_t f0y =3D (256 - v) * f0=
0 / 256 + v * f01 / 256;
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_uint8_t f1y =3D (256 - v) * f1=
0 / 256 + v * f11 / 256;
>
> This kind of variable names make the code too cryptic. =A0Please could yo=
u use
> more meaningful names?
>
I will look what I can do. I have to understand this part of code a
bit better first (it's Collin's work, I just rediffed it)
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


