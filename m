Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfM2t-0000l3-L5
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 19:00:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfM2s-0000kW-CW
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:00:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfM2r-0000kE-Tq
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:00:18 -0400
Received: from [199.232.76.173] (port=55383 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfM2r-0000k7-Qt
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:00:17 -0400
Received: from ey-out-1920.google.com ([74.125.78.146]:53935)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfM2p-000249-3t
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:00:17 -0400
Received: by ey-out-1920.google.com with SMTP id 5so580767eyb.24
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 16:00:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ZBnk3MMkBzG4lv8FpEKzbmeKs8YJgK78HKAkEwNlkQw=;
	b=D9DGKlsB6w5pgTFcAW1NB0Pfkp3jkcefMRgZ+DsnLIgWLQd7dR+jG6aucT8qFMfnPo
	L0SnXZej/QpB0JuREgKFfQ0Axd+7KbtYIIT9wrf4ZF78cIP+vc7XEKtEvkeuR+irpzLi
	f5C5rTXd+LQ/TBvKRT9Ztx71dbb5CiAprYdpM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Mxl90b878uwGUH+2TGlDD/eck0a5JyRlnLIMu25e3wdQ0PZ0DQD4MgQdtSG6lpmFWv
	N7Uryep3yLTlb0kKlyR5/xYCltKK3Ti51Tfkk+WJ2PG9c9G5haAfZWSe8L5ESrDJ89aU
	tRFWDJZPEdF5NjGA+xS9FjMqTpL0jpFJhS3kw=
MIME-Version: 1.0
Received: by 10.210.87.14 with SMTP id k14mr2032231ebb.26.1251068406026; Sun, 
	23 Aug 2009 16:00:06 -0700 (PDT)
In-Reply-To: <20090823225623.GD25769@thorin>
References: <20090812153520.GA11691@riva.ucam.org>
	<d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
	<20090812221431.GD11691@riva.ucam.org>
	<d7ead6de0908231546t75088e82v7d15df0feabf8705@mail.gmail.com>
	<20090823225623.GD25769@thorin>
Date: Mon, 24 Aug 2009 01:00:06 +0200
Message-ID: <d7ead6de0908231600i59ece12dse93e6b6160a2e4ef@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Sun, 23 Aug 2009 23:00:18 -0000

On Mon, Aug 24, 2009 at 12:56 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Mon, Aug 24, 2009 at 12:46:29AM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> Why is it still asm? It can be done easily in C.
>> Actually here we have 2 extremes: nice code (C, transform to nice
>> flags (only one shift or 2 conrols and alts)) or small code (asm,
>> crude value). Where we choose the compromise is a question for
>> maintainer, not me.
>
> Nice code, please. =A0We're pressed for space, but not *that* much.
>
> Besides, we can't use this asm code as-is, unless we get word from the
> people who wrote it (Colin wrote most of the patch, but not this).
>
In this case we don't need asm at all.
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


