Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjmhF-0008DY-6d
	for mharc-grub-devel@gnu.org; Thu, 21 Jul 2011 02:25:21 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52964)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1QjmhB-0008AA-Jd
	for grub-devel@gnu.org; Thu, 21 Jul 2011 02:25:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1QjmhA-00049M-Kl
	for grub-devel@gnu.org; Thu, 21 Jul 2011 02:25:17 -0400
Received: from mail-pz0-f49.google.com ([209.85.210.49]:51642)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1QjmhA-00049D-7N
	for grub-devel@gnu.org; Thu, 21 Jul 2011 02:25:16 -0400
Received: by pzk33 with SMTP id 33so1239648pzk.8
	for <grub-devel@gnu.org>; Wed, 20 Jul 2011 23:25:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=KAvEu4LXup3LLQllaBN/in9P/cqv0vuNICLTtoW8/+s=;
	b=uN5NsSA/dR3kxZqKARF7r6ywTv2vCybRTUxddV9L94i1RZKEZl1lkgEshZYD3eN3mr
	3jW5SPLNfATwlauBNAauoOIoI+50y9Ojn6L2Ln3B40Bb96k4Y/VzrtCbxt9EHZgnErM7
	f/mF0YLXvjXg6iJ7kdJlC+26IQMKjUSgo4UOw=
Received: by 10.68.30.200 with SMTP id u8mr6674266pbh.322.1311229514506; Wed,
	20 Jul 2011 23:25:14 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.68.54.4 with HTTP; Wed, 20 Jul 2011 23:24:54 -0700 (PDT)
In-Reply-To: <1311186463.79814.YahooMailNeo@web110309.mail.gq1.yahoo.com>
References: <1311186463.79814.YahooMailNeo@web110309.mail.gq1.yahoo.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Wed, 20 Jul 2011 23:24:54 -0700
Message-ID: <CAHh2SOSsOmisj4Zvx-GPEM7ZC7NJ3NiS7Co1-zSc4xyTF3CqZQ@mail.gmail.com>
Subject: Re: Variable "chosen" not being set to the last entry booted
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.49
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Jul 2011 06:25:18 -0000

On Wed, Jul 20, 2011 at 11:27 AM, Roger Cruz <roger_r_cruz@yahoo.com> wrote=
:
> I was using grub2-1.97~beta4 and had a grub.cfg file which contains
> menuentry "=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 Windows " {
> =A0=A0=A0 saved_entry=3D${chosen}
> =A0=A0=A0 save_env saved_entry
> =A0=A0=A0 set root=3DNvDisk1
> =A0=A0=A0 chainloader +1
> }

Grub now behaves more like bash, you need to quote your variables if
they might contain spaces. So you want something like:
saved_entry=3D"$chosen"

--=20
Jordan Uggla (Jordan_U on irc.freenode.net)

