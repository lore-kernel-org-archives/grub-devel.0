Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dZbTy-0008G3-2T
	for mharc-grub-devel@gnu.org; Mon, 24 Jul 2017 07:25:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57238)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1dZbTw-0008Fp-3L
	for grub-devel@gnu.org; Mon, 24 Jul 2017 07:25:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1dZbTv-0001I8-9S
	for grub-devel@gnu.org; Mon, 24 Jul 2017 07:24:59 -0400
Received: from mail-it0-x232.google.com ([2607:f8b0:4001:c0b::232]:38347)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthewgarrett@google.com>)
	id 1dZbTv-0001Fc-3S
	for grub-devel@gnu.org; Mon, 24 Jul 2017 07:24:59 -0400
Received: by mail-it0-x232.google.com with SMTP id h199so33103750ith.1
	for <grub-devel@gnu.org>; Mon, 24 Jul 2017 04:24:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=Yjf2NovMxstMxemk+xXldleWMMPDcahUwUBVLZpV4l0=;
	b=mtPateZ535FYYP8cwsQHcAjvT+3c1pFt2LDRU/VNqg4EBJ8Oc4AKZ90Mp6TqF+VDsH
	CxuUZ1szaRiMNeSXe9ul5yGBAlLlSyDj345oA+DV0RxnWxKpDrMHqBn16jNQi5QNrRvn
	o+64MvIYa9cjX7jTnBgAeZMv6BcDbO6+429mcYKpCzYhnsQTKa0EZgV8hsTG8y8fJCQR
	a3s4CX1SRrmr5zQDVWp+y3Pcd/QSFvejxM2pjGHDOhlWFyjDXXvL+8JzSBp3zZ8geG4X
	kgkeucMMBYa3jcHiNdxl90lBHCbE5FBnGJhDbWQqHfbbxAm8R4VF6qGa+Wgej8itegb8
	PPhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=Yjf2NovMxstMxemk+xXldleWMMPDcahUwUBVLZpV4l0=;
	b=J/5Fmm7+iGsGHb87IH6tuv9X9wKPhhMcwNCL1Ge24GIzD95OJrglWn7xP8hXTrQpkW
	wOskOJKYn8nXpgeZwcq1FyDJHf4dszZApYG7IG6D4hqc3gnOVzo5WTievs91SS6pdWod
	ItKdn88i/aq91HHNYZRViNfj2hHdXiHUfKC0NUn/0BDbasXK6pVg9krnoJz+aNcvPPe2
	nqMzcC0z4gn8JeJIhdwlcVQr4RVln4p7XxUCMxr6JM5R8uLIXCwIaZF8SlQSW3E9DUcO
	nC1Pa4Q4f+80WT5DaSNO0ed258Kn7M7WcWLuUaG3Js7kAubfzLVLh2UTpaUDSiutiQTk
	wjDg==
X-Gm-Message-State: AIVw112FxhutqSaYFgKCKfH6t9Anv/UOuPOys2s51uqO9wTzUhuOiWd6
	PFRLsDYLqcj+2daPd/rYkIzQVOkqKeHqGio=
X-Received: by 10.36.80.201 with SMTP id m192mr6610287itb.31.1500895496329;
	Mon, 24 Jul 2017 04:24:56 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.162.148 with HTTP; Mon, 24 Jul 2017 04:24:55 -0700 (PDT)
In-Reply-To: <20170724111645.GE18932@220-128-196-69.suse.de>
References: <20170705211957.116885-1-mjg59@google.com>
	<20170705211957.116885-3-mjg59@google.com>
	<20170724111645.GE18932@220-128-196-69.suse.de>
From: Matthew Garrett <mjg59@google.com>
Date: Mon, 24 Jul 2017 12:24:55 +0100
Message-ID: <CACdnJus=Fc215ZizmAahD8ATYfJsk5rWxJZDdU9f_xdq3aUz0w@mail.gmail.com>
Subject: Re: [PATCH 2/2] Core TPM support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::232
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
X-List-Received-Date: Mon, 24 Jul 2017 11:25:01 -0000

Thanks, fixed those up.

