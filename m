Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md2XA-00085w-Vc
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 09:46:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md2X5-00084o-OV
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:45:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md2Ww-00083O-AT
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:45:52 -0400
Received: from [199.232.76.173] (port=57482 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md2Wt-00082s-Eb
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:45:43 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:45184)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Md2Ws-0002SR-TO
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:45:43 -0400
Received: by bwz18 with SMTP id 18so2203162bwz.31
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 06:45:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=VZ4u0GKnk2DR4RNTZy7iWRO/ahq2yh8rCSXkVheNiHY=;
	b=I+BUUd3ncMjcS8ha5q5MHtlhDcs1t2C5LNV5UvoDKvZcws3afHtcFKDY6J8OfqItu4
	8dUgi6lrxf/nc0PeYLO+NI3Om96pLpu0Jep6M3CFKVkT3lC487q4NyGv7DfBPa5LALaU
	g+1cVwd9pz6Ig8pVWhiCjEC53JFzXRkdfrwjA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=jf0Nzg9q9iDNyTZ8E7Uo9P6E6TIZVIYtAJe7ut5iEZi8f8vOmopgxqn/J42t3mkscB
	/s/qi5nTm9OsxH9cLBF2xoGO/hiUchuJAo5i7/PwtFdzCTS/OGDctgL1N5KNz9WIiJKK
	r8HTBtjFOTabldtprdpVVlB9zyOh2lf099jl0=
MIME-Version: 1.0
Received: by 10.204.7.220 with SMTP id e28mr2734445bke.210.1250516741739; Mon, 
	17 Aug 2009 06:45:41 -0700 (PDT)
In-Reply-To: <20090817132830.GE32551@thorin>
References: <a5d587fb0908140704i2674ccf4r3422f5c0ba9aaf24@mail.gmail.com>
	<d7ead6de0908140745m2dfc27cfn1615043e4eddbdb8@mail.gmail.com>
	<a5d587fb0908141544j5a8a81bdxb62cad9cd733f244@mail.gmail.com>
	<d7ead6de0908160859v51f53ee1w90a79b8a3a04c0ec@mail.gmail.com>
	<20090817132830.GE32551@thorin>
Date: Mon, 17 Aug 2009 15:45:41 +0200
Message-ID: <d7ead6de0908170645j6e633796h8e043480c3f3e7be@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Minor framebuffer cleanup patches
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
X-List-Received-Date: Mon, 17 Aug 2009 13:45:57 -0000

On Mon, Aug 17, 2009 at 3:28 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sun, Aug 16, 2009 at 05:59:18PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> I comitted three patches to branches michal[123] on my git. If
>> maintainer confirms it's ok for inclusion (legal reasons) I'll commit
>> to mainstream.
>
> Please go ahead.
>
Done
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


