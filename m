Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRTGy-0006Ib-Gw
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 11:53:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRTGw-0006GB-IA
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:53:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRTGr-0006Dg-W3
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:53:26 -0400
Received: from [199.232.76.173] (port=53247 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRTGr-0006Dd-TB
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:53:21 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:38668)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRTGr-0000kQ-G5
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:53:21 -0400
Received: by ewy17 with SMTP id 17so86890ewy.42
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 08:53:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ajZCZRI1Dlmb6hVp91246YGg2RG2ApqAfpCai5UiI1s=;
	b=pwVuIeFVGSXJRHPwt4vQ2OZwfqByO1LETA7WTlK8/u4N99O6EbYK9anUj+Sh8g2lvH
	GrZzLZDsWY1U3mQt3Nl8B0QHjZalSFxNspOGNk1uKpr01LKalz9/Z8HZqgayuaRlpZQM
	hqt3a6Mjy21lfUvgr5KV1yQ7vQ/bgqzmA0cXc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=XCsCthC77xMiLJ7tGha1m/yHzjSy8FJTRPvfCQq4ijmgkn7fCOMsxgabtgKaRZPPZi
	VN36KNQvWD7/x3LUza0wLNbNkRTvyPdPiWxFJZotr8uiHwgwkV+xNQ1RbeMr0blc4gWy
	OLGpcn06wN8ynXvvrd0H5Tde9/wnBCHaPxG2k=
MIME-Version: 1.0
Received: by 10.210.60.8 with SMTP id i8mr6687158eba.41.1247759600475; Thu, 16 
	Jul 2009 08:53:20 -0700 (PDT)
In-Reply-To: <1247758897.4235.17.camel@mj>
References: <20090715234038.31016.40532.stgit@mj.roinet.com>
	<d7ead6de0907160822w2e653e16k2440f3ecb12b7a25@mail.gmail.com>
	<1247758897.4235.17.camel@mj>
Date: Thu, 16 Jul 2009 17:53:20 +0200
Message-ID: <d7ead6de0907160853y2b108463j8238939e05e1b0c9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 1/2] Introduce grub_malloc0()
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
X-List-Received-Date: Thu, 16 Jul 2009 15:53:26 -0000

On Thu, Jul 16, 2009 at 5:41 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Thu, 2009-07-16 at 17:22 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> On Thu, Jul 16, 2009 at 1:40 AM, Pavel Roskin<proski@gnu.org> wrote:
>> > Even though it's a new function added to the core, its use makes
>> > core.img smaller. =A0And it makes modules smaller too.
>> I like the idea even if function name is inexplicit. Do you have a
>> better alterative?
>
> I was thinking about it. =A0Here are some ideas:
>
> grub_malloc0 - good that "0" is there, bad that malloc0 is not a
> traditional libc name. =A0It's easy to scan sources for both grub_malloc
> and grub_malloc0
>
> grub_calloc - we would need two arguments (element size and element
> number) to be compatible with libc. =A0We could make it a macro expandabl=
e
> to grub_malloc0 to optimize out multiplication. =A0Still, having two
> arguments introduces unnecessary choice to the caller.
>
> grub_calloc with one argument - this break the tradition or replacing
> libc functions with equivalents.
>
> grub_zalloc - similar to Linux kzalloc and kmalloc. =A0By zalloc is not a
> libc function.
>
> grub_malloc_cleared, grub_malloc_zero - too long and just as nonstandard
> as grub_zalloc.
>
> grub_0malloc - even more weird than grub_malloc0, and it's harder to
> scan for both.
>
>
> After having written that, I actually tend to prefer grub_zalloc().
After having read this I agree with you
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


