Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MCdds-0005NR-95
	for mharc-grub-devel@gnu.org; Fri, 05 Jun 2009 13:55:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MCddq-0005NM-0H
	for grub-devel@gnu.org; Fri, 05 Jun 2009 13:55:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MCddm-0005N6-IK
	for grub-devel@gnu.org; Fri, 05 Jun 2009 13:55:44 -0400
Received: from [199.232.76.173] (port=32854 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MCddm-0005N3-Ca
	for grub-devel@gnu.org; Fri, 05 Jun 2009 13:55:42 -0400
Received: from mail-bw0-f211.google.com ([209.85.218.211]:45713)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MCddl-0006a1-VG
	for grub-devel@gnu.org; Fri, 05 Jun 2009 13:55:42 -0400
Received: by mail-bw0-f211.google.com with SMTP id 7so343812bwz.42
	for <grub-devel@gnu.org>; Fri, 05 Jun 2009 10:55:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=nzOXlFGiBiRplyiFYfuyyxh8ZwwarkHSG4BjboV3K1k=;
	b=Xn/UMY9wNSQ+A3i7RBphLAu9Pg+cPnSGjoyM0Y/+ylFIC2xA3FdM/XEswwVjAgY9+V
	ae9RWh+QmBH6VS5NVO4xMC+fBda+hkM0rSW2gKRu9SMVArf4jtO8vTwBJCUdzgnwe8tv
	2bGjM/sYD/Tj8RqO7t36W2t9XVkVpTLpWq/4w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wiTx9frY3qd2BJP5F5VXe2guraRwhOa4a7WJCjzttzt7/wIqWxjfqZIkyGdz533EB4
	i6+KM/JfCS0WGeDFT1kCur2h711RXg9vNsw1Cz81d1zSbd4HOIJ+tC1FkQvyymHltBXw
	D6qHHk7z+38rPnAnUEgmAhbeKsCwKGR6JlX0k=
MIME-Version: 1.0
Received: by 10.204.58.9 with SMTP id e9mr3436844bkh.23.1244224540668; Fri, 05 
	Jun 2009 10:55:40 -0700 (PDT)
In-Reply-To: <20090605173640.GW7367@riva.ucam.org>
References: <20090605173640.GW7367@riva.ucam.org>
Date: Fri, 5 Jun 2009 19:55:40 +0200
Message-ID: <d7ead6de0906051055k16a46bd9vbcbcd7f0abd31eb0@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: 'password' command in GRUB 2?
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
X-List-Received-Date: Fri, 05 Jun 2009 17:55:46 -0000

On Fri, Jun 5, 2009 at 7:36 PM, Colin Watson<cjwatson@ubuntu.com> wrote:
> Hi,
>
> I was asked today whether GRUB 2 had a 'password' command yet, as it's
> more or less the last major feature regression from GRUB Legacy from our
> point of view. I see from the Subversion repository that it doesn't yet,
> but there have been a number of attempts in the past. Rather than
> reinventing the wheel, if we were to look at pushing this up the hill to
> inclusion, where would be the best place to start?
Once I merge savedefault password protection is the last feature
needed for debian to migrate (according to Robert Millan)
>
> Previous attempts I have found:
>
> =A0http://lists.gnu.org/archive/html/grub-devel/2007-08/msg00034.html
> =A0 =A0"[PATCH] password command implementation", Julien RANC, August 200=
7
> =A0http://lists.gnu.org/archive/html/grub-devel/2008-05/msg00135.html
> =A0 =A0"[RFC] Grub2 lock and password implementation", Julien Ranc, May 2=
008
I don't know if he has copyright assignment. If he doesn't, copyright
assignment takes a lot of time
> =A0http://lists.gnu.org/archive/html/grub-devel/2008-08/msg00308.html
> =A0 =A0"Idea: implementation of the password command", Bean, August 2008
> =A0http://lists.gnu.org/archive/html/grub-devel/2009-02/msg00376.html
> =A0 =A0"Menu locks / password authentication", Robert Millan, February 20=
09
>
> I agreed with Robert in the last link above that it would be best to
> implement lock/password first and worry about something more extensible
> later if required (on the "you ain't gonna need it" principle),
Yes but I'm uncomfortable with authntication handled in scripts. We
all know SQL injection problems. The main question is whether we want
something simple to use or something very extendable. My approach
would be:
http://lists.gnu.org/archive/html/grub-devel/2009-03/msg00156.html
> Thanks,
>
> --
> Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [cjwatson@ubuntu.com]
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


