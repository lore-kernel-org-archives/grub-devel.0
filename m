Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbhQs-0006lr-Ax
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 17:01:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbhQq-0006gb-2f
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:01:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbhQl-0006Vi-41
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:01:55 -0400
Received: from [199.232.76.173] (port=37839 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbhQk-0006UZ-R9
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:01:50 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:58802)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MbhQj-0002To-KI
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:01:49 -0400
Received: by bwz18 with SMTP id 18so823693bwz.31
	for <grub-devel@gnu.org>; Thu, 13 Aug 2009 14:01:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ZFkquhpkuJ7mmY5c0E9vLqHTV5Xq1UUVabHCkaG4Hc4=;
	b=PDuUWgfWtxEU4OvH8mRzH21FedIXFDN/k7TR1cUxkiSoUkJCrKQHTWpiFpicxY0LlW
	ds3kcrSS+hK3BccOJPITF8zkJDApmhO+vPQQ65VGtoVNcPKQLwwv3avwR1lPaf+7yiln
	/jlzrFLO//8keN/Db33jydhDPZFmqGgGI7sxE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=i8ptvUM/jSEZXzpjC3sMSGT8Nfqpz4tzRXME2bCHib38AJiXZ8dlwK5U2siv+12TpH
	1WXoer789gln/BZn/JO884yNYP/ucgbny2sJYlrLmlcUJNaZRvkV9LvIIAw9M50rvh9m
	amI7dNuz9OP5km91ob7uqsSjf3T6CaDA7wpXE=
MIME-Version: 1.0
Received: by 10.204.25.152 with SMTP id z24mr849757bkb.44.1250197308510; Thu, 
	13 Aug 2009 14:01:48 -0700 (PDT)
In-Reply-To: <20090813204844.GL22130@thorin>
References: <d7ead6de0908120545ma1e2035if4248641efc6381e@mail.gmail.com>
	<20090813204844.GL22130@thorin>
Date: Thu, 13 Aug 2009 23:01:48 +0200
Message-ID: <d7ead6de0908131401w6d83f7ccyc35e5b803db98680@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Policy-based memory allocations (was Re: RFC: 1.97 roadmap)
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
X-List-Received-Date: Thu, 13 Aug 2009 21:01:56 -0000

> But available memory is several orders of magnitude bigger than the large=
st
> block a loader will need. =A0So is this really an issue?
It's not always the case. Two examples
1) Solaris. At least some distributions of solaris use a big (70 MiB
compressed, around 200 MiB compressed) initrd which has to be loaded
as multiboot module in a single chunk. This puts biggest needed chunk
in the same order of magnitude as RAM available on some smaller
systems.
2) XNU hibernating. It requires booter to load hibernating image in a
single chunk. Even though it's compressed it can easily be 50% of
total RAM or more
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


