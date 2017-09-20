Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1duf4V-0005JZ-Mm
	for mharc-grub-devel@gnu.org; Wed, 20 Sep 2017 09:29:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38206)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <inisider@gmail.com>) id 1duf4T-0005HF-45
	for grub-devel@gnu.org; Wed, 20 Sep 2017 09:29:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <inisider@gmail.com>) id 1duf4S-0005sR-F9
	for grub-devel@gnu.org; Wed, 20 Sep 2017 09:29:45 -0400
Received: from mail-io0-x232.google.com ([2607:f8b0:4001:c06::232]:46063)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <inisider@gmail.com>) id 1duf4S-0005pK-Be
	for grub-devel@gnu.org; Wed, 20 Sep 2017 09:29:44 -0400
Received: by mail-io0-x232.google.com with SMTP id g32so4091041ioj.2
	for <grub-devel@gnu.org>; Wed, 20 Sep 2017 06:29:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=01bwcRhTJz5g6k1SAmUaoIMkHofC6ONgPeAc2Ol1Ctc=;
	b=bWRxhAwk9vwqD0MPuxAduQkmM9qAIXj/BXTAP2cFd1RYkQ00/PVjliggjE+9aZX9YN
	Ho3fMe8ZqGKxhi95o/WcNwCA1RfflAmKLOW9UO1r+96KJUzzm+0ZLVw4O/PD68FiI7z5
	Y7pd33Oy1ACVjji1VnuvFaysJbl/bgybSDVoMWso6pRxUZv6HrBPlSPEFeqVlSmVF9Ax
	LwCt7XsPBV0hTsmwhkdTyOKfvwAIe9Vt+iYc4DL/HfsQRx3nHYRdqbZoZ3tBNmT8uXml
	soHpAPAnjhiimRlIYmCjAmUyzfs8cZpImBLAGYqiWQHDJUxw7lYhY/Zf2iSJEIl+EsL5
	s9jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=01bwcRhTJz5g6k1SAmUaoIMkHofC6ONgPeAc2Ol1Ctc=;
	b=JdCqaqgntM6777LJXrBcTMvLVpoyn9imThnhk4uZjYlQU9TT5JgmDrEi/k5nHE/PVx
	gWQxaEdGMFV9hNN+NEYC0h8kqB0TfqjPCvn0CTzEb1Y8AKPXEx/yDYxavqnsFetHeznZ
	fKbnWID3qyOq3tmLjY6g5nr6STI3z0m462Us0J88Q9RsQarNm09iRF7AL4Uh9nMbva5J
	vHwyr2oTeFFmDGBryyBqwT+bmCMqWMXqnce8SFDRG9l0M+dsk9WZMPxN2rpRSRnTvdD/
	mvpqEI47BGqG2od1WsELPc+CGAK0Ous3zhVXGIvBsFs2LjACTgHOMcelaAnP8C8+NPWw
	KEmQ==
X-Gm-Message-State: AHPjjUi3o+fEvLESvCkXkv1G0AZeNVx6QMHJF43TqBcDOn0L0NjcKiXk
	Ga8tYTGg+bMpK+/i6YFrYpSP7n9WQyS0FgSWxCbMDUn+
X-Google-Smtp-Source: AOwi7QCs8+CO8Xrs6tYkNY7NlGaT1DpNMb8RGoNBCjsAnog1fLQSbOSZcELoUVrW7ZF9K/NYM53TO9xPxRmCWYWcR6E=
X-Received: by 10.107.139.215 with SMTP id n206mr6891899iod.155.1505910065474; 
	Wed, 20 Sep 2017 05:21:05 -0700 (PDT)
MIME-Version: 1.0
From: Oleksii Kurochko <inisider@gmail.com>
Date: Wed, 20 Sep 2017 12:20:54 +0000
Message-ID: <CAFgOghK3qPz0O4ijAKcXRVci+_GekzZrrPpwfBY-NF+VFw2CMQ@mail.gmail.com>
Subject: Boot 2 Linux simultineously
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="94eb2c0550828432a405599e020c"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::232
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
X-List-Received-Date: Wed, 20 Sep 2017 13:29:46 -0000

--94eb2c0550828432a405599e020c
Content-Type: text/plain; charset="UTF-8"

Hello.

I want to boot on each processor ( 2 CPUs ) Linux kernel.

By fast looking on it I did not see any SMP patches.
Is it some SMP support in the GRUB?

With best regards,
 inisider

--94eb2c0550828432a405599e020c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div><div><div>Hello.<br><br></div>I want to boo=
t on each processor ( 2 CPUs ) Linux kernel.<br></div><div><br></div><div>B=
y fast looking on it I did not see any SMP patches.</div>Is it some SMP sup=
port in the GRUB?<br></div><br></div>With best regards,<br></div>=C2=A0inis=
ider<br></div>

--94eb2c0550828432a405599e020c--

