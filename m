Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1i3ou4-000725-PA
	for mharc-grub-devel@gnu.org; Fri, 30 Aug 2019 17:57:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56781)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <vogesclayton@gmail.com>) id 1i3o3x-0000Rf-1j
 for grub-devel@gnu.org; Fri, 30 Aug 2019 17:04:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <vogesclayton@gmail.com>) id 1i3o3v-0007gJ-VI
 for grub-devel@gnu.org; Fri, 30 Aug 2019 17:04:04 -0400
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a]:41584)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <vogesclayton@gmail.com>)
 id 1i3o3v-0007eZ-Me
 for grub-devel@gnu.org; Fri, 30 Aug 2019 17:04:03 -0400
Received: by mail-wr1-x42a.google.com with SMTP id j16so8233423wrr.8
 for <grub-devel@gnu.org>; Fri, 30 Aug 2019 14:04:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=2VAaiFBf4o+/NHaeuP5YQ3OALF+4WVPjZMbP99lKBdk=;
 b=oCMwVCRQq+Kg6ZrG4QqA9HciD9w1PJ4q1EyzvGoYzPYje40hkK0vUqBTcUEdCthUue
 rsV+aFXaNeK9RYYwYrNulRjkTCEFQkq0UKhkY5b9FS5//OkJyXIN2V3WJp6O8DnwVI9V
 DT057fLGg8Yd0S9/DzBr5OuKgLFhgjdSipY6H4hezdUBTZBV4jj8HnhVaarsp/z8D4oG
 kQvAtlPHjEkI4tL4qPkuhZQTnPUL9gF9XUuS3zB+Ab76UkZjElv3vIKP0civYeLxlW6m
 C9vzm7QA7bmX3sRqdfTdyHZScbbYwyZ9wI01l2av5TqYleuNUuit9D6tTu1LDd4/MDwX
 o5dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=2VAaiFBf4o+/NHaeuP5YQ3OALF+4WVPjZMbP99lKBdk=;
 b=VBCje49TGXuECZbECXfB2TLCwFUTs7DYSjXic77MDvneqDLTtx6mBm22ud+oEcWhKg
 F8UP3fO47DeGMphFY4KnrBoS0+B3XAUtk8z2XZS7Hy4N4NrZpKIzoxJICK7Yp2VxuJy2
 q9mK2cE8yG+r/Ge4UbFA6CiNX/i4J3+sAo50C6wNtHILxbtN3Y6uYXyZzWT2/AlfG8yS
 CAcAukQQItND8HNjERS+v8OU/9jFobNGMHu4EpNS7P0c2lNo1BwwSyw6i+cihA51UiVN
 6hHI2yE0ssvHWNmg0uxmFBpFrCebZ4XY/02LkBINSkfHenEs5sg4XMtzGstI34Wn9+Ss
 QXRg==
X-Gm-Message-State: APjAAAWJZyDl1yP3T9FPDGGrbeIlTKO69C0kZm6EGxRR0GiCH+dDoqDe
 hBAq2zf5CvsQudu10exWr26PCXrdgiQWLQ0Xcegk4ug3xn8=
X-Google-Smtp-Source: APXvYqw9Bui+6Vvyne5+Rxxi7K7PHsYCEm6UBmwBCvlPrgJV/vS8N/PTVFS/cfaxMOaqD6GwE8uJusrS9FZDkAD/fl0=
X-Received: by 2002:a5d:4391:: with SMTP id i17mr21543491wrq.152.1567199041419; 
 Fri, 30 Aug 2019 14:04:01 -0700 (PDT)
MIME-Version: 1.0
From: Clayton Voges <vogesclayton@gmail.com>
Date: Fri, 30 Aug 2019 16:03:50 -0500
Message-ID: <CAP9r_ay77Z6FZuS-Xun4ZfEdiXMqjkLbo5aBhrvnvdsoTKXPFA@mail.gmail.com>
Subject: Error in docs
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="00000000000028007e05915bf62f"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::42a
X-Mailman-Approved-At: Fri, 30 Aug 2019 17:57:54 -0400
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
X-List-Received-Date: Fri, 30 Aug 2019 21:04:07 -0000

--00000000000028007e05915bf62f
Content-Type: text/plain; charset="UTF-8"

Hi,

I found a type error in grub's manual/document on section 16.3.19. What
action should I take to fix this?


Sincerely,

Clayton Voges

--00000000000028007e05915bf62f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi,</div><div><br></div><div>I found a type error in =
grub&#39;s manual/document on section 16.3.19. What action should I take to=
 fix this?</div><div><br></div><div><br></div><div>Sincerely,</div><div><br=
></div><div>Clayton Voges<br></div></div>

--00000000000028007e05915bf62f--

