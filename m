Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RFN4a-0001Z2-I5
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2011 05:32:00 -0400
Received: from eggs.gnu.org ([140.186.70.92]:42524)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1RFN4Y-0001Yq-Mc
	for grub-devel@gnu.org; Sun, 16 Oct 2011 05:31:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1RFN4X-0007T9-Be
	for grub-devel@gnu.org; Sun, 16 Oct 2011 05:31:58 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:43176)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1RFN4X-0007T5-7N
	for grub-devel@gnu.org; Sun, 16 Oct 2011 05:31:57 -0400
Received: by iagf6 with SMTP id f6so3884264iag.0
	for <grub-devel@gnu.org>; Sun, 16 Oct 2011 02:31:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=rm0PmLSZ6YyM2A9eqUZyilNjQ32IWDDzRPKPNXlMghk=;
	b=vwLQAk2IBcpFiYQDxdbQjBkaim55b7IF3l0uRobjhEKGqu6zv3kXk9c7mSkMMSPqIV
	Rp70L4QwahxgK7R/IOCHtEbe/JnsOsPfZUKw7a2aJxSnp48K8xt0x8NIkZlYLXnlRNRY
	S+p6VzU0ucXQycMx2pKmYmvh5Ctf8m4Bd9Czs=
MIME-Version: 1.0
Received: by 10.42.153.74 with SMTP id l10mr29321207icw.52.1318757516612; Sun,
	16 Oct 2011 02:31:56 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.42.217.74 with HTTP; Sun, 16 Oct 2011 02:31:56 -0700 (PDT)
In-Reply-To: <C36D84C7-AF74-4D0F-8EA5-98D761F2C0A1@oracle.com>
References: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>
	<CAOfDtXOFuXCsPQ3A4MrYz1+XjgQOECZqs009ackzi4V2r5=SYw@mail.gmail.com>
	<C36D84C7-AF74-4D0F-8EA5-98D761F2C0A1@oracle.com>
Date: Sun, 16 Oct 2011 11:31:56 +0200
X-Google-Sender-Auth: wpo0eO7ROdEPIl_HmO9QPI3nePY
Message-ID: <CAOfDtXPoFk7UOBvFBi4iEP1rs3aAQdNRke3Yxkk4EjDCcQB-5Q@mail.gmail.com>
Subject: Re: getroot for ZFS without libzfs?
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
X-List-Received-Date: Sun, 16 Oct 2011 09:32:00 -0000

2011/10/15 Seth Goldberg <seth.goldberg@oracle.com>:
> Hi again,
>
> =C2=A0Also: can we please retain the libzfs usage for those platforms tha=
t actually have it and that would rather use it?

What for?  libzfs is only needed for a single operation (determining
physical device list).  With my patch that operation is no longer
required.

> I can certainly understand the desire to eliminate it for platforms that =
don't have or don't want to port it, but eliminating it from all platforms =
is overkill.

It's not a portability problem.  It seems libzfs isn't really meant to
be used externally.  ABI changes without notice, there's no soname
update and no versioning information.  See:
http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D645305

--=20
Robert Millan

