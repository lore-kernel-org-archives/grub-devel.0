Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SO6Kp-0000Ui-Rv
	for mharc-grub-devel@gnu.org; Sat, 28 Apr 2012 08:01:07 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38588)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1SO6Kn-0000Uc-2T
	for grub-devel@gnu.org; Sat, 28 Apr 2012 08:01:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1SO6Kl-0004hk-CO
	for grub-devel@gnu.org; Sat, 28 Apr 2012 08:01:04 -0400
Received: from mail-pb0-f41.google.com ([209.85.160.41]:51738)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1SO6Kl-0004hY-3q
	for grub-devel@gnu.org; Sat, 28 Apr 2012 08:01:03 -0400
Received: by pbcup15 with SMTP id up15so2031620pbc.0
	for <grub-devel@gnu.org>; Sat, 28 Apr 2012 05:01:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	bh=cCXpYZHVbTf65V7OL8aZ9icUISAcmoI6yBuB6FwFPiw=;
	b=vAReu07ZjJoQY5/Nzk0GNMOJ+cM7t8Rgq0R7o32knkuFvZcIbfompyq3BGn5M6nJcM
	b/V743t2VKOUcJkNg5HViH2ZBnVgX7nbU4PW6fVGJewjWnWEYGeenUXv/bUVNVA4GRW6
	+izg3+RVCK9hYC1SVK21DjRsc4qLSFa0h35fbb4SoD7nabyifpsvGqpexJrTTWO88HFq
	kNNMMsycOloR5vuoscKlGw2Oaz79qLuPUj2c8Tm0dKrl7ucEvZn3JrEZrmlTeZSN+Rqq
	SEIsRQasPfptCZ93JYdHBJbNUmh3790Qgnx2I9l4BXg2BoLj/m3JpxpEfuBUYvtqfYXQ
	0Rqg==
Received: by 10.68.226.5 with SMTP id ro5mr31574017pbc.74.1335614461030;
	Sat, 28 Apr 2012 05:01:01 -0700 (PDT)
Received: from shiva.selfip.org ([113.21.73.126])
	by mx.google.com with ESMTPS id q1sm9505073pbp.62.2012.04.28.05.00.59
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 28 Apr 2012 05:01:00 -0700 (PDT)
Date: Sat, 28 Apr 2012 17:30:43 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Subject: Re: grub2  loop back is not working
Message-ID: <20120428173043.131ecd41@shiva.selfip.org>
In-Reply-To: <20120427224234.5abba34d@shiva.selfip.org>
References: <20120427202423.1499b925@shiva.selfip.org>
	<4F9ABAE8.8060709@gmail.com>
	<20120427224234.5abba34d@shiva.selfip.org>
X-Mailer: Claws Mail 3.8.0 (GTK+ 2.24.10; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.41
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
X-List-Received-Date: Sat, 28 Apr 2012 12:01:06 -0000

On Fri, 27 Apr 2012 22:42:34 +0530
"J. Bakshi" <bakshi12@gmail.com> wrote:

> On Fri, 27 Apr 2012 17:27:36 +0200
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wrote:
>=20
> > On 27.04.2012 16:54, J. Bakshi wrote:
> > > Dear list,
> > >
> > > I have upgraded my grub installed in my pendrive from 1.95 to 1.99
> > > And now the .iso images are not booting any more. oOne such configura=
tion
> > > is
> > 1.95 is very old anyway. Also now we're in release process for 2.00 and
> > I suggest trying latest HEAD.
> > "not booting" is very vague. You have to be way more precise than that
>=20
>

grub reports
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

error: no menuentry defination
error: syntax error
error: Incorrect command
error: syntax error


I have found only the entry having loop is causing the problem.
How can I use the configuration in grub2 then ?

