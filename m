Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kAbSI-0008JR-Me
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2020 12:05:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45090)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arindamkhan2003@gmail.com>)
 id 1kAbSG-0008HQ-Kl; Tue, 25 Aug 2020 12:05:48 -0400
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532]:39804)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arindamkhan2003@gmail.com>)
 id 1kAbSD-00051q-P6; Tue, 25 Aug 2020 12:05:48 -0400
Received: by mail-ed1-x532.google.com with SMTP id c10so11715381edk.6;
 Tue, 25 Aug 2020 09:05:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=6TBTbwZuWBa/jSlmDGzAZrt1s4KnTbPCgRxjzym3R8U=;
 b=bnwYK6eBiB80E91PyzNm25pG3mfxoQYQ67kJllI82kb3B5IwMmTqndM9zQc3KazJ1S
 Hv6Myu2FVG9oDZMndYSms4LQjeO6peCmZ9F3Hj2TX6Xt/K6edDUYA25G8bLm3uEzhTDU
 czc4mFzAOnSafbmRhCi/t/eRouY+ZrnfE9WQ2QU/7OeKyN8S2fccHZ84MXwgAH5iYpxH
 77N7/G7sv7iP7r6OE5yWskVTJ6cPyjVICIjWt63mdSmu+VwR5tWG09VTFLhIxaHauRKU
 ccyxJ73ATAFAZ83JNOahFT+1FoFjNU0uLqd5ZqLNsVwPS8mMV9AbphJrBL45kAB6tqAP
 64xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=6TBTbwZuWBa/jSlmDGzAZrt1s4KnTbPCgRxjzym3R8U=;
 b=IJTSFYr/YDsbiZm/VHc2eq3l0U+Vrvp4pB2ZYX9TS2fkiLgPXEtC7kMN/xdVLLlhFx
 Vxpoujze64RfKHcf+nXJ1uePu91C7vakzBabQt3oXi8YofLjrNkpz2pucN+36PFaL/RX
 spPeTLeQ1vWskJrR5oacQo7FGb9Ygx845+LURzQGvS837Hq6gzFadJ25WZx+eGQ6KnKt
 WYvze4U89NjnDBQWAOvRy9GWBhDMKphIr5LCHr5cads6V1dDiTgFSjpAuQwORdT00bEc
 CWUtykyOzNYGXWoWOqxablprYlWxl6+rHoZ0molHqVjWhdse6QuTaWMZsOwMofKBMzzB
 oLVA==
X-Gm-Message-State: AOAM532crqtZ7sDpE1PRi5ulmGrG08emx7Pfg4DLvsqb45hXg53GkkjW
 16DKeqRII9c842Zx1ZpH9giL+tH0x2x54E9g+B0p/AxgLG8=
X-Google-Smtp-Source: ABdhPJzI/MVYUv92EexA3WeTttlTT5vt2YOTGCLxn7zfTsQdLohGkM1E26GN3HRsVSTBOByGpeTNK39xD/Fsg78wqTY=
X-Received: by 2002:a50:ef15:: with SMTP id m21mr11078767eds.300.1598371542085; 
 Tue, 25 Aug 2020 09:05:42 -0700 (PDT)
MIME-Version: 1.0
From: Arindam Khan <arindamkhan2003@gmail.com>
Date: Tue, 25 Aug 2020 21:35:31 +0530
Message-ID: <CAH+o_DZOE=-Nbu8hE4b6Yv2-FvQ5LbQ4RkkbwkN4ivK8eGkyXA@mail.gmail.com>
Subject: Usb device detection in grub
To: grub-devel@gnu.org, help-grub@gnu.org
Content-Type: multipart/alternative; boundary="000000000000fc33d905adb5dfa5"
Received-SPF: pass client-ip=2a00:1450:4864:20::532;
 envelope-from=arindamkhan2003@gmail.com; helo=mail-ed1-x532.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 25 Aug 2020 16:05:48 -0000

--000000000000fc33d905adb5dfa5
Content-Type: text/plain; charset="UTF-8"

Hi,

   I am working on a custom STM32 board and have configured the board's USB
OTG as a serial modem device. In Linux, it is getting detected as a
"/dev/ttyACM" and all read and write is working fine. However, when I load
the "usbtest" module of grub and run it with the "usb" command, it does not
show any USB devices. Is it possible to iterate over all usb devices
attached in a machine in GRUB?

kindly help.

-- 
with regards,
Arindam

--000000000000fc33d905adb5dfa5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br></div><div>=C2=A0 =C2=A0I am working on a cust=
om STM32 board and have configured the board&#39;s USB OTG as a serial mode=
m device. In Linux, it is getting detected as a &quot;/dev/ttyACM&quot; and=
 all read and write is working fine.  However, when I load the &quot;usbtes=
t&quot; module of grub and run it with the &quot;usb&quot; command, it does=
 not show any USB devices. Is it possible to iterate over all usb devices a=
ttached in a machine in GRUB?=C2=A0</div><div><br></div><div>kindly help.<b=
r clear=3D"all"><div><br></div>-- <br><div dir=3D"ltr" class=3D"gmail_signa=
ture" data-smartmail=3D"gmail_signature"><div dir=3D"ltr"><div>with regards=
,</div><div>Arindam<br><br></div></div></div></div></div>

--000000000000fc33d905adb5dfa5--

