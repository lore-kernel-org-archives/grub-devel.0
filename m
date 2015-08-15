Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZQWEb-0002Bw-M3
	for mharc-grub-devel@gnu.org; Sat, 15 Aug 2015 03:50:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33468)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mark@markelee.com>) id 1ZQWEY-0002Bp-G0
	for grub-devel@gnu.org; Sat, 15 Aug 2015 03:50:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mark@markelee.com>) id 1ZQWEV-0006xG-7u
	for grub-devel@gnu.org; Sat, 15 Aug 2015 03:50:30 -0400
Received: from mail-qg0-f48.google.com ([209.85.192.48]:34910)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mark@markelee.com>) id 1ZQWEV-0006xC-3l
	for grub-devel@gnu.org; Sat, 15 Aug 2015 03:50:27 -0400
Received: by qgj62 with SMTP id 62so65676952qgj.2
	for <grub-devel@gnu.org>; Sat, 15 Aug 2015 00:50:25 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:from:to:subject:date:message-id:organization
	:user-agent:in-reply-to:references:mime-version:content-type;
	bh=vgWDEnXrXXOOJSOJtOMe+3BWnQ3On361Bs3bm84ZCrs=;
	b=QkAKEgJG6xBivvlPbcS8DhnIPFAP30slL3eVwByln06BMnH3IP6SnvDsFGi9KUqpDn
	uuaNlUP6XWPdpYDPQqSzPUJVnwVjYB4RnHm9I31MGBgXTTGN1JIgzrNq1kvYxgZHTlyE
	VVy2evrFZvIYbZd5rV+y+o754njA5lhNUE+dwPAKqgM9JstiZlmejifvlff7652jmegG
	ZwkNivU9iW4XXKIUmm5L8FfvAUk1q6SYMwwxCw/xgYbhND14RzP/X3fh9B1Ap7DaupoY
	WEx91kH5KpLokJ2O5ptzRhZX8Ihr9A82NtKimi5NFUUuayoS8hI+4jQeoYFmNsltN9ae
	o/Ww==
X-Gm-Message-State: ALoCoQmunM3S/6JbkHPjABfSAPHjwMVUGN1UzTTRUp/qMofx1M0ra+iVxvToi61oR0HMEQshf0KI
X-Received: by 10.140.98.247 with SMTP id o110mr24810326qge.19.1439625025768; 
	Sat, 15 Aug 2015 00:50:25 -0700 (PDT)
Received: from melech-hp.localnet (cpe-69-203-11-147.nyc.res.rr.com.
	[69.203.11.147])
	by smtp.gmail.com with ESMTPSA id 77sm4475810qhw.4.2015.08.15.00.50.24
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 15 Aug 2015 00:50:24 -0700 (PDT)
From: Mark Lee <mark@markelee.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Kernel panics (in QEMU) when booting with GRUB2 + OVMF + QEMU.
Date: Sat, 15 Aug 2015 03:50:21 -0400
Message-ID: <1592307.n7SVI7QLvc@melech-hp>
Organization: Lee Consultations
User-Agent: KMail/4.14.10 (Linux/4.1.4-1-ARCH; KDE/4.14.10; x86_64; ; )
In-Reply-To: <55CEDC63.7010604@gmail.com>
References: <16954915.kKtRLGMXJZ@melech-hp> <55CEDC63.7010604@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1561285.jD4ahpDLOC";
	micalg="pgp-sha256"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.192.48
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
X-List-Received-Date: Sat, 15 Aug 2015 07:50:31 -0000

--nextPart1561285.jD4ahpDLOC
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"

On Saturday, August 15, 2015 09:29:55 AM Andrei Borzenkov wrote:
> Once kernel is loaded, GRUB task is over. Why do you think it is GRUB issue?

This seems to only occur when using GRUB + OVMF + QEMU. Transferring test.img 
to a disk and booting it in hardware UEFI is fine.

Regards,
Mark

--nextPart1561285.jD4ahpDLOC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EABEIAAYFAlXO7z0ACgkQZ/Z80n6+J/a7ywD/YAkfsRxMYjCmwx2GtKHBzcUN
e/yODLR2rdidVLB2W80A/39P8tro/+ADowm5+I7x2opitzN5ZnYmMJTPVcB1JSlb
=ZpL2
-----END PGP SIGNATURE-----

--nextPart1561285.jD4ahpDLOC--


