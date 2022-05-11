Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noo6C-0003MB-7P
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 11:18:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57604)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1noo6A-0003LF-Cj
 for grub-devel@gnu.org; Wed, 11 May 2022 11:17:58 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230]:45724)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1noo68-0006SI-GQ
 for grub-devel@gnu.org; Wed, 11 May 2022 11:17:58 -0400
Received: by mail-lj1-x230.google.com with SMTP id bx33so3006919ljb.12
 for <grub-devel@gnu.org>; Wed, 11 May 2022 08:17:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20210112.gappssmtp.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=chDVSz/jTW6xCZIVP3+5gqChpt6MOxaFuqiyCt5Uiic=;
 b=izCG1mFBkwtZhdkK+8aeRT/O/XgK0Y6GVrIE/GnE2MFr0HgDEdMW9zkF8OojNvPHeY
 9mH0pZw7i4+tRJv9msGdSrRcgOxDP7EYTbX102lAXBnZIrVNxp2O5+GXyFFSfKXbB+ei
 wPc7pIwLdZrAaXErD+6lBQaSr6S37fR1aZagzqVEDVOSo30xqKQ87fsFh1qyHauDyHWI
 hS4WvM+R182Nuk6y2OIpuOhq7acA/m/Eawma6KRIjfF/EETGj1fS6woqWPX/PETJCGBF
 eK+CQJDK5AjnGCaipoFu3L0RYdVg38rDWHIIODOJ7s2FuCxVRrKN8ueJxJp0sRcInu2+
 g2Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=chDVSz/jTW6xCZIVP3+5gqChpt6MOxaFuqiyCt5Uiic=;
 b=L5uSXQVOPeu3Y9fBBqRbom2HTIdkhskWP+FqJdne/3vU8lHg6BCaSbo/W/GhaEUXTA
 x98rGfayfQbIVa7sZZhlbUStybQqw9oHPXW/fHKG6/J2n5Z2zbFyvLlxOckuNETnC4af
 LWhKQr2y9NIYQgavB9cAA5mUEEfwsC9GcVoEv+clo/PYgOGoZBCEUbB7rWAtzTKjfC4J
 l3IwsnrhK7nooou3v9V7/M2fAR4la3+W44j3uW2z1Yx/0sWFp0vnAeeK/CNxg8PcvUP0
 nTUcser7mEi+KcpJGouf99aYybGAusB+MNw7qmPcWix2okGQuqdoJsKINuaJQ9e+eOf5
 brLA==
X-Gm-Message-State: AOAM530NVD3bFaJzFelHKkSLAcOcEe6ZLb1f+WEuF3hNiElMHTMdIJqm
 yCpUmpo0HEi8kaL8U/fCGSgWfkj7INHmWv6qT8qN3BhofzlYeV8A74Y=
X-Google-Smtp-Source: ABdhPJxI9dPpHpix4mSuhguahDHR5+CfF6KkHq6ds8TlOjYDGYEVudN81dJTEF1mtd0LBV2IO3rA6noqpcR9znKgVy8=
X-Received: by 2002:a2e:3112:0:b0:24f:132a:fd71 with SMTP id
 x18-20020a2e3112000000b0024f132afd71mr17304076ljx.522.1652282273978; Wed, 11
 May 2022 08:17:53 -0700 (PDT)
MIME-Version: 1.0
From: Chris Murphy <chris@colorremedies.com>
Date: Wed, 11 May 2022 11:17:37 -0400
Message-ID: <CAJCQCtSOJpOFhsbbJFCe4K-HY4iZXKLDRLdVXpM-wJoKd6iUgg@mail.gmail.com>
Subject: multibooting Linux distros with UEFI Secure Boot
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000027b9e05debdf26f"
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=chris@colorremedies.com; helo=mail-lj1-x230.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 11 May 2022 15:17:58 -0000

--000000000000027b9e05debdf26f
Content-Type: text/plain; charset="UTF-8"

This seems related to thread: "How to boot Windows when Bitlocker enabled
with key sealed in TPM External"
https://lists.gnu.org/archive/html/grub-devel/2022-02/msg00072.html

A given NVRAM entry points to a particular distro shim+GRUB, and it's not
possible to use either chainloader or configfile to forward to another
distro's GRUB. If GRUB wants to support the multiboot Linux case, it needs
some way of discovering other distro's shim+GRUB comb in NVRAM and on the
EFI system volume, to populate the GRUB menu. And then the user can select
that distro in the GRUB menu, which causes GRUB to use --bootnext to do a
one-time boot using that UEFI boot entry, thus loading that distro's signed
shim+GRUB combo.

Or, is this just not a priority for the foreseeable future, and users will
have to use the UEFI firmware's built-in boot manager for this use case?

Thanks,

-- 
Chris Murphy

--000000000000027b9e05debdf26f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:verdana,=
sans-serif">This seems related to thread: &quot;How to boot Windows when Bi=
tlocker enabled with key sealed in TPM External&quot; <a href=3D"https://li=
sts.gnu.org/archive/html/grub-devel/2022-02/msg00072.html">https://lists.gn=
u.org/archive/html/grub-devel/2022-02/msg00072.html</a></div><div class=3D"=
gmail_default" style=3D"font-family:verdana,sans-serif"><br></div><div clas=
s=3D"gmail_default" style=3D"font-family:verdana,sans-serif">A given NVRAM =
entry points to a particular distro shim+GRUB, and it&#39;s not possible to=
 use either chainloader or configfile to forward to another distro&#39;s GR=
UB. If GRUB wants to support the multiboot Linux case, it needs some way of=
 discovering other distro&#39;s shim+GRUB comb in NVRAM and on the EFI syst=
em volume, to populate the GRUB menu. And then the user can select that dis=
tro in the GRUB menu, which causes GRUB to use --bootnext to do a one-time =
boot using that UEFI boot entry, thus loading that distro&#39;s signed shim=
+GRUB combo.</div><div class=3D"gmail_default" style=3D"font-family:verdana=
,sans-serif"><br></div><div class=3D"gmail_default" style=3D"font-family:ve=
rdana,sans-serif">Or, is this just not a priority for the foreseeable futur=
e, and users will have to use the UEFI firmware&#39;s built-in boot manager=
 for this use case?</div><div class=3D"gmail_default" style=3D"font-family:=
verdana,sans-serif"><br></div><div class=3D"gmail_default" style=3D"font-fa=
mily:verdana,sans-serif">Thanks,<br></div><br>-- <br><div dir=3D"ltr" class=
=3D"gmail_signature" data-smartmail=3D"gmail_signature">Chris Murphy</div><=
/div>

--000000000000027b9e05debdf26f--

