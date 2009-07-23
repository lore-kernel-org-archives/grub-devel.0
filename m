Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MU4KZ-0000FK-Bi
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 15:51:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MU4KX-0000EX-RV
	for grub-devel@gnu.org; Thu, 23 Jul 2009 15:51:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MU4KT-0000Ce-7e
	for grub-devel@gnu.org; Thu, 23 Jul 2009 15:51:53 -0400
Received: from [199.232.76.173] (port=33540 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MU4KT-0000CX-2k
	for grub-devel@gnu.org; Thu, 23 Jul 2009 15:51:49 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:42889)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MU4KS-0004FE-1s
	for grub-devel@gnu.org; Thu, 23 Jul 2009 15:51:48 -0400
Received: by fxm12 with SMTP id 12so356917fxm.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 12:51:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=TxhCv7t8Wa7u0I4qNWDQPCiX9hCpKWc30x26kujUWFY=;
	b=eD4DKXYnXeLJtWIVEqKYLL2oNTlvhxpHN3JJdW08CJMU4hN/TMiWTfwm1FGzIDOhvf
	K1exWjFOreOvT7N/Hr0d3F2qwror2riLNVfx2JmPmP7RjV1MoOA2b+32fDhBK1Sx2/84
	QDuXRzHmy39/yUdosFyLymERGK8Y4U4bSDXdo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=gT1IwiHi6iO8TulIfwdxTR10JH4Vh8WiIUQVQ/pjZCdnQLazFPxHZpQq6JWAwCW5tD
	7ASmL1n1ZpQ4orN8f6EM67b4m6zvTbQQeahTn1CoYmrTQm3kyXoTTPxY7gzzleCLD2GX
	9m2RKsIcag8c78qj2duSfpi4rekCybMc5XoUs=
MIME-Version: 1.0
Received: by 10.204.119.129 with SMTP id z1mr2408758bkq.67.1248378706944; Thu, 
	23 Jul 2009 12:51:46 -0700 (PDT)
In-Reply-To: <1248375298.4660.174.camel@accesodirecto.casa>
References: <1248289850.10302.57.camel@accesodirecto.casa>
	<1248375298.4660.174.camel@accesodirecto.casa>
Date: Thu, 23 Jul 2009 21:51:46 +0200
Message-ID: <d7ead6de0907231251j44a790c2k54e93d970abc21b3@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC,
	PATCH] C99 format specifiers for fixed-length integer types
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
X-List-Received-Date: Thu, 23 Jul 2009 19:51:54 -0000

2009/7/23 Javier Mart=EDn <lordhabbit@gmail.com>:
> Here is a new version which also incorporates the C99 integer constant
> macros. To avoid excess verbosity, all macros have now names like Gx,
> where x is the standard name. Thus, PRIx64, UINT64_C(a) --> GPRIx64,
> GUINT64_C(a).
Please respect current convention of using GRUB_ as prefix for macros
Are the macros *_C really useful? Anyway it's to be discussed
separately. Could you not do increase previous patch bt make a new one
to separate what is already in discussion from new things.
@Pavel: do you have any further comments?
> --
> -- Lazy, Oblivious, Recurrent Disaster -- Habbit
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


