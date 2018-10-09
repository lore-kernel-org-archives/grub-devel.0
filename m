Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g9spG-0005Mx-Kx
	for mharc-grub-devel@gnu.org; Tue, 09 Oct 2018 10:17:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41713)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1g9spC-0005Ll-Vz
	for grub-devel@gnu.org; Tue, 09 Oct 2018 10:17:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1g9sp2-0002dd-Ky
	for grub-devel@gnu.org; Tue, 09 Oct 2018 10:17:22 -0400
Received: from mail-it1-x130.google.com ([2607:f8b0:4864:20::130]:51956)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <michel.hermier@gmail.com>)
	id 1g9sp2-0002bk-Bx
	for grub-devel@gnu.org; Tue, 09 Oct 2018 10:17:16 -0400
Received: by mail-it1-x130.google.com with SMTP id 74-v6so2837369itw.1
	for <grub-devel@gnu.org>; Tue, 09 Oct 2018 07:17:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=aiMv18rVDNA595WViBx199k5r41uwrV8OIttwJ8Zd9A=;
	b=R48Igk5eEMcD6lvCJD7V5/MxexiJJsmAsuTmiYb6NHxUCuVlB7NaBTJ18QI/Fi6kIg
	uLZG4tY19m2hR8OsEwJJMo7Y9X3flX8UTmq4FBM7VAiqk3GOXyc0lzAkN424KLd9LYcF
	YSxGUIs1LLyYd1qX3rCySgoSbNGlMZt2b2LGCN96wXz7fPtEN6Y9nhDINc1fXpEzu88E
	DilS9ZQFcxUzMii2WFXwkT1nmyzV1xNsoo0W+7Yx4Qn3lC7YHrbuZf9S2ssYQZtjqL09
	4V/07NYtqFiNncGTcz6TjGftOk75h3r0SJ5BHUtSdVXaOytD0G2NqnlAokmxvgL2/WI5
	vdzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=aiMv18rVDNA595WViBx199k5r41uwrV8OIttwJ8Zd9A=;
	b=GhBj537JYA2celUGtCDaeOhg0yepY/igIYO6KY2Xbx9Idxi9lOWiGbZlKgqQvtnsm6
	HvCXcPF87hWR3aV/e2rLZmMW7HXrt+9A6edEFNvtt9M+E7hQU9HDMd3O+KBq+LRZpxTj
	L7iLOdQTrpljT6Dxefpcm/IWkUmVUxRnjNjsR9suBQ3PrUCgKw/dmrF4rh1Pi5RZKcrU
	NMTF0hrb3i+5CByZWdQ0p0PO7dooFqekIa9khp0FSdo/tOKO30rRKf4t4u24g7GowFAa
	NCKZGnsjLact+IDRF6NkBf2/8fXzR9Vl5DvSfRpPrNqB7X2tA4zvYGaIclnpOKNqz7ie
	j79Q==
X-Gm-Message-State: ABuFfogf7O71AbnelPRumzOGPveHhn6cwBbd4hwkg/DOfhsahFp2PexT
	U0oCy4kuefQrxCW0b+w/CJv0C9Pwm0cOeh5pAZtYYPEa
X-Google-Smtp-Source: ACcGV6144ryrIkD5DqTH6BmhZvlVGVH3Vn/US7oD8teewulQeN3rgOiIyHK2pHJyxCNQ1molb0J6lYC+zrJEEhTJVCI=
X-Received: by 2002:a24:9ed7:: with SMTP id
	p206-v6mr1774850itd.39.1539094632847; 
	Tue, 09 Oct 2018 07:17:12 -0700 (PDT)
MIME-Version: 1.0
References: <1538559415-6233-1-git-send-email-daniel.kiper@oracle.com>
	<1538559415-6233-6-git-send-email-daniel.kiper@oracle.com>
	<0219c5b3-b3c8-3c27-d2d4-ed04dcec3507@oracle.com>
	<20181009141153.GF4472@olila.i.net-space.pl>
In-Reply-To: <20181009141153.GF4472@olila.i.net-space.pl>
From: Michel Hermier <michel.hermier@gmail.com>
Date: Tue, 9 Oct 2018 16:17:01 +0200
Message-ID: <CAAZ5spAja2uPWuAHH_-ESnKS7RQwrH=Ysi_6Kc6k+0L_PJbO1w@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] verifiers: Rename verify module to pgp module
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Philipson <ross.philipson@oracle.com>, eric.snowberg@oracle.com,
	phcoder@gmail.com, 
	javierm@redhat.com, leif.lindholm@linaro.org, dpsmith.dev@gmail.com, 
	kanth.ghatraju@oracle.com, jonmccune@google.com, keng-yu.lin@hpe.com, 
	mjg59@srcf.ucam.org, philip.b.tricca@intel.com
Content-Type: multipart/alternative; boundary="000000000000dde07c0577cc64fb"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::130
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
X-List-Received-Date: Tue, 09 Oct 2018 14:17:29 -0000

--000000000000dde07c0577cc64fb
Content-Type: text/plain; charset="UTF-8"

This is to be expected. Patch file format is dumb and doesn't know about
files moving.

--000000000000dde07c0577cc64fb
Content-Type: text/html; charset="UTF-8"

<div dir="auto">This is to be expected. Patch file format is dumb and doesn&#39;t know about files moving.</div>

--000000000000dde07c0577cc64fb--

