Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ROapo-0006gl-M9
	for mharc-grub-devel@gnu.org; Thu, 10 Nov 2011 15:02:52 -0500
Received: from eggs.gnu.org ([140.186.70.92]:40783)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1ROaph-0006ca-VW
	for grub-devel@gnu.org; Thu, 10 Nov 2011 15:02:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1ROapY-000811-MQ
	for grub-devel@gnu.org; Thu, 10 Nov 2011 15:02:45 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:40081)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1ROapY-00080Z-EC
	for grub-devel@gnu.org; Thu, 10 Nov 2011 15:02:36 -0500
Received: by iaek3 with SMTP id k3so947370iae.0
	for <grub-devel@gnu.org>; Thu, 10 Nov 2011 12:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Pg2Xn/KO9E7+o3amYD2Zf/SLLQWYiwz1F45l4OFiMgY=;
	b=fpy3K4IN/oEs1qRD5qv4lyccsF5exSQ9pfAeIt5qdLwi1QFmPxn8bwU0gCggg4TTYk
	pLkW7Q08AnBj7dGVI9w7V8GBJldztJYGE9uCVq2I18XpQAVwEMENitmxhajgY/DmPcw9
	AKH8s4fJsc1+cti+6fLQb03u3ki4tvr287Tfo=
MIME-Version: 1.0
Received: by 10.42.129.137 with SMTP id q9mr9447213ics.18.1320955355180; Thu,
	10 Nov 2011 12:02:35 -0800 (PST)
Sender: rmh.aybabtu@gmail.com
Received: by 10.42.243.198 with HTTP; Thu, 10 Nov 2011 12:02:35 -0800 (PST)
In-Reply-To: <DC3AA724-559C-4129-BFFC-5AA148E9BAC4@gmail.com>
References: <37B025F9-45D9-4424-8458-6B40D2D5A249@gmail.com>
	<4E4D42A8.4000503@gmail.com>
	<DC3AA724-559C-4129-BFFC-5AA148E9BAC4@gmail.com>
Date: Thu, 10 Nov 2011 21:02:35 +0100
X-Google-Sender-Auth: oaKN0TSWVO-4-02bWjFog1Q7pKM
Message-ID: <CAOfDtXP6xNJuEfck7hRskdXJAD0WNpfOqJUc_tnvfhW_qvyf0Q@mail.gmail.com>
Subject: Re: [Patch] Enable libzfs detection on Linux
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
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
X-List-Received-Date: Thu, 10 Nov 2011 20:02:49 -0000

Hi Zachary,

2011/9/14 Zachary Bedell <pendorbound@gmail.com>:
> FWIW, my commit comment locally for this was:
> =C2=A0* Adjusts autoconf logic to properly detect libzfs on Linux.
> =C2=A0* Includes additional headers necessary for libspl.

Excuse me if I missed something, but weren't you holding the position
that libzfs ABI was too unstable and relying on it from external
programs was a bad idea?

Recently Debian has had severe problems in this area because of this.
C.f. http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D645305

Last month I sent a proof of concept patch that implements this idea
(in "getroot for ZFS without libzfs?" thread).  Did you see this part
of the thread?

--=20
Robert Millan

