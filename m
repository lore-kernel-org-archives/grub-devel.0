Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4bkS-0002ff-Ld
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2011 12:26:28 -0400
Received: from [140.186.70.92] (port=43571 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4bkQ-0002Zm-0E
	for grub-devel@gnu.org; Tue, 29 Mar 2011 12:26:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1Q4bkO-000769-Qw
	for grub-devel@gnu.org; Tue, 29 Mar 2011 12:26:25 -0400
Received: from mail-qy0-f169.google.com ([209.85.216.169]:43242)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1Q4bkO-000760-NR
	for grub-devel@gnu.org; Tue, 29 Mar 2011 12:26:24 -0400
Received: by qyk2 with SMTP id 2so2424315qyk.0
	for <grub-devel@gnu.org>; Tue, 29 Mar 2011 09:26:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=EVtH62DzV8vn+ec3egil5T1BNnd/2HK0sbTvRz7cATQ=;
	b=BW9XxOUzwvkOoGjLqXLw1/iCBkqyjDWaIMW9obp5GTD1LVO4CWmUenWDEWyJwYF5sk
	PUZBHmh6LYw2SlxdeJfMuJaV68NZJE3ON/RA40tINcrQfGK4qMa82xa6FVzd6GdxEI3d
	vvGaCCvIDf3+fzjpqkFsxj4ntRhbFFhkWoGC0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=IamRNAGoVoUNNL0j0P00bc9ld2a+ZrRneC1qr5QmHEUopEvcDfLklzLgPBYmFexPnt
	1FCDRtLVHEmcdJg3LKAhBHliqIPgO8SOstjw/TReNzwfevBBRR3ANbcXXh5H8J1e0f0Y
	dzokbTafr57nz3CPIKu6sCIg11xH6BEIVZ0R0=
MIME-Version: 1.0
Received: by 10.229.51.134 with SMTP id d6mr4693279qcg.89.1301415983309; Tue,
	29 Mar 2011 09:26:23 -0700 (PDT)
Received: by 10.229.77.221 with HTTP; Tue, 29 Mar 2011 09:26:23 -0700 (PDT)
In-Reply-To: <20110329124031.GK9163@riva.ucam.org>
References: <20110329124031.GK9163@riva.ucam.org>
Date: Tue, 29 Mar 2011 11:26:23 -0500
Message-ID: <AANLkTi=OBZvjjH_sW3k4xU+yUC5hL=We6ryB7s9fKFg8@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.169
Cc: Colin Watson <cjwatson@ubuntu.com>
Subject: Re: [PATCH] Improve documentation of BIOS installation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Mar 2011 16:26:27 -0000

> -@strong{Caution:} Be very careful which partition you select! =C2=A0When=
 GRUB
> -finds a BIOS Boot Partition during installation, it will automatically
> -overwrite part of it. =C2=A0Make sure that the partition does not contai=
n any
> -other data.
+@xref{BIOS installation}, for details on where the core image can be
+installed on PC systems.

I would suggest NOT moving warnings into links introduced as "for
details".  Something should be kept here, like:

( ! ) Caution: If your system has a BIOS Boot Partition, GRUB
automatic installation will overwrite it and data could be lost.  Be
sure to read @xref{BIOS installation/GPT}.

And then that section needs to also contain a simple test which users
can do to discover that they have no BIOS Boot Partition to worry
about.

Please also check whether it's more correct to say that GRUB will
automatically overwrite during installation, or GRUB will overwrite
during automatic installation.

