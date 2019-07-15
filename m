Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hn7XM-0000U5-UR
	for mharc-grub-devel@gnu.org; Mon, 15 Jul 2019 16:25:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56265)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <pozharovartyom@gmail.com>) id 1hn7XK-0000Ty-Ph
 for grub-devel@gnu.org; Mon, 15 Jul 2019 16:25:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pozharovartyom@gmail.com>) id 1hn7XJ-000221-Oi
 for grub-devel@gnu.org; Mon, 15 Jul 2019 16:25:26 -0400
Received: from mail-yb1-xb32.google.com ([2607:f8b0:4864:20::b32]:38144)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pozharovartyom@gmail.com>)
 id 1hn7XJ-000217-KN
 for grub-devel@gnu.org; Mon, 15 Jul 2019 16:25:25 -0400
Received: by mail-yb1-xb32.google.com with SMTP id j199so6632127ybg.5
 for <grub-devel@gnu.org>; Mon, 15 Jul 2019 13:25:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=BxWwVaINgVzurbKxhAkB+8dsNfqCACSGD+tqp2eiV50=;
 b=DDD5okn3oZJTlbgDRFKkXk+3H34UC7/Hmj3YiOzR32ShJukJq0ZdSFb7uCZXybAC9I
 aSJyXqwd3AsyEShHNZWOQL4mZ/L6CaQDJgCd/bt00MebdXjqngsUxXXOkl8J5G9a+AN7
 RHVA8g20r5PgV3w5xgpQcdDRP7gIqEuIv6CPOurtk0epy+VAIkNkc8vHfoWHW+EMOlWE
 viR514IHwY5CVZqJq+P6DiCUASxWkliHcKrF5yalxLSV/wCvbBfvZRUD0T8GOJCpPrPS
 34Ac75Pv52p+oJ0C9a5AUI92gWORByb7kuuHi1DrniTmN2bgOyv09FzVfV6UwduOOsiF
 3XpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=BxWwVaINgVzurbKxhAkB+8dsNfqCACSGD+tqp2eiV50=;
 b=HxNZp5JTFNarBv0UwfFmvv3LnIPTBs6WXXj0scLgTRrWuTTtOBjqyBjjgYFR8iY/LF
 dKBrZX7gM3SKz7RQRd08mIvzbBMO5MoqNcSUhw/BPmlYaOxECErBjnuwbeuKqgK0jTAD
 WmfWQd60zpO5b/Wz+7IbV+kfQ/5tH3/HN7MF8vLOMZX6XtKh2ozNkGLqxNh1/tYsbLMi
 RotVNz7nYnrqfnAgzLokxo+nzdZdtNJ4WcUGBf+DUbW/d2ix46mPQc/7VDCxbCPXNtO8
 xyxg3uOdkVviPICceMP3Bwi+W8IciTxVdm5JZ2b7iNablWBNjgMsHoZ/r+R9xMVSwY5J
 wKfQ==
X-Gm-Message-State: APjAAAXDaOLy0eh0mA3ey2kthCnZ3/sGGRVDeCKuVhGfw10U9zfJ2ATm
 N/yKKZ7c9YAg0oxgvG1LqL4sfpbZdSlwcTx6DTSSNN4HLqU=
X-Google-Smtp-Source: APXvYqwd8588OF+Z/rSrKLTL5QTT8RgQC2eKPyqp4yHcVwO9V6O0mQw6zlwxVDWnuDDRdxVJrey+SMsc9AEY5xnufGw=
X-Received: by 2002:a25:5744:: with SMTP id l65mr12186084ybb.467.1563222323200; 
 Mon, 15 Jul 2019 13:25:23 -0700 (PDT)
MIME-Version: 1.0
From: Artyom Pozharov <pozharovartyom@gmail.com>
Date: Mon, 15 Jul 2019 23:25:11 +0300
Message-ID: <CANrL=y9yHdmaYQLC5FffiC80JE2KO4QrBWjygAtYWspzw0Z1hA@mail.gmail.com>
Subject: GRUB bug with UEFI mode on HP 250 G6 Notebook
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000478648058dbe0f72"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::b32
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 15 Jul 2019 20:25:27 -0000

--000000000000478648058dbe0f72
Content-Type: text/plain; charset="UTF-8"

Hello, GRUB2 Developers. I noticed the critical error with GRUB-installer
package. Please, take attention to it. I can't install GNU/Linux
distributions in UEFI, because this error appears. There are no problems
with BIOS-compability mode. Thanks in advance!
https://bugs.launchpad.net/ubuntu/+source/grub-installer/+bug/1835664
Yours sincerely, Artyom!

--000000000000478648058dbe0f72
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hello, GRUB2 Developers. I=20
noticed the critical error with GRUB-installer package. Please, take=20
attention to it. I can&#39;t install GNU/Linux distributions in UEFI, becau=
se this error appears. There are no problems with BIOS-compability mode. Th=
anks in advance!=C2=A0<a href=3D"https://bugs.launchpad.net/ubuntu/+source/=
grub-installer/+bug/1835664" target=3D"_blank">https://bugs.launchpad.net/u=
buntu/+source/grub-installer/+bug/1835664</a></div><div>Yours sincerely, Ar=
tyom!<br></div><div class=3D"gmail_quote">
</div></div>

--000000000000478648058dbe0f72--

