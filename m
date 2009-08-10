Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaU1G-0001ya-PY
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 08:30:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaU1E-0001y6-Pe
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:30:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaU19-0001ws-LH
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:30:28 -0400
Received: from [199.232.76.173] (port=45991 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaU19-0001wo-IH
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:30:23 -0400
Received: from mx20.gnu.org ([199.232.41.8]:42250)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MaU19-0007fO-96
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:30:23 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaU18-0002eZ-4F
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:30:22 -0400
Received: by fxm1 with SMTP id 1so2251929fxm.31
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 05:30:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=6TR1aId6vVipRbPQRr/NDPCKodMIiWMOaxWZ7MnuvKQ=;
	b=ObDHa/cVDj1U1dZOTT4Jfjwr9b8tVx9x7C+rcw6yEbOM+icvxOui+mJAT65iQUQXuj
	0TxKNBbqOlrM0XUYRnlM41U5UHwGkgsZ6mBgF8X1qsdJuj8kju+tXIQZDylecmfaLCDm
	FLQ4p5sqZe9mUa8dVHCbyu+ks3lLvclyoGshM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=bKK98OY++evpEFFzC8hBsmrPYhQHPgZdJQG1kMvbybOY0fohCY4rpDC/2ZmnKnC+Of
	DEfQlBYGR5/8BXc62ugDV/YSfSbBbtN2GarzvEZiMqdiWfm5cUAneSe+yNJZwYAt6qcG
	eqMQeKMXRUQ5xjPAwxZTukyKLU5O9ancV/YQ8=
MIME-Version: 1.0
Received: by 10.204.123.77 with SMTP id o13mr2991703bkr.92.1249907420021; Mon, 
	10 Aug 2009 05:30:20 -0700 (PDT)
In-Reply-To: <a5d587fb0908081206u16284f0ufb7420aafc93a0e5@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0907230252h5472c9fbo8796885202339ecf@mail.gmail.com>
	<1248392495.2661.208.camel@mj>
	<d7ead6de0907250257x5779ef5ek72a0b93f250b78d7@mail.gmail.com>
	<d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
	<20090801150118.GB23133@thorin>
	<d7ead6de0908010810j2f3e08d7w799b1e3f8a2e41ec@mail.gmail.com>
	<d7ead6de0908010903h6d541ee6o9676cafc85d155ce@mail.gmail.com>
	<d7ead6de0908021501ua94438ayef06861e930b5817@mail.gmail.com>
	<a5d587fb0908081206u16284f0ufb7420aafc93a0e5@mail.gmail.com>
Date: Mon, 10 Aug 2009 14:30:19 +0200
Message-ID: <d7ead6de0908100530h5b74e465kf842fa940d6da6e6@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Fwd: [PATCH 1/2] Framebuffer split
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
X-List-Received-Date: Mon, 10 Aug 2009 12:30:29 -0000

>
> As I understand it the code checks the bounds against the active
> videomode and then sets the viewport on the active render target.
> Since the active render target can be arbitrarily set by the user (to,
> say an offscreen bitmap for rendering the terminal text) I do not see
> how these two parts match.
Well this code was already there before my patch. I just restructured
it. It basically requires viewport to be legal. For offscreen
rendering use allocate_render_target
In my patch I tried not to modify the behaviour as far as possible.
Your comments about improving the design are welcome but could you
start a separate thread? If an improvement that you propose is small
in code send a patch together with proposal - it allows to speak about
something that is here rather something that could be. If it's bigger
then discuss before implementing, perhaps send a small pseudo-patch
which shows how it will be implemented. Pseudo patches don't have to
work but are just for discussion.
>
> Thanks
>
> Michal
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


