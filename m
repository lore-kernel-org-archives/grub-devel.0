Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfFBe-00040x-6z
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 11:40:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfFBc-0003ya-Dh
	for grub-devel@gnu.org; Sun, 23 Aug 2009 11:40:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfFBX-0003tF-Op
	for grub-devel@gnu.org; Sun, 23 Aug 2009 11:40:52 -0400
Received: from [199.232.76.173] (port=45899 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfFBX-0003so-HO
	for grub-devel@gnu.org; Sun, 23 Aug 2009 11:40:47 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:57608)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>)
	id 1MfFBT-0002Tj-RA; Sun, 23 Aug 2009 11:40:43 -0400
Received: by ewy7 with SMTP id 7so1801860ewy.31
	for <multiple recipients>; Sun, 23 Aug 2009 08:40:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=3PScNF+U8ad5SBLnECRk7OkZkBRIIzy25ZVgl2LCW68=;
	b=O2UMrhMaJU1dkRt7Xqk/SU5gOowJOuhRJnnf1DnI8E9q8B1OaUkuiHfEl/8/1p2A/z
	mShRGwcBE0ipC96cMmarKM7w2t3uVsvq+6PCDwFTYV9X8QrrSzIVlpnIv3QzUN6z8JrN
	luNfQUip4lQeW/A8Z8wJcKo46usZoc/0Npogo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=LOXN51quFQ2RPa9m9MuNOiVIW+WfnFkkcZTnzNIeAubPSzaiMvXa0H/9y9d1IluyeU
	IAXzBTGplyDd+vCAtlhX8sT0p6jkJTWhPBwRQWJdKgKTI5KdUwch9ge7zOKshrDGvGlp
	Rzj7mvBopKDwzd2Hq8p++xdtMXKzYmK8bl2CE=
MIME-Version: 1.0
Received: by 10.210.142.6 with SMTP id p6mr3718026ebd.69.1251042042727; Sun, 
	23 Aug 2009 08:40:42 -0700 (PDT)
In-Reply-To: <20090728175514.GE32726@thorin>
References: <1248454704.3510.67.camel@fz.local>
	<1248463471.3510.77.camel@fz.local> <20090725163636.GL12326@thorin>
	<d7ead6de0907250956j10e12acbl90c868c443bd6496@mail.gmail.com>
	<1248559576.11389.33.camel@mj>
	<d7ead6de0907251535v34e50f39w60149f89e3d1776b@mail.gmail.com>
	<d7ead6de0907251558ib6cce10x15111b9baac25a95@mail.gmail.com>
	<20090728175514.GE32726@thorin>
Date: Sun, 23 Aug 2009 17:40:42 +0200
Message-ID: <d7ead6de0908230840k7f0b21s541dcb67d81a5143@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Pavel Roskin <proski@gnu.org>
Subject: Re: [PATCH] fix an infinite loop with a corrupted pc partition table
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
X-List-Received-Date: Sun, 23 Aug 2009 15:40:52 -0000

On Tue, Jul 28, 2009 at 7:55 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sun, Jul 26, 2009 at 12:58:59AM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> + =A0 =A0 =A0/* This is our loop-detection algorithm. It works the follo=
wing way:
>> + =A0 =A0 =A0It saves last position which was a power of two. Then it co=
mpares the
>> + =A0 =A0 =A0saved value with a current one. This way it's guaranteed th=
at the loop
>> + =A0 =A0 =A0will be broken by at most third walk.
>> + =A0 =A0 =A0 */
>> + =A0 =A0 =A0if (lastaddr =3D=3D p.offset)
>> + =A0 =A0 return grub_error (GRUB_ERR_BAD_PART_TABLE, "loop detected");
>> +
>> + =A0 =A0 =A0labeln++;
>> + =A0 =A0 =A0if (labeln =3D=3D (lastlabeln << 1))
>> + =A0 =A0 {
>> + =A0 =A0 =A0 lastaddr =3D p.offset;
>> + =A0 =A0 =A0 lastlabeln <<=3D 1;
>> + =A0 =A0 }
>
> I would prefer something simpler, but if that's not possible, this is bet=
ter
> than hardcoding a number IMO.
>
> Unless Pavel has any objection, I think it's ok.
Any problems with this one?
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


