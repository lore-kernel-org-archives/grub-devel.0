Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSy2T-00020v-Ey
	for mharc-grub-devel@gnu.org; Mon, 20 Jul 2009 14:56:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSy2Q-00020o-Qk
	for grub-devel@gnu.org; Mon, 20 Jul 2009 14:56:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSy2M-00020c-8t
	for grub-devel@gnu.org; Mon, 20 Jul 2009 14:56:38 -0400
Received: from [199.232.76.173] (port=57548 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSy2M-00020Z-2N
	for grub-devel@gnu.org; Mon, 20 Jul 2009 14:56:34 -0400
Received: from mail-fx0-f223.google.com ([209.85.220.223]:33532)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSy2L-0003VJ-Jx
	for grub-devel@gnu.org; Mon, 20 Jul 2009 14:56:33 -0400
Received: by fxm23 with SMTP id 23so70394fxm.42
	for <grub-devel@gnu.org>; Mon, 20 Jul 2009 11:56:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=OXVjMusYCAKaFAZwL4RAXajVstvcASyg8pLcd1AuNw8=;
	b=FBD8NPSpEPhb2ETSBNTnZt4ATYn4DBd8CETHTyYSkS88Y2iABVqLcs/SO+H4oYw4EF
	zGclrhLhEgJa6XasKoIcwFlmZhVjuPmKatCn2IOsUQ3IspAAcNJr0M1UjcH+JacY0Boq
	Jsqhu708rn1dWK20gAKEJU3awuDtlNzwXlilQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=iFnCpz22xpJKdc7UdXTldMtf0+C50E41aMeyOFqWuTdQ8xFGa9YP0CePIKGxhTSnUL
	w4CwNHBX68AE36q6MxTVpYUm2TIPD9I2Daa5Goz8Qa2PdxY+5E1BVKGHapMvWHHFl67+
	25QfYlNHzGfiKDvIsEZih1cfkawoRtzStJNQQ=
MIME-Version: 1.0
Received: by 10.204.51.210 with SMTP id e18mr4634999bkg.69.1248116192467; Mon, 
	20 Jul 2009 11:56:32 -0700 (PDT)
In-Reply-To: <1248114874.6888.3.camel@mj>
References: <d7ead6de0907171230m2c196f1bh6d28013547d1f974@mail.gmail.com>
	<d7ead6de0907190620ia3933c7mcf23418ee776a3fd@mail.gmail.com>
	<d7ead6de0907190834o6a4ede59m3d1eae6ba490b688@mail.gmail.com>
	<1248033367.2519.11.camel@mj>
	<d7ead6de0907191323o7d2e8c0aidd75cad779d9af2a@mail.gmail.com>
	<1248035572.2519.34.camel@mj>
	<d7ead6de0907191340x2415c1cbi9c1e27522067c298@mail.gmail.com>
	<1248036456.2519.48.camel@mj>
	<d7ead6de0907200236x3780a6e4m8f0e1ad6946456c@mail.gmail.com>
	<1248114874.6888.3.camel@mj>
Date: Mon, 20 Jul 2009 20:56:32 +0200
Message-ID: <d7ead6de0907201156ub2a75w85816f2c0c6f5440@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] AFS fixes and improvements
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
X-List-Received-Date: Mon, 20 Jul 2009 18:56:39 -0000

On Mon, Jul 20, 2009 at 8:34 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Mon, 2009-07-20 at 11:36 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> On Sun, Jul 19, 2009 at 10:47 PM, Pavel Roskin<proski@gnu.org> wrote:
>> > I think we should release 1.97 first. =A0Sorry, I know that it's bad t=
o
>> > sit on a pile of code, but in my opinion, the nested partition patch i=
s
>> > too intrusive at this point.
>> >
>> For the release we prepared a lot of improvements for FreeBSD support.
>> Hopefully it will attract new FreeBSD users. Supporting nested
>> partitions required to abandon the syntax like (hd0,a) even if the
>> syntax (hd0,1,a) could be preserved. If we release 1.97 now without
>> nested partition patch it would be much more difficult in the future
>> to break the compatibility with (hd0,a) format. So I would prefer to
>> get nested partition patch in first before releasing 1.97
>
> I don't think making another release would change the situation in any
> way. =A0Version 1.96 supported the (hd0,a) format, and that wasn't a
> problem.
>
Version 1.96 isn't very usable for freebsd. You basically need
chainload FreeBSD's bootloader to get anything more than module-less
32-bit boot. Now situation has changed
> If you want, we could just disable the (hd0,a) format now without
> actually changing the internals.
I'm ok with it in condition that pre-release freeze period won't last
long. Now Marco Gerards is just back from vacation and I propose to
wait for his statements rather than speaking about virtual release
>
> --
> Regards,
> Pavel Roskin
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


