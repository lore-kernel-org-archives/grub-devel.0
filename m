Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qrpvm-0002xA-HX
	for mharc-grub-devel@gnu.org; Fri, 12 Aug 2011 07:29:38 -0400
Received: from eggs.gnu.org ([140.186.70.92]:39318)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Qrpvk-0002vl-TC
	for grub-devel@gnu.org; Fri, 12 Aug 2011 07:29:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Qrpvj-00009S-Qd
	for grub-devel@gnu.org; Fri, 12 Aug 2011 07:29:36 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:63686)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Qrpvj-000098-OL
	for grub-devel@gnu.org; Fri, 12 Aug 2011 07:29:35 -0400
Received: by vwm42 with SMTP id 42so2996528vwm.0
	for <grub-devel@gnu.org>; Fri, 12 Aug 2011 04:29:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=VvBiEFobtWkql8wzcZZ6dm3b7mLkm3El/3ykzJE6lzs=;
	b=VfV52tpso8jOkwrpusnonoEKEv3S5WDq3U3w7A+BuPnh11T9vbkREy/VNecYuG//Yo
	qP8BSC1H8+7PipvY0AKu3ANoXL8TJwd9UsRy8YxAvkXKqUGrOfSy3DrZozHZnKHNIEmH
	l7ddT6Z3+QdP0DAFvwzzPHvrw+qndW8yceoVo=
MIME-Version: 1.0
Received: by 10.220.100.69 with SMTP id x5mr226531vcn.19.1313148574440; Fri,
	12 Aug 2011 04:29:34 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.220.94.196 with HTTP; Fri, 12 Aug 2011 04:29:34 -0700 (PDT)
In-Reply-To: <0C06B528-4EA9-48D4-820F-C6B408EC4CF0@gmail.com>
References: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>
	<CAOfDtXNKngwxUDVVX3QDY8W7gqJNYWOphhGXi2ABqVSWLPjseg@mail.gmail.com>
	<BF30CF1B-0621-4355-8006-CBAD85C0CD88@gmail.com>
	<CAOfDtXOhVxKFUFXYBQ7ZZrzLG1sj1Z0y+u9kPf0VtnP4_X+3tA@mail.gmail.com>
	<0C06B528-4EA9-48D4-820F-C6B408EC4CF0@gmail.com>
Date: Fri, 12 Aug 2011 13:29:34 +0200
X-Google-Sender-Auth: ZkzKULVcA_7DWhZwmjQ9IEnTEhM
Message-ID: <CAOfDtXPKrYuD1BDD9WjC14wGcSjfwPqGiP4D37tEuZPNeeYtZg@mail.gmail.com>
Subject: Re: getroot for ZFS without libzfs?
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.212.41
Cc: Vladimir Serbinenko <phcoder@gmail.com>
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
X-List-Received-Date: Fri, 12 Aug 2011 11:29:37 -0000

2011/8/11 Zachary Bedell <pendorbound@gmail.com>:
> The pool can be identified positively via the guid which is in the labels=
 and available via `zpool list -H -o guid <pool name>`.

I see.  Thanks for the explanation.

> Is calling out to zpool as a helper kosher? =C2=A0The -H flag to zpool po=
ol is basically Sun's idea of a public API in that it's intended to output =
only the requested fields with no header information for automated parsing.

I think -H output looks sane enough (and more stable, so all the better).

> Definitely agree. =C2=A0The fact that libzfs is specifically listed as pr=
ivate API not intended for linking against also makes me wonder if the sysl=
ib exception is a concern for that.

But SUN/Oracle has linked GRUB with libzfs. This is a good indication
that they trust this method to be safe (it's our copyright which would
be infringed by them, not theirs by us).

--=20
Robert Millan

