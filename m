Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RrBjW-0005uz-SD
	for mharc-grub-devel@gnu.org; Sat, 28 Jan 2012 12:06:34 -0500
Received: from eggs.gnu.org ([140.186.70.92]:49687)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1RrBjU-0005lq-9I
	for grub-devel@gnu.org; Sat, 28 Jan 2012 12:06:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1RrBjS-0006gZ-F2
	for grub-devel@gnu.org; Sat, 28 Jan 2012 12:06:32 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:60844)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1RrBjS-0006gH-6M
	for grub-devel@gnu.org; Sat, 28 Jan 2012 12:06:30 -0500
Received: by iadk27 with SMTP id k27so4333720iad.0
	for <grub-devel@gnu.org>; Sat, 28 Jan 2012 09:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vanadac.com; s=google;
	h=mime-version:x-originating-ip:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=BE97NG94x7zKn3HXEYTgYsslA5ot9hFN6Z4zuXUPNmk=;
	b=VGX7CWLZGJ9d6Yde9YNgtDkwFJvJvRdAh4FeOYq9SRo9q5BwVNbzGd22T2+prdI9tY
	GJ5w6tLfz3/IIkAWzQUPfBnD3c38YQo5Obbl9HbhvVB/fxVrBV58+h2JyGN6J4e/cpqM
	AsbSbHpBI2Jv7+KScj/6i0460pewS8H+KkzS8=
MIME-Version: 1.0
Received: by 10.50.185.197 with SMTP id fe5mr11320556igc.10.1327770388663;
	Sat, 28 Jan 2012 09:06:28 -0800 (PST)
Received: by 10.50.34.225 with HTTP; Sat, 28 Jan 2012 09:06:28 -0800 (PST)
X-Originating-IP: [99.74.253.20]
In-Reply-To: <1327769447.9477.126.camel@watermelon.coderich.net>
References: <A304D3F4-D71E-4B50-AF4C-3008327FE7A9@gmail.com>
	<4E838F85.6060001@gmail.com>
	<1326973014.6387.224.camel@watermelon.coderich.net>
	<4F1C1ABD.1010303@gmail.com>
	<C2AFC8B8-54EC-4D2C-824D-C01B2070DBF6@gmail.com>
	<1327719035.9477.68.camel@watermelon.coderich.net>
	<4F23EF3C.9050407@gmail.com>
	<1327769447.9477.126.camel@watermelon.coderich.net>
Date: Sat, 28 Jan 2012 11:06:28 -0600
Message-ID: <CAPbcu1NKih2n4+T7F+kd9kGCLTk4vNkAGC8eh0iwVK4yWT4Rmw@mail.gmail.com>
Subject: Re: [Patch] Robustly search for ZFS labels & uberblocks
From: Darik Horn <dajhorn@vanadac.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Sat, 28 Jan 2012 17:06:33 -0000

2012/1/28 Richard Laager <rlaager@wiktel.com>:
> I tried to apply your patch to revision 3781 and got this:
>
> util/grub-setup.c:541:12:
> =A0 =A0error 'struct grub_fs' has no member named 'blocklist_install'

This is not caused by the proposed zfs patch.  The grub trunk fails to
build on Debian, Ubuntu, and OpenIndiana.

Which grub branch or which distribution should we use for testing?

--=20
Darik Horn <dajhorn@vanadac.com>

