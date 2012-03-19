Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S9jTt-0000kT-EF
	for mharc-grub-devel@gnu.org; Mon, 19 Mar 2012 16:47:05 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45914)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1S9jTm-0000kC-5H
	for grub-devel@gnu.org; Mon, 19 Mar 2012 16:47:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1S9jTk-0001BC-95
	for grub-devel@gnu.org; Mon, 19 Mar 2012 16:46:57 -0400
Received: from mail-pz0-f41.google.com ([209.85.210.41]:62394)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1S9jTk-0001AB-0R
	for grub-devel@gnu.org; Mon, 19 Mar 2012 16:46:56 -0400
Received: by dadv6 with SMTP id v6so11142062dad.0
	for <grub-devel@gnu.org>; Mon, 19 Mar 2012 13:46:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=Pj53cpOEWfIAfyEayKqjgLSE+JDOJaIkqwmmLNlwhCg=;
	b=BeIW1WXsL5R/NqLZkjKkaUCpe4bdt2XAPLB/ExMFW+W3rwGQPurq5lFLQy8ATYLZ0u
	hoK4/1Fm6//8slMrKmvPI/MgfjmeEjhwrDmFsthpZFRDpEYJHEkDgXPR4Fs/iTWU7xeT
	oo5XlZ79QBFWteNIr+OnaLZX9/jWn8rXb9TvPnXt/BzPFM2CEimFh/cYGN7Ri9jEAaZ6
	zpfKgIkqNf9dqc1DIRqKDul7H3DInf9OUoXNH06O6ClurCYwZmM7nTYxtasgdRZEMgCF
	ewdzOVGHFn5bESVi2A5fCDsG+wL0mKdhtTm8FHSRD0qBZR7HF2SYHSUDvR2sg3oj+U7b
	o08g==
MIME-Version: 1.0
Received: by 10.68.225.70 with SMTP id ri6mr30577852pbc.88.1332190012952; Mon,
	19 Mar 2012 13:46:52 -0700 (PDT)
Received: by 10.68.32.73 with HTTP; Mon, 19 Mar 2012 13:46:52 -0700 (PDT)
In-Reply-To: <CAJ0EP43tibYNObqs_tjZ8=FqzP-jE7Fh=7X9n2RkzDcvK3_uWA@mail.gmail.com>
References: <CAJ0EP43tibYNObqs_tjZ8=FqzP-jE7Fh=7X9n2RkzDcvK3_uWA@mail.gmail.com>
Date: Mon, 19 Mar 2012 20:46:52 +0000
Message-ID: <CAFMg86skipN_DiG-Zd5WfkgJ5wpyXhSkLKDzHXSm1d-pAjBGjQ@mail.gmail.com>
Subject: Re: grub-mkconfig_lib fails to detect sort -V option
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.210.41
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
X-List-Received-Date: Mon, 19 Mar 2012 20:47:03 -0000

On 13 March 2012 03:32, Mike Gilbert <floppym@gentoo.org> wrote:
> With the release of linux-3.2.10, I found grub-mkconfig is improperly
> sorting my kernels.
>
> Generating grub.cfg ...
> Found linux image: /boot/vmlinuz-3.2.9
> Found linux image: /boot/vmlinuz-3.2.9.old
> Found linux image: /boot/vmlinuz-3.2.8
> Found linux image: /boot/vmlinuz-3.2.8.old
> Found linux image: /boot/vmlinuz-3.2.7
> Found linux image: /boot/vmlinuz-3.2.7.old
> Found linux image: /boot/vmlinuz-3.2.6
> Found linux image: /boot/vmlinuz-3.2.5
> Found linux image: /boot/vmlinuz-3.2.10
>
> It looks like a simple typo in grub-mkconfig_lib. Patch below.
>
>
> =3D=3D=3D modified file 'util/grub-mkconfig_lib.in'
> --- util/grub-mkconfig_lib.in =A0 2012-03-04 22:13:16 +0000
> +++ util/grub-mkconfig_lib.in =A0 2012-03-13 03:31:29 +0000
> @@ -193,7 +193,7 @@
> =A0 =A0 no)
> =A0 =A0 =A0 LC_ALL=3DC sort -n;;
> =A0 =A0 *)
> - =A0 =A0 =A0if sort -v </dev/null > /dev/null 2>&1; then
> + =A0 =A0 =A0if sort -V </dev/null > /dev/null 2>&1; then
> =A0 =A0 =A0 =A0 version_sort_sort_has_v=3Dyes
> =A0 =A0 =A0 =A0LC_ALL=3DC sort -V
> =A0 =A0 =A0 else

Replacing "sort -n" with "sort -V" in
/usr/local/lib/grub/grub-mkconfig_lib fixed this issue for me (with
Fedora kernels).

I was wondering if this fix will go into the upcoming grub 2.0.0?

