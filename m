Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVu2N-0008Qv-Av
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 17:16:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVu2L-0008QL-G1
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:16:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVu2G-0008ML-DO
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:16:40 -0400
Received: from [199.232.76.173] (port=41842 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVu2G-0008MI-5U
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:16:36 -0400
Received: from mx20.gnu.org ([199.232.41.8]:4439)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MVu2F-0006TL-PC
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:16:36 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MVu2F-0002K5-3m
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:16:35 -0400
Received: by fxm17 with SMTP id 17so420700fxm.42
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 14:16:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=45b9gvqw1vAg0IMwwBuRd8RsU9/1fj7KR7jHv4n4EYk=;
	b=ddRQM+AyUrFryfj6/KmdhsK0WsuypHqoU6jooRIOz2PiAYtlOfHoc1jYFNz45sTQ/v
	je9wxYR/SOrosTw9VeNr61rqKWN2P6XwMsq+CUo0KWGFVR8lp3AvG7eh8haPrLYM7mlL
	KcflKNxo6iOk/wmDsgREG9m4luJ9ic/W+bCX4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=dZEATkG/wM+GZSRiryGGtz4x4jK6KKNqA62adGAmuDZmPBHQ6KaHsz63Xu35m2ZMME
	fLBV6h4wjhRFirddUUFy8RFM/9pjmr1Oge02Cr33F/1UOut4DqelZjhPgGvOMjxRR8qi
	YbGXlXERAG0SR+bTGZYEUFKylusE7E6AAq+XI=
MIME-Version: 1.0
Received: by 10.204.117.203 with SMTP id s11mr4416349bkq.153.1248815793267; 
	Tue, 28 Jul 2009 14:16:33 -0700 (PDT)
In-Reply-To: <20090728175758.GF32726@thorin>
References: <a5d587fb0907241233o770643e5wf1244907aa5ae703@mail.gmail.com>
	<20090725164216.GO12326@thorin>
	<a5d587fb0907251303n2cd8b23cye5cd1408b6868cf9@mail.gmail.com>
	<20090728175758.GF32726@thorin>
Date: Tue, 28 Jul 2009 23:16:33 +0200
Message-ID: <d7ead6de0907281416h41eab12tc532de9833097f90@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Rotated menu on EFI?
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
X-List-Received-Date: Tue, 28 Jul 2009 21:16:41 -0000

On Tue, Jul 28, 2009 at 7:57 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sat, Jul 25, 2009 at 10:03:50PM +0200, Michal Suchanek wrote:
>> 2009/7/25 Robert Millan <rmh@aybabtu.com>:
>> > On Fri, Jul 24, 2009 at 09:33:45PM +0200, Michal Suchanek wrote:
>> >> Hello
>> >>
>> >> Is there some chance that the grub menu could be drawn rotated on
>> >> graphical devices like the efi graphics interface?
>> >
>> > I'm not sure what you mean by rotation. =A0You mean that arrow keys
>> > navigate back to the top when pressing "down" in the bottom?
>> >
>>
>>
>> No, I mean that the arrow keys work normally but the menu is drawn
>> rotated to match the screen orientation.
>
> As Vladimir points out, this can eventually work on EFI too, but EFI is
> lagging behind when it comes to graphical support. =A0In any case, if we
> really want to support rotation it should be generic.
>
Yes. As about where to put it I would say to driver so it can be
accelerated if it's possible. For non-accelerated targets rotation
function will be in video_fb.mod
> Btw, were you thinking about rotation in multiples of PI/2, or arbitrary
> floats? =A0The former is not too hard, but the latter can be a PITA, I do=
n't
> think it's worth it.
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


