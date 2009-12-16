Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NKpym-0001lZ-O7
	for mharc-grub-devel@gnu.org; Wed, 16 Dec 2009 04:15:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NKpyk-0001js-QR
	for grub-devel@gnu.org; Wed, 16 Dec 2009 04:15:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NKpyg-0001iv-2g
	for grub-devel@gnu.org; Wed, 16 Dec 2009 04:15:30 -0500
Received: from [199.232.76.173] (port=42707 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NKpyf-0001io-TP
	for grub-devel@gnu.org; Wed, 16 Dec 2009 04:15:25 -0500
Received: from mail-gx0-f224.google.com ([209.85.217.224]:53037)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nancydreaming@gmail.com>) id 1NKpyf-00086a-Ko
	for grub-devel@gnu.org; Wed, 16 Dec 2009 04:15:25 -0500
Received: by gxk24 with SMTP id 24so882377gxk.6
	for <grub-devel@gnu.org>; Wed, 16 Dec 2009 01:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ooxX2d9oOlbHPqrgADwDaCi/YOwR0GQReXNoztmmmEo=;
	b=KrLN3Q3MTHBWPmJaaltdPZH4JCFNkhiivYPDX7mnrJjUj8smapKCqmrLqzge1YPyIl
	fpEiFsggW4lPEqkJqcn9z8Eu6cgd5zJFBczyC7PYGJQUF+8GKaeD5aYkjZ3VsRlckUco
	HjB7QPGNF+zdF+qbN5WiepegQgg+VX5BHzn8E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Rs22lVI+HGV8ojv9b28i6TvoFeXUncP/4sQ6/GpzAFa/jdcnKNE37WRm0EnU1p9jGr
	vHwF4T0fin6b9q2QABRYSmxe5Rz3/AdLyn3EWlpgbfUyuh/JbTF7pl5I7+4TDShXpErF
	mBqaUjooBvM9kX+qZnc2ZZJl0Q6lWjpAWnzW0=
MIME-Version: 1.0
Received: by 10.90.17.2 with SMTP id 2mr741505agq.116.1260954925059; Wed, 16 
	Dec 2009 01:15:25 -0800 (PST)
In-Reply-To: <4B28966B.4050900@gmail.com>
References: <bae050c10912160001r5236078cw72c5787143db51d3@mail.gmail.com>
	<4B28966B.4050900@gmail.com>
Date: Wed, 16 Dec 2009 17:15:24 +0800
Message-ID: <bae050c10912160115l2c50b350hefa30189578f2785@mail.gmail.com>
From: Nancy <nancydreaming@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Does grub support "nfsroot" linux kernel command line?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 16 Dec 2009 09:15:31 -0000

> I believe that is a kernel or initrd issue and not a boot issue. =A0Once =
the
> kernel is loaded, grub's job is done. =A0You would never see a kernel pan=
ic
> from grub.
>
Thanks for your information, Bruce.
Do you mind tell me weather grub 1.97 support  bootp, tftpserver
command?  any special configuration to compile those command in grub?

--=20
Best wishes,
Yu Rong Tan


