Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OVjML-00029V-0o
	for mharc-grub-devel@gnu.org; Mon, 05 Jul 2010 06:57:09 -0400
Received: from [140.186.70.92] (port=42822 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OVjMI-00029N-DD
	for grub-devel@gnu.org; Mon, 05 Jul 2010 06:57:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OVjMH-0001Lc-49
	for grub-devel@gnu.org; Mon, 05 Jul 2010 06:57:06 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:50126)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OVjMG-0001K3-W4
	for grub-devel@gnu.org; Mon, 05 Jul 2010 06:57:05 -0400
Received: by wwb17 with SMTP id 17so1041711wwb.0
	for <grub-devel@gnu.org>; Mon, 05 Jul 2010 03:57:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=eE7a4URWeYFvnQITEXmmmmvScsDxIdUSmNLJxUbu8sQ=;
	b=h8FC9YufPxN8Tso2M4T+AmGfkAkkO5IUaarj7N13DNJGOXIVT3KQb0xfKW41POQ4hl
	qr3v+AKzB+zafw2yIRnQoeEzb6wy2svnS9arURbqT0BjN7kAJgxhHat974f/PM8HRvkx
	jsJxoNYsCTvY5FRdh3u3GGhqX34j+RMQ60Nmw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=mc0q5FfWGORJsdYy1FtHU/3SqVHq8t9KALbHemC0f1rYOHjkjjFlfnqjH9CPVmSuVl
	86W+sO4wL/5zXEWlkzSBNyWsVhS52gTtdomy66x7dQq/o8eQCOPapQaGFAVKVLhvj29Z
	kCRLn1Tbv4RxbWVnp1KQVIhobL5JcokXYz61c=
MIME-Version: 1.0
Received: by 10.227.147.83 with SMTP id k19mr3159753wbv.223.1278327423351; 
	Mon, 05 Jul 2010 03:57:03 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.13.16 with HTTP; Mon, 5 Jul 2010 03:57:03 -0700 (PDT)
In-Reply-To: <4C2F8DE2.2080409@gmail.com>
References: <63A4C2F2B04E2948B033568534F6C9C578E3D737EE@GVW1095EXB.americas.hpqcorp.net>
	<4C2CEFAB.8090308@gmail.com>
	<63A4C2F2B04E2948B033568534F6C9C578E408CA3E@GVW1095EXB.americas.hpqcorp.net>
	<4C2F8DE2.2080409@gmail.com>
Date: Mon, 5 Jul 2010 12:57:03 +0200
X-Google-Sender-Auth: aMiBZHTuaLdnSorr2c8D8vc_k-Q
Message-ID: <AANLkTik9R9Kl7YZShsgF4Zp4F_d8YYuYZPTFHEsrIBax@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 and hybrid MBR booting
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
X-List-Received-Date: Mon, 05 Jul 2010 10:57:07 -0000

2010/7/3, Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Using GUID in GPT to locate the embedded zone would be good but it has
> nothing to do with this standard. Robert made some work in this
> direction but never finished (he wrote MBR but not some required changes
> to diskboot.img) and nobody picked up his work.

If you refer to my "GPT MBR", it was mostly a proof of concept.  I
didn't really have plans for it.  I tend to think setting things up at
install time is more suitable than doing a search every time (and 440
bytes don't give a lot of flexibility...).

Also, HPA persuaded me that since he was going to work on standarising
his handover protocol, and my "GPT MBR" experiment overlapped with it,
I would obselete it to avoid conflict.

