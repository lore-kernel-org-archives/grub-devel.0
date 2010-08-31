Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqR9P-0007Tn-Vo
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 09:45:24 -0400
Received: from [140.186.70.92] (port=46829 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqR9N-0007QD-Ba
	for grub-devel@gnu.org; Tue, 31 Aug 2010 09:45:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OqR9M-0002s2-9D
	for grub-devel@gnu.org; Tue, 31 Aug 2010 09:45:21 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:50917)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OqR9M-0002ra-46
	for grub-devel@gnu.org; Tue, 31 Aug 2010 09:45:20 -0400
Received: by ewy28 with SMTP id 28so4493197ewy.0
	for <grub-devel@gnu.org>; Tue, 31 Aug 2010 06:45:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=xCfAiMRNLDshatTaVyr8WYpAsxZLpRPFcpQbaxVWSzU=;
	b=GRLcm5yAjMsIUw3LviO/f2XdlqeRADEXnfGTKZcsyynoPoJyvXrAAIis1Q5uHt+X2q
	+bqZKs9DUhd/VxHNLLNe1XRDfra1mQrMzeHJo+4bQnDnF5IY21pYj0OQL78tnq7Zfj57
	h/W9QUvrfxnW/mNmdEI6rQdb/Iia2l/q0gC5k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=JWpoMc1Feh7PiQ8mFX24sybex8UQAQjMGKM82cC0bBzECoZVIkTqnqGBm3Hom40YQR
	G2JjyhOGI/9+2PL7gowrfZP/uJ5EiWvD/N0ADq+3yOMCg657vOWeqoEhwjGSQax442q7
	/x4e32uAtj0M3HXMvtb+70mWV9srvgBQUmTSI=
MIME-Version: 1.0
Received: by 10.213.17.195 with SMTP id t3mr9648932eba.61.1283262318029; Tue,
	31 Aug 2010 06:45:18 -0700 (PDT)
Received: by 10.14.127.67 with HTTP; Tue, 31 Aug 2010 06:45:17 -0700 (PDT)
In-Reply-To: <20100831105840.GW21862@riva.ucam.org>
References: <20100831105840.GW21862@riva.ucam.org>
Date: Tue, 31 Aug 2010 19:15:17 +0530
Message-ID: <AANLkTik8hGmHvJHmFqJSf8=ie-vL8WTDRk9RsFPXefRq@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Detect other software using embedding area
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
X-List-Received-Date: Tue, 31 Aug 2010 13:45:22 -0000

On Tue, Aug 31, 2010 at 4:28 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
>
> +struct embed_signature
> +{
> + =A0const char *signature;
> + =A0int signature_len;
> +};
> +

It seems this cannot take care of cases where signature starts at some
byte offset in a sector, isn't it?




--=20
bvk.chaitanya

