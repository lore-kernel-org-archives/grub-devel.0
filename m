Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kZWW8-0004yf-HE
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2020 04:52:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:49974)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1kZWW6-0004xu-8j
 for grub-devel@gnu.org; Mon, 02 Nov 2020 04:52:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:53208)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1kZWW3-0007wD-DF
 for grub-devel@gnu.org; Mon, 02 Nov 2020 04:52:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1604310757;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:autocrypt:autocrypt;
 bh=1GWMtknyFisfgbzfhuxmH658WrFYYOe52mTmyXIodtg=;
 b=XLqioV2Bh2UymQBqJF1qcX5tBbG6vdMHHlc+ogYHmoMhxKGKOkBz08UMHlWpoN+m4Dvr8k
 OBLOZRB5d6sJEtcvZ/lLVgupndEj7RzvaDlUviNsM1bG1PK4uDnlFzuC1NNCy3AA8HUrQv
 ffm/Pmu+ynRrAe9AYizb0opTAnXycuE=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-457-xrQyOdwtNv-B-NU-hdPD7w-1; Mon, 02 Nov 2020 04:52:33 -0500
X-MC-Unique: xrQyOdwtNv-B-NU-hdPD7w-1
Received: by mail-wm1-f72.google.com with SMTP id e15so1694990wme.4
 for <grub-devel@gnu.org>; Mon, 02 Nov 2020 01:52:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:to:from:autocrypt:subject:message-id:date
 :user-agent:mime-version;
 bh=eSK5Lg4AG5gNFpxtzdSLIoX/tDEuC7SQJxN/jCpnKFM=;
 b=agsQBteb58/raOF/k6cIIWWmJKZMoUVTFpZXswFikicpS1Nqz4ifxrq+SP/dciyOKZ
 oj2yX+sWhj16E6jEuIkeUcxu31A7pt9E6i+wJ3BtpsSTQsKsF5HidXSu4Lvnc3K7wCGD
 F+0FJu894pXWqTfI0ctQFlTIjclASDCgdekJ8YPjCGyYbMLPvqXxNiZixAJUAtVp12oQ
 pmcGh+rcn6X5h0BscA8c2zBM2cbIJR45anpmVQ1bAUnKF4wYn5Lp9GmppCpPYndsX94+
 R2wShUMxCEsO+QDMyZYVL0J6RLJkpz6+7NMFuF5qFuRSLzrzK/AJnh1T2M6GDJ51wczz
 a9ew==
X-Gm-Message-State: AOAM533/7DP9GVql0OVfOIjGGXhLVSaNBQwMy0CXjYclaU5nIGjktaPP
 JeWmHJtIGJXchWhg5/bdTWYSWLoyRgCMfTTDScMUinddOEhztMMpZqll84iYPbkOf1AK4t1iXVN
 i71Y9TJuH7P0=
X-Received: by 2002:a1c:9c41:: with SMTP id f62mr16493565wme.23.1604310751991; 
 Mon, 02 Nov 2020 01:52:31 -0800 (PST)
X-Google-Smtp-Source: ABdhPJwkzyerPIJJ5AKcwGN95WruQlKGY/NHJOVYDQNSmxhv1uRdB3+IpQ7ZK4cAq3IGqqpYUyKhAA==
X-Received: by 2002:a1c:9c41:: with SMTP id f62mr16493550wme.23.1604310751785; 
 Mon, 02 Nov 2020 01:52:31 -0800 (PST)
Received: from ?IPv6:2a01:e0a:356:53a0:cc42:daba:7ece:9ffd?
 ([2a01:e0a:356:53a0:cc42:daba:7ece:9ffd])
 by smtp.gmail.com with ESMTPSA id u202sm15196185wmu.23.2020.11.02.01.52.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 02 Nov 2020 01:52:30 -0800 (PST)
To: grub-devel@gnu.org
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
Autocrypt: addr=rmetrich@redhat.com; keydata=
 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
 jO+gPcsSeCldsFo=
Subject: Non-functional at_keyboard
Message-ID: <b9a1f4e6-7702-6c1f-c61b-be6afbff1ccc@redhat.com>
Date: Mon, 2 Nov 2020 10:52:30 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.3.1
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rmetrich@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="s292Ag1l8jsPEBSTBaNrmqudKPz2qhO4R"
Received-SPF: pass client-ip=216.205.24.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/11/02 01:33:03
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Mon, 02 Nov 2020 09:52:47 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--s292Ag1l8jsPEBSTBaNrmqudKPz2qhO4R
Content-Type: multipart/mixed; boundary="kIWGzqH6TuBjMgfjnZadRd9BzMDfdDCDt";
 protected-headers="v1"
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Message-ID: <b9a1f4e6-7702-6c1f-c61b-be6afbff1ccc@redhat.com>
Subject: Non-functional at_keyboard

--kIWGzqH6TuBjMgfjnZadRd9BzMDfdDCDt
Content-Type: multipart/mixed;
 boundary="------------6D08C4062B2CC6A9023372E4"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------6D08C4062B2CC6A9023372E4
Content-Type: multipart/alternative;
 boundary="------------FDC0071284A7244042E2E9CC"

--------------FDC0071284A7244042E2E9CC
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi there,

A french Red Hat customer reported that in Legacy mode (the code isn't=20
used with UEFI), immediately after switching |terminal_input| to=20
|at_keyboard|, the keyboard was just not usable due to invalid key mappings=
.
This happens on various laptop models from various manufacturers with=20
French keyboards, but should also happen with any keyboard layout.

I could reproduce this as well on my Lenovo T460 which has a French=20
keyboard, but not on a QEMU/KVM.

After adding debugging, I could find out that the value=20
|ps2_state.current_set| is hardcoded to *1* due to having the following=20
piece of code with |USE_SCANCODE_SET| set to 0:

|#if !USE_SCANCODE_SET grub_dprintf ("atkeyb", "set_scancodes: forcing=20
current_set =3D 1\n"); ps2_state.current_set =3D 1; return; #else |

The |USE_SCANCODE_SET| is set to 0 due to this:


#if defined (GRUB_MACHINE_MIPS_LOONGSON) || defined (GRUB_MACHINE_QEMU)=20
|| defined (GRUB_MACHINE_COREBOOT) || defined (GRUB_MACHINE_MIPS_QEMU_MIPS)
#define USE_SCANCODE_SET 1
#else
#define USE_SCANCODE_SET 0
#endif


If I make sure USE_SCANCODE_SET is always defined to 1, causing the rest=20
of the set_scancodes() function to execute, which I understand is some=20
kind of "auto-detection" of the set to use, I can see that on my laptop=20
the |current_set| should be set to *2*, and this effectively fixes the=20
issue:
Keys pressed map to expected keys (e.g. without loading a FR keymap, |a|=20
maps to |q|, |z| to |w|, |e| is kept as is, etc.).

After loading the FR keymap, a maps to a, etc., as expected.

Could someone explain why this |USE_SCANCODE_SET| is set to 0, hence=20
current_set hardcoded for real x86_64 hardware?

See also https://github.com/rhboot/grub2/pull/74 implementing the=20
debugging and hack to force detecting the current set in set_scancodes().

Best regards,

Renaud METRICH


--------------FDC0071284A7244042E2E9CC
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>

    <meta http-equiv=3D"content-type" content=3D"text/html; charset=3DUTF-8=
">
  </head>
  <body>
    <p>Hi there,<br>
    </p>
    <p>A french Red Hat customer reported that in Legacy mode (the code
      isn't used with UEFI), immediately after switching <code>terminal_inp=
ut</code>
      to <code>at_keyboard</code>, the keyboard was just not usable due
      to invalid key mappings.<br>
      This happens on various laptop models from various manufacturers
      with French keyboards, but should also happen with any keyboard
      layout.<br>
    </p>
    <p>I could reproduce this as well on my Lenovo T460 which has a
      French keyboard, but not on a QEMU/KVM.</p>
    <p>After adding debugging, I could find out that the value <code>ps2_st=
ate.current_set</code>
      is hardcoded to <strong>1</strong> due to having the following
      piece of code with <code>USE_SCANCODE_SET</code> set to 0:</p>
    <pre><code>
#if !USE_SCANCODE_SET
   grub_dprintf ("atkeyb", "set_scancodes: forcing current_set =3D 1\n");
   ps2_state.current_set =3D 1;
   return;
#else
=C2=A0</code></pre>
    <p>The <code>USE_SCANCODE_SET</code> is set to 0 due to this:</p>
    <p><font face=3D"monospace"><br>
      </font></p>
    <p><font face=3D"monospace">#if defined (GRUB_MACHINE_MIPS_LOONGSON)
        || defined (GRUB_MACHINE_QEMU) || defined
        (GRUB_MACHINE_COREBOOT) || defined (GRUB_MACHINE_MIPS_QEMU_MIPS)<br=
>
        #define USE_SCANCODE_SET 1<br>
        #else<br>
        #define USE_SCANCODE_SET 0</font><font face=3D"monospace"><br>
        #endif</font></p>
    <p><font face=3D"monospace"><br>
      </font></p>
    <p>If I make sure <font face=3D"monospace">USE_SCANCODE_SET</font> is
      always defined to 1, causing the rest of the <font
        face=3D"monospace">set_scancodes()</font> function to execute,
      which I understand is some kind of "auto-detection" of the set to
      use, I can see that on my laptop the <code>current_set</code>
      should be set to <strong>2</strong>, and this effectively fixes
      the issue:<br>
      Keys pressed map to expected keys (e.g. without loading a FR
      keymap, <code>a</code> maps to <code>q</code>, <code>z</code>
      to <code>w</code>, <code>e</code> is kept as is, etc.).</p>
    <p>After loading the FR keymap, <font face=3D"monospace">a</font>
      maps to <font face=3D"monospace">a</font>, etc., as expected.<br>
    </p>
    <p>Could someone explain why this <code>USE_SCANCODE_SET</code> is
      set to 0, hence current_set hardcoded for real x86_64 hardware?</p>
    <p>See also <a class=3D"moz-txt-link-freetext" href=3D"https://github.c=
om/rhboot/grub2/pull/74">https://github.com/rhboot/grub2/pull/74</a> implem=
enting the
      debugging and hack to force detecting the current set in <font
        face=3D"monospace">set_scancodes()</font>.<br>
    </p>
    <p>Best regards,</p>
    <p>Renaud METRICH<br>
    </p>
  </body>
</html>

--------------FDC0071284A7244042E2E9CC--

--------------6D08C4062B2CC6A9023372E4
Content-Type: application/pgp-keys;
 name="OpenPGP_0x5D129094FB6E4326.asc"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="OpenPGP_0x5D129094FB6E4326.asc"

-----BEGIN PGP PUBLIC KEY BLOCK-----

xsFNBFia7XUBEACi8XmnmMo9Sr6/bBc76dbYUP71Gn5WYHjHzUe5SD7oM0VKXEdCqY66g/gepmQ=
M
oadXC+P4SN+R0zT7HasoOryYTC2EiJwGX/OBs/Bg/Nx4wW6H0Qm6wST4wP2qFGWOVCm2giCDf5/=
U
zHqLoVGcSRvazEdT0GNPaDOmi1nJrfV50IkbjtJFt+2Bw7Md7GM1B5oROtBPlJo9T4wAz3H+iuW=
O
HjftkWxKWVhoJHUXjKWLAThyBDy2SYtYTesaK1Y9irox6C+Nw01ptXV+ZUifdRnyEzisxny0O6t=
0
EXSgLE842AoaXinZ83R6CS+BLGFR2E6TIA4ll/owum3FkgAT90ggRnOSaJvb0zlfKwiTsgSpZoD=
s
z7O3OiNlEzh9lgXVrOSCjlxebOhjXWPl2E/aM/aCe147nknHY4h1Uxs/TV4R3wN3rwMx+av1/76=
R
c8/uYPgTLMfhBES25MHPjHRHc7/TskwZFWbjSpNFDpGzNPIllYQqcjR5Eqske1Wp8itF4LzJHf2=
D
OF7bxQ99Dc3LhzQpN/nOupmthxasvAG6wdhAyaGYtXCMmcsGUeeBVyMwGtKZDiqqP4skpS4q/hW=
x
/TPF8LKU06cNkMyUft1rQcPdohK1h712JxExlfJkFAqMXUTxtgpuB7h1EYMuoCKuoxrQVYI2PX1=
P
+Z8CW3QacJTuWQARAQABzSVSZW5hdWQgTcOpdHJpY2ggPHJtZXRyaWNoQHJlZGhhdC5jb20+wsF=
/
BBMBAgApBQJYmu11AhsjBQkJZgGABwsJCAcDAgEGFQgCCQoLBBYCAwECHgECF4AACgkQXRKQlPt=
u
QybTWA//Ywaf3SOFGyQhTr7so3SF599zh/xMUR3C+na7npGyXMhIZw7fQOow1eiwiHF1VFn8gg+=
0
DwXb6KojETN4jhDbW7TpM7cc8+IAE9l1x4Km3C52HgT20zdavN+rDCbHLCZoMOJ3u7RaoF6ecvB=
/
O95Q2HvrVQN/ee47CrtsABr3OaEWi3YgBL83yz7bZPS05/RC6A9PJI4kdMnpts4fPvUY/12/MMc=
2
qbxPzb3IiXxVjsfnPuR/BXkjpALBUvaj+OmAlv/eTIbnGsNb3IPHte1TSabeyDG6hfWLGE4y4Br=
u
C8XN0qs+7nsEiEn9rs1gCDSG7uye+7ArRpT72YIoH0gjaWNZ6SGyKd/8gVuYEEgfU3iPg/XpeGr=
T
bghtV36eK95YkpkE7Lx7Qsguu/F7sP7V84V/uxfBK4aYnHnMSBpLGGH13hajw0X3I6gstMKHXME=
L
LGfUcFeO/semNBoFUyQO8OOp3pcisa/QNgltPyyFUmhR9IzgtVkMwX14dM+KZjARWYdRZ3NbiJn=
H
2zhjr7IQq9jUBhoBAPFCkcjZvu5kI8gW30RXGZgZ0C44iUs2GDhIpV86FHA1Or4rmfNcPFdOQeR=
i
ZvEB8nhVQ2dW0w7M6tRbRhRI8wHZ1/+ZxrCUZS4TwKN6I+b+l8e6/iCM8R3mltEpUaGSUZbZ8nU=
L
h8ToO+LOwU0EWJrtdQEQAL4cYVFu9iezGtaTIT928s4tq5E8Jqqr8LSzqOlgQqsRaq5bn+yV/u9=
o
C7xB+eteumxlo8cK56NypnBKdwtMEi9WiLJxr9QSUmZvYYVwX54zqwaZiqgv17kcKR46/OqPque=
o
/KS1RWd1NF5fTFupn0fGanC+gaHtG3BTFDC04izDZXkrZAmblRq2yW216baXd4+46gN4fLGpx9U=
B
MVZL5rgLx8edi9UclzJo9jHjFR7JVku+lIPYnfJsRZV89u87waWZTWzvzDGxCKposAiKwukVXBY=
c
Wws18SbxJeoTEGniskZV7nlTcEMo35UDSigwcuFS3M6S/MGYOSaPE/b/Yfc1zpIrXYuNhBBxnfp=
k
jhv1GZ+rxO4t1hxdCaD69Kh69Qa+s8YZFTAcWEb1z4reeoelXTZKPu5R87Pbc5HH4wA33PMRyoU=
F
PUQNVfXx2Y35XuhcoNCg3gJlXlA2qIackkt9qcn9Xj7s2uhEUCiROLNV8M3N9lmDdDF79mumy94=
y
folLNw9IaVv9lC6OKAv1Y5/7FUoetfES0tQ1V2fi+BIh2bDM6X2tglGCiJ4cU0kQu2YTMILBogE=
6
WES81sVSrkrWFFaJX0fBF7DZhNzmjALy6HtB2oahXRAlCmlsWp5nuPiXwWJwnS4QkU7Y43r1oHY=
e
WAmElJfz4nQVPwnatY7RABEBAAHCwWUEGAECAA8FAlia7XUCGwwFCQlmAYAACgkQXRKQlPtuQya=
F
ug/+LmeRONqrcUw7a1285XbSirEBmYnwVHPFRO1awMrrTxT/0IZSbDzqQzl/c4nJq9ZEc2bf5c6=
u
ZYPYfKyfp2Ag4iR+W6UmEBgW3mGLR+MozO8OprSxx9A02K3RYVKn7PzoySABpONGuEtLAemYaEA=
s
KmF56A+bzRuNNF6ABUHl79vXw1drIAJv1X706uNhC2etxzh/qFPbyBtREW2sYwRcXu7XYVL3PDA=
C
D+YsG+WChoc8l4FtmHPO9oAOwCQg5N0awQMkcA7I3/X5k6mz97+lEPYM6i9on/gEluMU5TV3y5F=
b
lYggP3RbIPQNsfPgtsPV1tuSUfPREkDva1guxK//dkPzqzRqQlqhhIXjZ8Tlc+tN7Uowd0QHl4k=
i
6u4HPlB4+vQ3+NjoFAyzG4BXU/KCr6fQiK8wd2mjj6YkTIw/gpeKvNhQRG9GmPj4Vfc3GprUG3W=
+
tOIJRCzev3iZ/MU2QF+RDo9/tk1p/V1ZH/4Dqz6pvf26gI66vDIeg99z4o5nr/Uk+rFYfpLiHXU=
2
HrA+dp6YWlztXkWJowuYiXgA38RXiSBHdCX69BQiqvuACA+LvtzKMg70dTELNrSV8HJ7ESo5LBR=
X
MfWpwjrCn5rS2K4QXcnk1OX8WViNdVnABp/DW3082aHO6YD+BwG0BRB8+PgJWwNLjO+gPcsSeCl=
d
sFo=3D
=3DsjJ0
-----END PGP PUBLIC KEY BLOCK-----

--------------6D08C4062B2CC6A9023372E4--

--kIWGzqH6TuBjMgfjnZadRd9BzMDfdDCDt--

--s292Ag1l8jsPEBSTBaNrmqudKPz2qhO4R
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEDdWGHF0SM+2VX5h9XRKQlPtuQyYFAl+f1t4FAwAAAAAACgkQXRKQlPtuQyYz
kg//Uj6ViSYbNO060JbLjJnjLaZ8i3sgeUR1w1ZD1Yesi3LAh86uhoz/uBpnnEFEoqIYWzw8d2Gd
A/IqIEmZY/Yw8GitaZ9Rw6uzegwhNCZS3k9rKQyd8uKN5jok+iTt8ezNyYoFIDJzS8fmufyrNVbv
x+buW1njjw1GhrYZnSJw+1MjBJmfBbMSup1oMEwIFEzSF4TRgkK1DmvpHfF4+zjUgPG5Lu+Ouq5e
wQzeltke8tnYFAIkY5QBUbIdiZxecxWU1Ll4T/ZmGYfB8xR4Oc0UCYb7ebl15xPC228f3vuKwiSx
LbpC1ipKQrjLTgGAxlKap2erohUjgNabntrlzxfA8Wg7O1nXymkAh/9+rxfhJk1IyDPt9jC4rTae
ON0VrBFYHqqAM/AVfNPAKaFQxk1EseLQRq+17UXN0PDUHOBYF3/8WN+XWddeqWyuOZX4ftUO05LR
JOgGh9oIfvD6599zlYhUvO11LLIGXK56YoioqXoApb4eVoEnXJpjohJzUj3xP1x89w1o3ffLpL5M
I2vBEZNbJgTEUJW+qTs6gbhaWQYmjQyxJex7K/92t9n614eJJCOFSbcKBBE6j3phYUHif6gWEqpK
AEnjGpe88fZGJdgwHNjNKtllE0HepLUyWE2Q2WaPp5OawObzMco5lBhuUIesF2PvRdi7EiOaoy3S
Dyg=
=c9aw
-----END PGP SIGNATURE-----

--s292Ag1l8jsPEBSTBaNrmqudKPz2qhO4R--


