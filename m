Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTfvB-000711-8r
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:48:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTfv9-00070J-8a
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:48:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTfv4-0006xu-KW
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:48:02 -0400
Received: from [199.232.76.173] (port=48612 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTfv4-0006xm-Cx
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:47:58 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:43515)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTfv3-00052I-Md
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:47:57 -0400
Received: by bwz23 with SMTP id 23so292141bwz.42
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 10:47:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=oCk6mpAZe4NMV9iFv/ClaZS2piIRlfDslG8FWbuJK/M=;
	b=hoyqOAqhOkVtx3Z6ieW5RuHFCJdpODsUkJiqUmodgfiY/wInNM0C0BWcmZR//+sMzk
	wMv5Z9Q/Do1ae/PIn7EYTVxrWfuuew2kYOtpEPAPvHIoddV814/sF2Md5IkyVLO/nYDh
	2qy1nZsVdyavpN4OSkV0U/Wlk2Exx4ZPHRqgE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=LnTqtDhVjdTaUjjT4On0qmrGO0mg8EtZ3Aw6YzIpNtzBoaWSspoAiwMkLnkz8NI04x
	tB1WTGv0XMYDmN8+HmTRYN6FVWA42RvndJD6Llnfyj9ziJ7dntt/OUQkkQm+JW/yhX77
	zkcy6QhY+S1Gab/rm+JhRBjbIlGi/d7eo0KoI=
MIME-Version: 1.0
Received: by 10.204.116.208 with SMTP id n16mr1081103bkq.96.1248284876562; 
	Wed, 22 Jul 2009 10:47:56 -0700 (PDT)
In-Reply-To: <20090722174000.GJ8706@thorin>
References: <d7ead6de0907210603k86cf85er4daefb95915e9f22@mail.gmail.com>
	<20090722174000.GJ8706@thorin>
Date: Wed, 22 Jul 2009 19:47:56 +0200
Message-ID: <d7ead6de0907221047g43df65e8j3b56adc1b3d5028f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] UUID support for UFS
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
X-List-Received-Date: Wed, 22 Jul 2009 17:48:03 -0000

On Wed, Jul 22, 2009 at 7:40 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Tue, Jul 21, 2009 at 03:03:34PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> + =A0grub_uint32_t uuidhi;
>> + =A0grub_uint32_t uuidlow;
>> [...]
>> + =A0 =A0 =A0grub_sprintf (*uuid, "%08lx%08lx",
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 (unsigned long) grub_le_to_cpu32 (data=
->sblock.uuidhi),
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 (unsigned long) grub_le_to_cpu32 (data=
->sblock.uuidlow));
>
> Is this really being interpreted as mixed endian by other programs?
>
Yes. It completely matches the ufsid used by FreeBSD. Actually uuidhi
seems to be creation timestamp and uuidlow just a random number but it
doesn't matter for GRUB.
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


