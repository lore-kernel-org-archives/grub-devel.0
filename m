Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MURf3-00064K-RN
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2009 16:46:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MURf1-00063Q-HG
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:46:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MURex-0005zs-UK
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:46:35 -0400
Received: from [199.232.76.173] (port=55518 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MURex-0005zM-Kq
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:46:31 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:63462)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MURew-0002so-W0
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:46:31 -0400
Received: by fxm12 with SMTP id 12so1130464fxm.42
	for <grub-devel@gnu.org>; Fri, 24 Jul 2009 13:46:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Dmgk+MqCr5Qr0SwtF9qVdmAwXNRpGjw6v4bY4VesZKI=;
	b=C2zphlrJ8ZHNCls/lswEWjhiq2hB0iDcqqKi8jMHpT5u3kpDS+LJoYY5shA1K1Zeqv
	bKIN2GpSjjRQugduG3ZMkhrHkBqR/8/eOT3eako2w7SOkQEDmy/8LMbsTcLGEyLvJVi2
	2OY1Iv3q6FzJ2i8OvwqVVIaAjuiNSqTFdPqN8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=HgR9PVswsui/71wDStANc90b3rSmKgijr4aXh2lS4rrpCQF3F0zUcmIPf6ZFIYJffj
	Kti/gmVcPxLykHYeJd7p/ly69YPkeXwSDm1Iwygiu5YiIv4QZB0CK040MmOiKEVFb/95
	Dxw9Pwkck0pPi3M1kkSVvu/DJYQz//Uri52BE=
MIME-Version: 1.0
Received: by 10.204.104.7 with SMTP id m7mr138955bko.92.1248468389973; Fri, 24 
	Jul 2009 13:46:29 -0700 (PDT)
In-Reply-To: <1248467320.6620.17.camel@mj>
References: <1248454704.3510.67.camel@fz.local>
	<1248463471.3510.77.camel@fz.local> <1248467320.6620.17.camel@mj>
Date: Fri, 24 Jul 2009 22:46:29 +0200
Message-ID: <d7ead6de0907241346i36fe44f3nde592dd7876fd6e8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix an infinite loop with a corrupted pc partition table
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
X-List-Received-Date: Fri, 24 Jul 2009 20:46:35 -0000

>> Here's a new one after comments from Vladimir on IRC
>> loop count is increased to 100'000 and partitions with a starting sector
>> of 0 are ignored.
>
> I don't see why it's better. =A0Do you think the links backwards should b=
e
> allowed?
I think yes since breaking some configuration will be seen as
regression. I know that consensus is to consider backward links a
non-compliance but AFAIK no OS reject it. Situation "my OS sees
partitions and grub doesn't" creates problems for users and is seen as
a bug.
If you have any arguments feel free to post them, as any sane person
I'm ready to change my opinion in face of good arguments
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


