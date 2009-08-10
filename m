Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaTfm-0001VO-Fz
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 08:08:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaTfl-0001VE-79
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:08:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaTfg-0001V2-QC
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:08:16 -0400
Received: from [199.232.76.173] (port=32968 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaTfg-0001Uz-N3
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:08:12 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:58352)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaTfg-0003TO-AQ
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:08:12 -0400
Received: by bwz22 with SMTP id 22so2759396bwz.42
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 05:08:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=JuOffOTQYyGzB6CQvWHyAe8g/qzpJcM+FiZaJYZBCiw=;
	b=HiB4ueQXOpHBxHDJ6MeTKyATZRIjxmb56jMXTLWww5v4+1p4OHoM3s+eWCNOeAR/xh
	vvClJlVOJjTMrcLRbyMriwPyRTT3Ry57imh8HFWdHhk98q0oTzn77IjuLZofafjH0u3r
	BbNYX/A5oWxHh11IRqovOBpIP6yS3LzSCfwMw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wCFV2urJFrCyUm4Y5L6Z/rq5DCiuyr1Zn57XUwL1aMnizx8ymOzUQ8cvz8JTAIQWnh
	OtUuAQM9oFICG+ui87+Sqxe1TODykvmjOU/To5fXYoUf8fAnE8gex7PShBv9kq9YnWj9
	EWx2oraTd5UbN1BwNomImICwNeAbY3THfoQak=
MIME-Version: 1.0
Received: by 10.204.61.137 with SMTP id t9mr5899286bkh.204.1249906091110; Mon, 
	10 Aug 2009 05:08:11 -0700 (PDT)
In-Reply-To: <20090810114940.GI9344@thorin>
References: <20090810110102.GP11691@riva.ucam.org>
	<20090810114940.GI9344@thorin>
Date: Mon, 10 Aug 2009 14:08:11 +0200
Message-ID: <d7ead6de0908100508x72294c78g78b90f4a3477d029@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Improve handling of "keep" in gfxpayload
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
X-List-Received-Date: Mon, 10 Aug 2009 12:08:17 -0000

> I think I'll remove GRUB_ASSUME_LINUX_HAS_FB_SUPPORT. =A0It seems that no=
body
> is going to use it, so all it does is add complexity. =A0This will also m=
ake
> your patch simpler.
>
> Is there any objection to that?
I'm ok with that. Generally I think that whenever we have the same
configuration available at build and config time we should remove
build time as it adds complexity for nothing. The only exception I
could think of is disabling some features to make code smaller.
However I hope we won't have to introduce cherrypicking compiling when
user is required to choose core features - it's simply too easy to get
wrong and hard to debug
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


