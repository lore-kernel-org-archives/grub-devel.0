Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cC1sK-0005bk-UQ
	for mharc-grub-devel@gnu.org; Wed, 30 Nov 2016 05:12:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42379)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cC1sJ-0005ao-Q4
	for grub-devel@gnu.org; Wed, 30 Nov 2016 05:12:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cC1sJ-0002qC-2U
	for grub-devel@gnu.org; Wed, 30 Nov 2016 05:12:27 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:33975)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bjorn.forsman@gmail.com>)
	id 1cC1sI-0002oT-Ri
	for grub-devel@gnu.org; Wed, 30 Nov 2016 05:12:27 -0500
Received: by mail-wm0-x236.google.com with SMTP id u144so52838533wmu.1
	for <grub-devel@gnu.org>; Wed, 30 Nov 2016 02:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=D89P1Dh0phxTvYZ6GDqOHXMVDxj/Kmfht7z7EEMj9x0=;
	b=ToFthr9ifyQSJeFXPjAZUIcUdc9LayNdQXtS4+11+PiMdOPB4UHOH2NuwSHSLbpv8k
	Gz+yQ/Ej+WCdxU/MjDVAucZZGAGJPsVA/NKsL5vd5Vb9oTpuTMT25Fn0CpBsUYnMowbx
	+Xga3c8Qu4S2P3+GQpv5e95gmXGBMg3kl0EQ0QQXnE41IR6AW+YFBHCX1Uj6gGPo+Oau
	5RdzufnZLBuzpowBM7DVt+WE/Gdjr0sjZTXOtQ0vpvH7/TdK8JVEFE5ToCaVN9cBRAY4
	dC2xlfJp6Lud5RQCzmbG0c1bS3mpP+FRdo4ne1Jym19JxLPpmdry0sn+zqoLkdtgvkag
	N6sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=D89P1Dh0phxTvYZ6GDqOHXMVDxj/Kmfht7z7EEMj9x0=;
	b=IHkoxAvM5GiJm2B0RubwYvw3KNWDlTqjzVPa8c4p4/ukNGP4qe8ySDR/lO1FoXggP8
	3lbwJ0a0cg0fEuZhg/MuP6qY2ly7C48+OKByHDmsT82m/X//J6byZATHDSxz2PweJ7Mk
	mhUABnZjRA1T6x3mrulGOCQ0cE1SftQrjDKg9IQ089zj7UMEQuvLN6BaQUSOMVvRSpvk
	ExODj6cmCO+z4wyiO4WgFxo76KA8eFC90l6e24OzL41mVDZB6AdjF3T1lmFgqkW9ICbD
	iH8EzqRn34LKQvB2FccnquBuv6mzWYShFVKql/5r5lDxZT2TBwTMzcbDUWSjAsZSP8WE
	z1KQ==
X-Gm-Message-State: AKaTC0157NkJvB8uicMNZli90KTx0knkEdSaZkneSuIc70mwDP8BBo+c6sa9DRe4vy/2g+t0bSW0GmGitnm15Q==
X-Received: by 10.28.133.144 with SMTP id h138mr29915616wmd.12.1480500745265; 
	Wed, 30 Nov 2016 02:12:25 -0800 (PST)
MIME-Version: 1.0
Received: by 10.80.154.97 with HTTP; Wed, 30 Nov 2016 02:12:24 -0800 (PST)
From: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Date: Wed, 30 Nov 2016 11:12:24 +0100
Message-ID: <CAEYzJUFJgPEYTHw5-JWuuJHyyhAJzgDmaPVmF6oBvYgzKpMCog@mail.gmail.com>
Subject: Why is stdint.h so little used?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::236
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Nov 2016 10:12:28 -0000

Hi all,

I see that grub has an stdint.h header in
grub-core/lib/posix_wrap/stdint.h. But hardly any code use it. Why is
that?

When projects have these custom types (e.g. grub_uint32_t) it just
makes porting more difficult IMHO. I'm currently working on a xHCI
driver for GRUB, and I'd like to use stdint.h types (where
appropriate). Any objections?

Best regards,
Bj=C3=B8rn Forsman

