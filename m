Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mfeu6-0006g3-9C
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 15:08:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mfeu3-0006f8-Tn
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:08:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mfetz-0006ef-Bh
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:08:27 -0400
Received: from [199.232.76.173] (port=53695 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mfetz-0006ec-3N
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:08:23 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:56145)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mfety-0006nu-04
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:08:22 -0400
Received: by bwz22 with SMTP id 22so2165205bwz.42
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 12:08:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=eMtD923yF7czGiD2b4vRZWTsNU2VOUjoNMap7645R6I=;
	b=pqSk10leal0e2FHnT7oPSaopUVavcQ7588CRuD+KqV7elzBPq9ewyNSdMjHlZAUX1H
	9lf8Ng2MAihcoSH+Ljv4DToCcRkI+4il+hWfqQeMPcabf9+q5ahtz5ReVMA/lv6fA2Ya
	JiwC+EZBHiRfFRioAKk4n62oeOHss+JIU8r34=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=g/TrxPtRfE1zaln70X7U22EyLbaN+ddxF6lYq/eLEV2NgzxAGhX3HUGU6Raj/NfmK+
	e++4lbnmrc9cvZnJeqcBpN6f+NRBjQU5soFE5Zt8U9AH8wvzOJr7xd0jDf5zow8w6o/E
	sl5Iczt0fufzrqgXFegbgfuUN1EDC01STP1P4=
MIME-Version: 1.0
Received: by 10.204.34.201 with SMTP id m9mr255071bkd.77.1251140900925; Mon, 
	24 Aug 2009 12:08:20 -0700 (PDT)
In-Reply-To: <20090824154618.GA21811@thorin>
References: <d7ead6de0908220730j772db7d3t17f0184eab86a4ba@mail.gmail.com>
	<20090823132021.GG22272@thorin>
	<d7ead6de0908240739l556672d5x58febf6b3f8d05ca@mail.gmail.com>
	<20090824154618.GA21811@thorin>
Date: Mon, 24 Aug 2009 21:08:20 +0200
Message-ID: <d7ead6de0908241208u4580f129u36a021bf5641a91@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Eliminate script line length limit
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
X-List-Received-Date: Mon, 24 Aug 2009 19:08:28 -0000

On Mon, Aug 24, 2009 at 5:46 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Mon, Aug 24, 2009 at 04:39:01PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> + =A0 =A0 =A0 =A0 =A0but extends automaticlly when needed. =A0*/
>
> Typo :-)
>
> Other than this, it looks fine. =A0Thanks!
>
Fixed and comitted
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


