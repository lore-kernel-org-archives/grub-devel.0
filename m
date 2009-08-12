Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbDJY-0000ue-9t
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 08:52:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbDJU-0000s2-R9
	for grub-devel@gnu.org; Wed, 12 Aug 2009 08:52:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbDJP-0000q8-Fa
	for grub-devel@gnu.org; Wed, 12 Aug 2009 08:52:19 -0400
Received: from [199.232.76.173] (port=49544 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbDJO-0000pk-Tn
	for grub-devel@gnu.org; Wed, 12 Aug 2009 08:52:15 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:54934)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MbDJO-0008KK-ED
	for grub-devel@gnu.org; Wed, 12 Aug 2009 08:52:14 -0400
Received: by bwz22 with SMTP id 22so4241258bwz.42
	for <grub-devel@gnu.org>; Wed, 12 Aug 2009 05:52:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ahZn3RFz3c+kIs7/2X/NH+9KgXaPIL4njZ/+Rs/gKb4=;
	b=d0hLMg9R81cI5Ls1rLY71wetYzk2NYTH5/GViqRPBmXe17VrK+ML0av+fBvnAHh9AB
	M24I3vBpiWSH9ut9ahjyjcdw4mVZRDnnQWWjZ7NALFoiebqyUxfs5RRAADzhs9Lj9R/8
	u4MpkBqk7QkaXwhwdsuWGntid6WJkABXt788Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=KfsTv083g/PxDXtYEOevnOr7vR5urXT77pHgdAQGsejxXmCtbSRDDuXdFdQXTU1Ptt
	8MEkPip/lQhIl4mqIleEFcCUOsGtx4C02MvrfE4QkZX441BfdmBKDNxon0lUbD1tRFgh
	0DywlpoqH+Y6siUJ/9W4Z6ij8w48OUTyn+X0U=
MIME-Version: 1.0
Received: by 10.204.24.71 with SMTP id u7mr54870bkb.35.1250081532996; Wed, 12 
	Aug 2009 05:52:12 -0700 (PDT)
In-Reply-To: <20090812003800.GC8561@thorin>
References: <d7ead6de0908110633s234ba1a1s3be4cb9adc5b5af2@mail.gmail.com>
	<20090812003800.GC8561@thorin>
Date: Wed, 12 Aug 2009 14:52:12 +0200
Message-ID: <d7ead6de0908120552g3610bb25j7b0490323b607159@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFT,PATCH] Move embedding to appropriate partmap files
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
X-List-Received-Date: Wed, 12 Aug 2009 12:52:21 -0000

On Wed, Aug 12, 2009 at 2:38 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Tue, Aug 11, 2009 at 03:33:13PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> Hello. A bug was filed that embedding code in grub-setup.c was
>> ignoring partmap metadata which could cause its overwriting. To avoid
>> usage of metadata and because of upcoming sunpc embedding support I
>> propose to move embedding to partmap/*.c. For this I devised an
>> interface which enables future reusage of embedding for other too if
>> necessary.
>
> Can this go in util/i386/pc/ instead? =A0This is basicaly ad-hoc code and
> doesn't seem very meaningful in generic partmap/*.c.
We may want to embed more in the future. Actually I think it's not
ad-hoc. Basically partition map defines a function which gives back
the sectors available for embedding. This way no code outside partmap/
and parttool/ has to know partition format. It's beneficial for future
maintainance as if someone updates partition map definitions he may
forget that util/i386/pc/.. has another ad-hoc implementation
especially if he doesn't use BIOS himself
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


