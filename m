Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XTYid-00036o-Jz
	for mharc-grub-devel@gnu.org; Mon, 15 Sep 2014 12:01:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39308)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XTYiS-0002nl-FU
	for grub-devel@gnu.org; Mon, 15 Sep 2014 12:01:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XTYiI-0001fg-1w
	for grub-devel@gnu.org; Mon, 15 Sep 2014 12:01:24 -0400
Received: from mail-lb0-x22b.google.com ([2a00:1450:4010:c04::22b]:58273)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XTYiH-0001ez-Ql
	for grub-devel@gnu.org; Mon, 15 Sep 2014 12:01:13 -0400
Received: by mail-lb0-f171.google.com with SMTP id 10so4863285lbg.30
	for <grub-devel@gnu.org>; Mon, 15 Sep 2014 09:01:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=uXve7lQEz+EQzmzFnF2kg2kK06lcNnjCFKGzZn9EXqU=;
	b=O03nmTFmz1jjqMIgDyCWB0GIQy+9FCGNEzHRFr74xvZIZgKwLX4TRxYxsYulyDy2Gx
	4x2D56wHfJX/Z7wzbYQu2jVFSJZiZ5ackDaHjCm2DDSLZoMxQ9iIkrXAObt2EQUmj4rE
	WQ7IaLUKH3QalZG5O7WqxoWea2ilTURPpvnNaAobd+9TCEsdEDRVM6XozgCi7ZUKdKFM
	WaHdk2DKgwOrNujZEziRmoYvw6Qgrj+cFGjt8RjslXdqIyIhvhjt4M8r6Gdfhc9KrWhL
	Gw7pMag4JKlEmqI6gdhOCtiUP6DDgg5/2TgKr9A4Wfmtq0nkzVEXHQjW078s+yBXcvyr
	qBDw==
X-Received: by 10.112.52.225 with SMTP id w1mr28295086lbo.44.1410796871500;
	Mon, 15 Sep 2014 09:01:11 -0700 (PDT)
Received: from opensuse.site ([37.190.69.201])
	by mx.google.com with ESMTPSA id k3sm4105658lam.41.2014.09.15.09.01.10
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 15 Sep 2014 09:01:10 -0700 (PDT)
Date: Mon, 15 Sep 2014 20:01:07 +0400
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH V2] Fix build with glibc 2.20
Message-ID: <20140915200107.48eb63a4@opensuse.site>
In-Reply-To: <1409732108-24146-1-git-send-email-raj.khem@gmail.com>
References: <1409732108-24146-1-git-send-email-raj.khem@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.23; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22b
Cc: raj.khem@gmail.com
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
X-List-Received-Date: Mon, 15 Sep 2014 16:01:33 -0000

=D0=92 Wed,  3 Sep 2014 01:15:08 -0700
Khem Raj <raj.khem@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> * grub-core/kern/emu/hostfs.c: squahes below warning
>   warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DE=
FAULT_SOURCE"
>=20
> Signed-off-by: Khem Raj <raj.khem@gmail.com>
>=20
> Upstream-Status: Submitted
> ---
>  grub-core/kern/emu/hostfs.c | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/grub-core/kern/emu/hostfs.c b/grub-core/kern/emu/hostfs.c
> index 7e725f6..823116d 100644
> --- a/grub-core/kern/emu/hostfs.c
> +++ b/grub-core/kern/emu/hostfs.c
> @@ -19,7 +19,11 @@
> =20
>  #include <config-util.h>
> =20
> +/* Legacy feature macro.*/
>  #define _BSD_SOURCE
> +/* New feature macro that provides everything _BSD_SOURCE and
> + *    _SVID_SOURCE provided and possibly more.  */
> +#define _DEFAULT_SOURCE
>  #include <grub/fs.h>
>  #include <grub/file.h>
>  #include <grub/disk.h>

Added ChangeLog and pushed.

