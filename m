Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfLsr-0004uM-5e
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 18:49:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfLsp-0004uH-KQ
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:49:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfLsk-0004u2-75
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:49:54 -0400
Received: from [199.232.76.173] (port=46198 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfLsk-0004tz-34
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:49:50 -0400
Received: from mx20.gnu.org ([199.232.41.8]:24817)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MfLsj-0007tF-JZ
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:49:49 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfLsj-0003X8-1o
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:49:49 -0400
Received: by ewy7 with SMTP id 7so1973572ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 15:49:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=CZRZJtBin+9Zg3GgMISavxBVXJ1RsJrhtMCFvrANjCI=;
	b=Kk+1c6w6wsCjytCUtQxBQdXH5UwBtghpRbB3wU5wNROrF/dSXFBT9xIc28yVWM8Fyi
	OAxeCqxy8b4hy0sZlFHgXDo4whfbIkQlRevfpEnODtCZXN0qhmRhOaOLf56hVbhz60Wq
	zXFPmhM0IUL8Zd5lFUjR8wlmAd5KpQnktzNYY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=r94eFpaX+FXZ4m0MpjXtOtLrJI30K5OqSbMYIoq9RniDe06cTvu4YUwbFWBro4n2Ua
	sH5pzXKnDGcYB6KsDCFZEDGStS+ojip/Zy7k2AmZ/cblvBfrDJUSLrPkjkF/laS1yBBf
	rVyq1df5u2Q09BMLsqsphW9Lj9iRl4zPvnpzc=
MIME-Version: 1.0
Received: by 10.210.118.13 with SMTP id q13mr97852ebc.73.1251067787343; Sun, 
	23 Aug 2009 15:49:47 -0700 (PDT)
In-Reply-To: <20090823224223.GB25769@thorin>
References: <d7ead6de0908161151w45621c35p6a6d6e1c69d21019@mail.gmail.com>
	<20090817134956.GM32551@thorin>
	<d7ead6de0908210557x2c15ed3dm725e36fec5d28943@mail.gmail.com>
	<20090823103254.GD4130@thorin>
	<d7ead6de0908230401x3f2ba344he29469a0d009a3be@mail.gmail.com>
	<20090823224223.GB25769@thorin>
Date: Mon, 24 Aug 2009 00:49:47 +0200
Message-ID: <d7ead6de0908231549sb38fd31hcf422bf1de4da76a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH 2/2] "auto" keyword in gfxmode and gfxpayload 
	specification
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
X-List-Received-Date: Sun, 23 Aug 2009 22:49:56 -0000

> I would interpret "keep" as "keep what we have now". =A0If we're in text =
mode,
> then "keep text mode".
Yes. But loader may put constraints like "I don't accept text mode".
In this case if we're in text mode then "keep" is rejected as
unacceptable.
>
> I think native resolution detection is an opportunity for us to simplify =
the
> user interface, rather than add more options to it.
>
These keywords are handy especially internally. User should never need
to set anything to "auto" or "keep,auto" as it's default values in
some contexts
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


