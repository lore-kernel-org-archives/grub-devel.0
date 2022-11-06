Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ormiG-0007Es-Dt
	for mharc-grub-devel@gnu.org; Sun, 06 Nov 2022 15:57:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <imitomx1978@gmail.com>)
 id 1ormiF-0007Ei-8W
 for grub-devel@gnu.org; Sun, 06 Nov 2022 15:57:51 -0500
Received: from mail-io1-xd2f.google.com ([2607:f8b0:4864:20::d2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <imitomx1978@gmail.com>)
 id 1ormiD-0008CP-Eq
 for grub-devel@gnu.org; Sun, 06 Nov 2022 15:57:51 -0500
Received: by mail-io1-xd2f.google.com with SMTP id p141so7487215iod.6
 for <grub-devel@gnu.org>; Sun, 06 Nov 2022 12:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=lHyaKpasgjxv+kZ1nI5ZBjTF+XXGJS1xapxPB46AxTQ=;
 b=FuZ8udW/969l0dfdgU2VHFUtA82hh8Kmtg+ejsBxq3vDT9oXOGr03k1pgo6oe85AFn
 zFq22Xu6LIFhi1MIIxKEdYrR8C/mXUfXWko+xFKIl8+hYylmjHVBkwc//Tnt0ZXdPRJG
 YI2P3M4nxML8WnwrXFIy7JQ2gFN8CrbpjcW3av+k3kud6qIEhOxFBGO2YwQ4oFC4K/qh
 wtkVw8fgl/NNRsfkx7vo8H8Lo5pGSpzriLRmJc8pkWB+pq8Rpz2qtHUEBIV/6aBasH33
 hCSs6WOfU4JTC9lHhNncyWRiDAc6BKRhIvfjLcYXR0ODrNYdYXMFwocUFj6uj1YuDU4/
 4lfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=lHyaKpasgjxv+kZ1nI5ZBjTF+XXGJS1xapxPB46AxTQ=;
 b=JoEQlkURRZ0R+YWR8ceDaaSeAJF0IMqj4lu5rXlBDrCS+8NkaEAiTX3UKzid3xjm0f
 eESVJ26/UbRbmAhodyPLsGxkWfAIq1h4tOkvO7jeHI3JWjhkUxLIxB+jsJ7OKv39nfxl
 7iFGAa2bs1nafeZpyVLojf/1LVUpZlVp7vCzg5O6/l62wX9yXzaHCtfpFuUcIE9O7pds
 LB9Pc5AeWj+1Gnfsv7fqxAczwC/6iEDE4nywl5OmyJqG3gNLiB6TwqfyFnPrk9n3m8zv
 0uVDiudS6XIpNH9z1eK/31JDEK5UIT6gJP+UyO6IeHd4sXhLWnWsrWXMNcAI2pXFX3EE
 BasA==
X-Gm-Message-State: ACrzQf2FR0NBavY3/VtZjWF/YeXGiFBxh/BHr5prYRh48uldfIyhYh9I
 FrWhASJ55U/oB7of1PHpLHDlNZzcziv/mRHrv1Qnkp1hXrQl2Q==
X-Google-Smtp-Source: AMsMyM6/k78tidMpMHkip87Ab65+rgDqQCTGvV33N1+Ll0/6m0Q0XPIzL1nLy4WVYOnE4i8El6eePu7gZQ1dRG5u1Y8=
X-Received: by 2002:a02:cc58:0:b0:375:4e26:f408 with SMTP id
 i24-20020a02cc58000000b003754e26f408mr23509155jaq.230.1667768267728; Sun, 06
 Nov 2022 12:57:47 -0800 (PST)
MIME-Version: 1.0
From: James Wabi <imitomx1978@gmail.com>
Date: Sun, 6 Nov 2022 17:57:38 -0300
Message-ID: <CA+NG-u489OmWGOfjt8gJs+v4KnV2-8i7JPfAK_ZfPjoesj_vrQ@mail.gmail.com>
Subject: Grub saved my Laptop, and made it usable. so i wanted to say thanks
 to everybody that worked on it.
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="0000000000002a6a8505ecd38f14"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2f;
 envelope-from=imitomx1978@gmail.com; helo=mail-io1-xd2f.google.com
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
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 06 Nov 2022 20:57:51 -0000

--0000000000002a6a8505ecd38f14
Content-Type: text/plain; charset="UTF-8"

Hi.

Thanks you all developers that workd on Grub. With grub and the Badram and
Memmap command i was able to fix my Laptop with bad/broken soldered ram
memory in the motherboard.
Actually "memmap" was the one that worked, which reserved specific memory
address making the OS bootable and stable.

The catch was to install linux on a good working PC and edit the cfg
/etc/default/grub  to include some specific memmap lines for the memory
addresses that needed to be blocked, then transfer the hard drive to the
broken memory laptop. This fixed everything. and the laptop has been
running perfectly.

I have not found a way, and there is no information online, if this is
possible to do with a LIVE linux USB flash drive. As soon as you boot from
a live USB flashdrive, the machine starts to use bad broken soldered
memory. And i wish there was a way to edit the live usb boot flash drive so
it has edited GRUB memmap commands  in order to boot with the USB live
linux and blocking that memory address.

I have read i should prepare the live-usb flashdrive with rufus, but the
files are completely different from what you do with a linux that is
already installed on a hard drive  and changing /etc/default/grub cfg

If this can be done in the future it would really help, to most of us that
have bad soldered memory on the motherboard. Would be nice to live boot a
linux and block some memory addresses.

thanks!

--0000000000002a6a8505ecd38f14
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi.</div><div><br></div>Thanks you all developers tha=
t workd on Grub. With grub and the Badram and Memmap command i was able to =
fix my Laptop with bad/broken soldered ram memory in the motherboard.<br>Ac=
tually &quot;memmap&quot; was the one that worked, which reserved specific =
memory address making the OS bootable and stable.<br><div><br></div><div>Th=
e catch was to install linux on a good working PC and edit the cfg /etc/def=
ault/grub =C2=A0to include some specific memmap lines for the memory addres=
ses that needed to be blocked, then transfer the hard drive to the broken m=
emory laptop. This fixed everything. and the laptop has been running perfec=
tly.<br></div><br><div>I have not found a way, and there is no information =
online, if this is possible to do with a LIVE linux USB flash drive. As soo=
n as you boot from a live USB flashdrive, the machine starts to use bad bro=
ken soldered memory. And i wish there was a way to edit the live usb boot f=
lash drive so it has edited GRUB memmap commands=C2=A0 in order to boot wit=
h the USB live linux and blocking that memory address.</div><div><br></div>=
<div>I have read i should prepare the live-usb flashdrive with rufus, but t=
he files are completely different from what you do with a linux that is alr=
eady installed on a hard drive=C2=A0 and changing
/etc/default/grub cfg<br></div><div><br></div><div>If this can be done in t=
he future it would really help, to most of us that have bad soldered memory=
 on the motherboard. Would be nice to live boot a linux and block some memo=
ry addresses.<br></div><div><br></div><div>thanks!<br></div><br><br></div>

--0000000000002a6a8505ecd38f14--

