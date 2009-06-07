Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDEOb-0005p3-N7
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 05:10:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDEOZ-0005lB-Ji
	for grub-devel@gnu.org; Sun, 07 Jun 2009 05:10:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDEOU-0005YM-HK
	for grub-devel@gnu.org; Sun, 07 Jun 2009 05:10:26 -0400
Received: from [199.232.76.173] (port=60828 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDEOU-0005Xu-Cd
	for grub-devel@gnu.org; Sun, 07 Jun 2009 05:10:22 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:45657)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MDEOT-0006sD-SF
	for grub-devel@gnu.org; Sun, 07 Jun 2009 05:10:22 -0400
Received: by fxm17 with SMTP id 17so123270fxm.42
	for <grub-devel@gnu.org>; Sun, 07 Jun 2009 02:10:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=FvtEsAxqLgp16ph9RBRdhjNapCWj7C9108Iv9oeDNgo=;
	b=PqIWah3xoaCafsJwbeyMg3T3uZj74v4v+dkDBFPPmHasONbw54Fu48L8juxx6POknY
	B0FU6sGcBQRz0llCj+PVYFUCMzsuYvAIGyTfJ5+Hnje1faSMdg67JeLh+ZREl5I+jsqf
	mv9gtn2Enr/CXTEynIA7RS1xYZgWDi32fgU7U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=VU+7cDO1D0u6ENY2zNQonF/uHO9sSO87idA8peVlDs3iATXB1mqCqdb5OGP3vsjk8a
	rwZafD+1tH1pgX3UPZIC8D4HUkCi8xuHknztDALVdKvk4N5FIDWiKeVUYq3jLBifbe0Z
	i+8KmhyVApvrugOa9srLuWiuPZitJKF1W3xgQ=
MIME-Version: 1.0
Received: by 10.204.58.9 with SMTP id e9mr5275708bkh.23.1244365820523; Sun, 07 
	Jun 2009 02:10:20 -0700 (PDT)
In-Reply-To: <1244341120.18630.29.camel@mj>
References: <98CCCF83-70FB-4EC3-A27C-D184D14AB95D@mandriva.org>
	<7A5F880B-2772-4E4F-AD16-BC861AACC216@mandriva.org>
	<d7ead6de0906010311i7163f9e7n3b5f0ba5d3d450e4@mail.gmail.com>
	<1244015775.2297.46.camel@akroma.ephaone.org>
	<d7ead6de0906030226p5b7683c3n49816dec95424624@mail.gmail.com>
	<1244026488.5031.2.camel@akroma.ephaone.org>
	<1244064185.20653.37.camel@mj>
	<1244229804.4857.154.camel@akroma.ephaone.org>
	<d7ead6de0906051246g59f61088ne9509073d9f30e95@mail.gmail.com>
	<1244341120.18630.29.camel@mj>
Date: Sun, 7 Jun 2009 11:10:20 +0200
Message-ID: <d7ead6de0906070210t1ecfc9f1o64b201df258c0940@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] support of hfsx ( case comparaison )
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
X-List-Received-Date: Sun, 07 Jun 2009 09:10:27 -0000

On Sun, Jun 7, 2009 at 4:18 AM, Pavel Roskin<proski@gnu.org> wrote:
>> =A0Improving
>> strcasecmp is possible and may even be compact. Even if unicode counts
>> a lot of alphabets only few are bicameral. AFAIK main ones are Latin,
>> Greek, Cyrillic and Armenian. I hope that in most cases the lowercase
>> conversion can be done with some simple arithmetic operations
>
> We are using grub_strcasecmp() on data in other encodings in some cases.
> I think short names on the FAT filesystem are never in UTF-8.
Normally not but fat code passes short filenames to grub without any
encoding conversion. In other words fat code assumes short filenames
are in utf8. A problem in both hfs and fat is that it uses local
encoding and at least in case of fat it's impossible to know which one
from filesystem alone. We would need something like mount option to
get this right. It could be sth like
hd0_0_codepage=3D437
>=A0Also,
> case comparison depends on the locale. =A0That's too much complexity for
> the code GRUB. =A0I would prefer the case comparison for hfsplus to be in
> the hfsplus module if we decide to implement it correctly.
I agree with you. I see no reason for users to have unicode characters
in kernel names. And so getting it right is too much work for an
almost zero benefit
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


