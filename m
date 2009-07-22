Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTg8o-0000q9-FY
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 14:02:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTg8m-0000pL-UK
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:02:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTg8i-0000lq-3O
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:02:08 -0400
Received: from [199.232.76.173] (port=49109 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTg8h-0000ld-M7
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:02:03 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:50272)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTg8h-0000uG-2J
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:02:03 -0400
Received: by bwz23 with SMTP id 23so301355bwz.42
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 11:02:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Wpnws2K3C36REk/CUJLdL897HtOvJRnSOykdX2ATm6Q=;
	b=gVBz/vbg98+D20nQ8G0Uy3409hMo6V3Vwz617hyIwBk+P+T5g8WIb/Bd8nUmwWLuvl
	lJPSLj3qaewpm4jcMHTQQs+joScYrsF7YgoAuj1g53NjTE6HXMVu7hPdb/JjqakpvlNB
	T5Uun2ZziRnexx8hT1WSVKSpn/czPyU/5wO2A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=DSDi7vnBEV4vZ+Zgo5AJ3S+ipITCuVRQa1w8Nsp0yYnwvsOH4SKwXrULR1gsz3jtNC
	T5NvxbVf17PqDie29n43KVTciK/ugU6DoN/jur3dPMapKbdxfnTwSre1lTto3VUUJms1
	L26aijrdalbj5m8bfvIQWz9N7R04igDhRtAd4=
MIME-Version: 1.0
Received: by 10.204.103.209 with SMTP id l17mr1089410bko.152.1248285722066; 
	Wed, 22 Jul 2009 11:02:02 -0700 (PDT)
In-Reply-To: <20090722175108.GM8706@thorin>
References: <d7ead6de0907210645g58c9b157t1e16dc4b94e96b31@mail.gmail.com>
	<1248192179.27068.18.camel@mj>
	<d7ead6de0907211317h44838027g2bbf40cb5dc227a6@mail.gmail.com>
	<1248211531.18091.5.camel@mj>
	<d7ead6de0907211450ma824fe7u8669e1db0dadb170@mail.gmail.com>
	<20090722175108.GM8706@thorin>
Date: Wed, 22 Jul 2009 20:02:02 +0200
Message-ID: <d7ead6de0907221102r63e8401ewd7a65182d8397e20@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Support FreeBSD in osdetect.lua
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
X-List-Received-Date: Wed, 22 Jul 2009 18:02:09 -0000

> Well, this gets a bit more complicated. =A0grub-extras is not part of GNU=
 GRUB,
> but osdetect.lua is (currently). =A0I'm not sure if we should make GRUB
> components depend on grub-extras this way (I think this is Pavel's point)=
.
Well this part is just inactive if zfs.mod isn't present
>
> I think we should contemplate to put LUA scripting in grub-extras too. =
=A0Like
> other components of grub-extras, we don't have copyright assignment for i=
t,
> so it would fit well the purpose of grub-extras. =A0This would render the
> question about zfs moot.
LUA will probably be important for graphics. If we put LUA in
grub-extras we will have 2 distinct videosystems and we're already
short on ressources to maintain one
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


