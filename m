Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgJIs-0000m7-7H
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2009 10:16:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgJIp-0000lR-E4
	for grub-devel@gnu.org; Wed, 26 Aug 2009 10:16:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgJIk-0000dN-Ia
	for grub-devel@gnu.org; Wed, 26 Aug 2009 10:16:42 -0400
Received: from [199.232.76.173] (port=48746 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgJIk-0000d1-C1
	for grub-devel@gnu.org; Wed, 26 Aug 2009 10:16:38 -0400
Received: from mail-px0-f176.google.com ([209.85.216.176]:48418)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MgJIk-0005xM-0b
	for grub-devel@gnu.org; Wed, 26 Aug 2009 10:16:38 -0400
Received: by pxi6 with SMTP id 6so95213pxi.27
	for <grub-devel@gnu.org>; Wed, 26 Aug 2009 07:16:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=wx3DZC/cg4W+fFgwPMGfGNNdIYYnGLmrXhb7IHLWD3c=;
	b=fXjeJrhThMnM++lmc9b6gjGS7BpYhEw+Sq+O3nBclp02SNngfR2Nm6dNCf+Pb0wVJ/
	AUnJeIDKAXvLDiL4AafABySkz0RuJMMLghTBG0K+hjTKY7YZ9qIQgSgz59S/sZh/RfJy
	6QjKXqIwCDd3vU97+5pu5qE/biFTJkwfg4sjU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=HDXCaCC+ZmybnLGOTFwZc+EpQdv6F2ta7EAy+fR1Zhor/K6bdmeAM56MF3Oc3/raBI
	6lA6tG3vuRB4ChhLQV0AP957sZAMPJxr+VACdgm8D+tWdL2l3chgemoMvhGNjeghlhbT
	hkp1Tj0NQ9vISTtgl9/MLTw8FZ1uQwFzGU6l4=
MIME-Version: 1.0
Received: by 10.141.37.19 with SMTP id p19mr3494095rvj.29.1251296197235; Wed, 
	26 Aug 2009 07:16:37 -0700 (PDT)
In-Reply-To: <20090826001817.GA25183@thorin>
References: <ca0f59980908161246l6323fda0v66dcbf824c7cf367@mail.gmail.com>
	<d7ead6de0908241214o232d7330t1cda04c1d3ae3b7b@mail.gmail.com>
	<20090824223006.GA25093@thorin>
	<d7ead6de0908241641t713bda3bt4c47397b0548fd14@mail.gmail.com>
	<20090826001817.GA25183@thorin>
Date: Wed, 26 Aug 2009 22:16:37 +0800
Message-ID: <ca0f59980908260716la5c2ab7v417827746841b405@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Large disk support for XFS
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
X-List-Received-Date: Wed, 26 Aug 2009 14:16:43 -0000

Hi,

Ok, committed.

On Wed, Aug 26, 2009 at 8:18 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Tue, Aug 25, 2009 at 01:41:29AM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> On Tue, Aug 25, 2009 at 12:30 AM, Robert Millan<rmh@aybabtu.com> wrote:
>> > On Mon, Aug 24, 2009 at 09:14:48PM +0200, Vladimir 'phcoder' Serbinenk=
o wrote:
>> >> On Sun, Aug 16, 2009 at 9:46 PM, Bean<bean123ch@gmail.com> wrote:
>> >> > Hi,
>> >> >
>> >> > This patch fixes a few size limits of xfs fs.
>> >> Ping
>> >
>> > Isn't this already in SVN ?
>> >
>> No.
>
> Sorry, I confused it with another fix.
>
> Bean, for obvious fixes like this one feel free to commit them right away
> after waiting a short while, specially if it's been reviewed/okayed by
> someone else.
>
> Please go ahead with it, and next time please include a ChangeLog entry
> when submitting patches.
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
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


