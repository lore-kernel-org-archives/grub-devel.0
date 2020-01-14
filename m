Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ir9gl-00039d-22
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2020 19:04:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57637)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <paul.dagnelie@delphix.com>) id 1ir9gh-000393-WC
 for Grub-devel@gnu.org; Mon, 13 Jan 2020 19:04:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <paul.dagnelie@delphix.com>) id 1ir9gf-00012y-WB
 for Grub-devel@gnu.org; Mon, 13 Jan 2020 19:04:03 -0500
Received: from mail-vs1-xe44.google.com ([2607:f8b0:4864:20::e44]:37766)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <paul.dagnelie@delphix.com>)
 id 1ir9gf-00012S-R3
 for Grub-devel@gnu.org; Mon, 13 Jan 2020 19:04:01 -0500
Received: by mail-vs1-xe44.google.com with SMTP id x18so7122786vsq.4
 for <Grub-devel@gnu.org>; Mon, 13 Jan 2020 16:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delphix.com; s=google;
 h=mime-version:from:date:message-id:subject:to;
 bh=unpsLJUGgPt+cR+D+vR7hjflekkTb0MZMKXyRKBjAz0=;
 b=N+72+h9yzaZc7WRu4b1Yz/1evzv3RDTWLzJbQAkUnVj7YnFk+g5pR2k87iPWS4oqWl
 jIGl6QeKtJ/i9vUCMk6vO7AyrD768a8jJn7Jvqf5h+5EO+3ZVirxYekbVzWGBfseeJJC
 mceQsVurBvx+wgMwruxzTIJGJZNSifHMvMYz4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=unpsLJUGgPt+cR+D+vR7hjflekkTb0MZMKXyRKBjAz0=;
 b=EpDX/jkeeRp+ZQ5t04kg4qdWB0RqZWNm7kfVs883VlG1++ZN0h1LK6UVCrj/pzhCwt
 ESY5znb1TOH9fkGG1hobHMN3Qmak1g1VdSfXtFn1MhXXeHJGBUOWG9bzBDtcocznaMT4
 HzfPoWV0sx+tMQZOtGMTN0/BWqgZAuWWuNNiNJ0GSsSMry7eas77kuZJm96vw542TR54
 XM+eemDXj2njSPC88/6foHibz3jS6AUiFnOYaa5bn+pgMSg/Hl4JiCZuck7KYoGyGXyv
 ydU5M5FWoYhm8832RkxVXZCmVH2K+34LSQhmB3AvjjsQXVnsI9pBn1wt4W1vvRLxtURP
 Hgmw==
X-Gm-Message-State: APjAAAWdZXGGW3FSRhq3tsGYsGS+R0s/eee/8SYSzQ7BbSKK0QSVxF8M
 pK1qm7WaUNJIdWlqyp+gqhTRoXX7wX/EKIF3uaRIlH+g
X-Google-Smtp-Source: APXvYqxMubFzu1sDLK1XBVFC7TI5EJ/PP8sSGWiBKKTrQvYboYGGHSSpUAReRcQB1jNDjBBAF9CtDDZEXMlAemPpnaQ=
X-Received: by 2002:a67:89c4:: with SMTP id l187mr7459751vsd.31.1578960240349; 
 Mon, 13 Jan 2020 16:04:00 -0800 (PST)
MIME-Version: 1.0
From: Paul Dagnelie <pcd@delphix.com>
Date: Mon, 13 Jan 2020 16:03:34 -0800
Message-ID: <CAJ-UWOfEWqU+01erPbZ5OSUrjCY7XqPWtFreRU-jOPToP5erWw@mail.gmail.com>
Subject: ZFS grubenv write support
To: Grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="0000000000003dd171059c0e5403"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::e44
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
X-List-Received-Date: Tue, 14 Jan 2020 00:04:05 -0000

--0000000000003dd171059c0e5403
Content-Type: text/plain; charset="UTF-8"

Hey all,

I'm interested in trying to enable support for boot-time modification of
the grubenv file on ZFS and other non-standard filesystems that don't
necessarily work today. I have a proposed design, and I was wondering if
you all would be interested in it. I'd be implementing it and testing it
myself, my main goal was to try to make sure that after doing so, the
community would be interested in integrating it. This has the dual
advantage of allowing everyone using ZFS and other filesystems to benefit
from it, and also making it so I don't have to maintain a fork indefinitely.

The proposal is that rather than always opening the grubenv file and
reading it using the normal file API, we can add a function (or functions)
to the fs struct that allows a filesystem to advertise that it needs to use
special logic to handle writable files. Then the grubenv file can be stored
in a special location (probably one of that padding areas in the label,
which is where the FreeBSD loader stores some boot data in zfs) where it
can be written safely by the bootloader without harming the checksum tree
in ZFS. The GRUB code would need to change to invoke the special "Please
let the fs handle this writable file" logic (which would have open, read,
and write functions) for filesystems that have them available, but this
should be extensible to other CoW or sparse filesystems like BTRFS. If a
filesystem doesn't advertise that logic, GRUB would fall back to using the
currently file-based logic.

An alternative proposal that I found slightly less elegant but would
involve fewer invasive changes is to just modify the zfs grub logic to
check if it's opening the grubenv file, and if so divert to special read
and open logic that would access this padding area. This would involve
hardcoding the grubenv file name in the ZFS code, but I figured I would
mention it as a possibility in case it was preferred for other reasons.

Do people have thoughts or opinions about this concept and this design? I
would greatly appreciate any feedback or thoughts on alternative
approaches. Thank you for your time and attention!

-- 
Paul Dagnelie

--0000000000003dd171059c0e5403
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hey all,</div><div><br></div><div>I&#39;m interested =
in trying to enable support for boot-time modification of the grubenv file =
on ZFS and other non-standard filesystems that don&#39;t necessarily work t=
oday. I have a proposed design, and I was wondering if you all would be int=
erested in it. I&#39;d be implementing it and testing it myself, my main go=
al was to try to make sure that after doing so, the community would be inte=
rested in integrating it. This has the dual advantage of allowing everyone =
using ZFS and other filesystems to benefit from it, and also making it so I=
 don&#39;t have to maintain a fork indefinitely.</div><div><br></div><div>T=
he proposal is that rather than always opening the grubenv file and reading=
 it using the normal file API, we can add a function (or functions) to the =
fs struct that allows a filesystem to advertise that it needs to use specia=
l logic to handle writable files. Then the grubenv file can be stored in a =
special location (probably one of that padding areas in the label, which is=
 where the FreeBSD loader stores some boot data in zfs) where it can be wri=
tten safely by the bootloader without harming the checksum tree in ZFS. The=
 GRUB code would need to change to invoke the special &quot;Please let the =
fs handle this writable file&quot; logic (which would have open, read, and =
write functions) for filesystems that have them available, but this should =
be extensible to other CoW or sparse filesystems like BTRFS. If a filesyste=
m doesn&#39;t advertise that logic, GRUB would fall back to using the curre=
ntly file-based logic.<br><br></div><div>An alternative proposal that I fou=
nd slightly less elegant but would involve fewer invasive changes is to jus=
t modify the zfs grub logic to check if it&#39;s opening the grubenv file, =
and if so divert to special read and open logic that would access this padd=
ing area. This would involve hardcoding the grubenv file name in the ZFS co=
de, but I figured I would mention it as a possibility in case it was prefer=
red for other reasons.<br><br></div><div>Do people have thoughts or opinion=
s about this concept and this design? I would greatly appreciate any feedba=
ck or thoughts on alternative approaches. Thank you for your time and atten=
tion!<br></div><div><br>-- <br><div dir=3D"ltr" class=3D"gmail_signature" d=
ata-smartmail=3D"gmail_signature"><div dir=3D"ltr">Paul Dagnelie<br></div><=
/div></div></div>

--0000000000003dd171059c0e5403--

