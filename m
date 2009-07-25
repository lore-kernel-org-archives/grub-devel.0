Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUkbk-0000pY-Kv
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 13:00:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUkbj-0000p5-52
	for grub-devel@gnu.org; Sat, 25 Jul 2009 13:00:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUkbe-0000nU-Dw
	for grub-devel@gnu.org; Sat, 25 Jul 2009 13:00:26 -0400
Received: from [199.232.76.173] (port=47878 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUkbe-0000nO-6X
	for grub-devel@gnu.org; Sat, 25 Jul 2009 13:00:22 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:58221)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MUkbd-0003XJ-H3
	for grub-devel@gnu.org; Sat, 25 Jul 2009 13:00:21 -0400
Received: by bwz17 with SMTP id 17so1024971bwz.42
	for <grub-devel@gnu.org>; Sat, 25 Jul 2009 10:00:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=1Q6EW0ITwhJE3kOMNh4N4KEfq54WRBBw5e6mNsJciuI=;
	b=c+IoKFM4AXWpoFVXGisaUf/qLYVVUFFtZFvifO76hTNGVej+ltlqnVomnVymQ2pJkf
	ZI/b9HtioD6tZXVj3i8K/jQnJNWmTH+0hpefmBnDIfEDRRhD8MdFIvOGUYNsk6tJDEoJ
	thtdfps0g0XuXiNcS8OLe5pzaNct5Pq5zflBo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=FzHhHZwj/Z8BU4RalCw3jSmQi8X5IJv6daCLKoAevINx0s/822t8katN/oI8Lz6e6d
	mo6V4vQSV2m5ekg8vrE2JlkorzzF5AYcLxZmqOLTnrbDisGxDWNx5k1WhM6CxprPyauY
	ozY8OBbadQTXeVMW9SDPvvquJoX2ftiKxpmd0=
MIME-Version: 1.0
Received: by 10.204.104.7 with SMTP id m7mr998589bko.92.1248541219953; Sat, 25 
	Jul 2009 10:00:19 -0700 (PDT)
In-Reply-To: <20090725165309.GR12326@thorin>
References: <20090725114437.GA11825@thorin>
	<d7ead6de0907250524s56885fcet1e2e9e219d6be5f5@mail.gmail.com>
	<20090725165309.GR12326@thorin>
Date: Sat, 25 Jul 2009 19:00:19 +0200
Message-ID: <d7ead6de0907251000l6e3c3cdfye911591ad8356dbb@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] DAC palette width retrieval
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
X-List-Received-Date: Sat, 25 Jul 2009 17:00:27 -0000

>> *_mask normally shouldn't be used in index color by internal grub
>> functions anyway. And if payload needs a special convention for
>> passing color info for indexed modes it should be handled by loader
>
> Ok. =A0But if we decide that *_mask should go away, this is quite indepen=
dant
> from this patch.
For RGB modes masks are needed anyway. Idk why linux needs DAC width
but it may potentially need something analogous to *_mask_offset for
indexed modes too.
>> It's ok but once we get my mm functions in and move this part to
>> vbe.mod splitting get and set will be a good idea
>
> Actually, my disjunctive was between providing getset or only set. =A0I d=
on't
> see the point of two separate functions.
Separate functions seem to be a bit clearer but it's not that important
>> + =A0 =A0 =A0 =A0 /* 6 is default after mode reset. =A0*/
>> + =A0 =A0 =A0 =A0 width =3D 6;
>> Looks like a hack and some boards may have different value. Is there a
>> better way?
>
> It is 6 according to the VBE spec (Linux is also consistent with that).
>
Then ok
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


