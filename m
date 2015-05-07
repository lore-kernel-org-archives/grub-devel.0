Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YqNFK-0001VJ-H0
	for mharc-grub-devel@gnu.org; Thu, 07 May 2015 10:57:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50756)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YqNFI-0001UW-ED
	for grub-devel@gnu.org; Thu, 07 May 2015 10:57:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YqNFH-0000aT-Pt
	for grub-devel@gnu.org; Thu, 07 May 2015 10:57:52 -0400
Received: from mail-qk0-x22d.google.com ([2607:f8b0:400d:c09::22d]:34539)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YqNFH-0000ZW-KO
	for grub-devel@gnu.org; Thu, 07 May 2015 10:57:51 -0400
Received: by qkgx75 with SMTP id x75so29006874qkg.1
	for <grub-devel@gnu.org>; Thu, 07 May 2015 07:57:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=kpoR/luThm2xElKH4uWPKetwyQMU0f24xnsdPoftvkw=;
	b=ItgeNgrxybgjp8plqoR2xniBsxZSYZ5y50MLdGCgSnAoBnGRp5qWenVVv0yg/xH4Em
	qrEbXcWgdvWQe7iZPV7EyMG7hLYIFYemI3YsZWR4fNFlm5zHbAzkdQMAKEo/IFyt0fr5
	rxjQGs182BVrOCH19SDmR09qh+POnIb4B61IS68ak//cUadrPPawxgHgH20YKncoVe3h
	edfD55T07JHzsz9o4c+RcAA3W6u+hqu7CFhjAE9lt5kjTS7TDpgc9GMEi30ufpJtUNmM
	zxXg998YskIh5bskskypubA7sc47xqflVQE8l7y1InvP6m9mgK74IRiZGYM74pLVso8t
	1TdA==
MIME-Version: 1.0
X-Received: by 10.140.36.137 with SMTP id p9mr5615655qgp.16.1431010670980;
	Thu, 07 May 2015 07:57:50 -0700 (PDT)
Received: by 10.140.142.79 with HTTP; Thu, 7 May 2015 07:57:50 -0700 (PDT)
In-Reply-To: <554B7C02.3000605@gmail.com>
References: <1427185140-41120-1-git-send-email-jaegeuk@kernel.org>
	<20150403224908.GB25673@jaegeuk-mac02.mot.com>
	<20150502201545.1ac3fead@opensuse.site>
	<554B7C02.3000605@gmail.com>
Date: Thu, 7 May 2015 17:57:50 +0300
Message-ID: <CAA91j0X08mZ9aLzeeCiy8tNAqCx504EMxCFbLWZmM1Ojpr=2Ug@mail.gmail.com>
Subject: Re: [PATCH v2] F2FS support
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c09::22d
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 May 2015 14:57:53 -0000

On Thu, May 7, 2015 at 5:51 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>>   grub_uint8_t *addr;
>>
>>   byte =3D nr >> 3;
>> #ifdef WORDS_BIGENDIAN
> #ifdef GRUB_CPU_WORDS_BIGENDIAN actually

It is not needed at all. on-disk format is fixed and little endian.
Sorry for confusion.

