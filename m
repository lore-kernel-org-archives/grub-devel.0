Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nTQum-0003K7-Aw
	for mharc-grub-devel@gnu.org; Sun, 13 Mar 2022 12:17:52 -0400
Received: from eggs.gnu.org ([209.51.188.92]:45592)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1nTQuk-0003JB-M9
 for grub-devel@gnu.org; Sun, 13 Mar 2022 12:17:50 -0400
Received: from [2a00:1450:4864:20::431] (port=39527
 helo=mail-wr1-x431.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1nTQui-0002PA-Il
 for grub-devel@gnu.org; Sun, 13 Mar 2022 12:17:50 -0400
Received: by mail-wr1-x431.google.com with SMTP id h15so20316376wrc.6
 for <grub-devel@gnu.org>; Sun, 13 Mar 2022 09:17:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=leblancnet-us.20210112.gappssmtp.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=WpKRzGXsXt/nSK+XFj18zdvFHsOywUleHYsZp97CGQs=;
 b=TtLU3AfWaPznygjUtnCmup5cRv8/jp0KAOT3NQ2JxtnLjZEnEmi+6Ql6hT4ywfEBfY
 kzlgXPbUk+TZUYPOqBWIvvKWzJTkz3CDZl7KObfW3SjcSnt4j8MMd4ek91drs7gXHm5v
 +Cjl/Q+8g/Wwy+MSqKdaUKUYiseCq5+oVG1e8MMPUXAoBzZhEZISyMrm2npAruEZAidn
 WQUA86cuiWyOACOpsdAM/O6QF9PKIvg56j/jwyQ+WcN7oVql6rPDVIe1RkDjFBYWOXZK
 Rw7vMN4QYQrtQbEU53J34sRaaduxf8tITYlsjx1tljtZObpqVaG6jj7J4qSyfT6XFa/G
 NjCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=WpKRzGXsXt/nSK+XFj18zdvFHsOywUleHYsZp97CGQs=;
 b=W25Jhj/YLEbv4lkbrJ1//QIXivD+Uo/FYRDr53cnAz8Zr5tgKaJfymQz4OKOM974GO
 l5wcG7g7Yh0NcfNBd7yzBSTXJsZ7acZWkw01MONWFc4A52epMKCztBPmvS+RWMBFXg5K
 NISAh49I4ZcQ6vfgCKMj87FNzIHIgq8fH0x4CmBtta1CsNaXzFpCPUDHLFADgWwehDLV
 bH5Yfaxs7/5d1yzZynFc1SnoupqBrAZU/S9oB1trnMU8QWQfI3GQUVtV/vBMu1wI5c/3
 UO+m8KQGcNOMsx1nr3i1YU5ryR4LKFz8yZkJx29IHxSp4GeZK+l35DwLsV4Zuo9P2z0I
 KUog==
X-Gm-Message-State: AOAM531T+Tv/Z8I1D4iZmdC3yaHypn04YhUG6OypXB+YTpUA1XONZTy2
 8ZnQd0+ImzNj7l5C3Koqx82kv+SzIeqe+XzfqhWX0dwqq7c=
X-Google-Smtp-Source: ABdhPJxJFmUaX1BAHgAAmAAoxaj2cWosYIThXdDz7pEpc2HWMbxS4JGKynbRWBNd/yWIwA6ChMxO4erSNJqhRKNmlNg=
X-Received: by 2002:a5d:6d52:0:b0:1f0:73eb:23b9 with SMTP id
 k18-20020a5d6d52000000b001f073eb23b9mr13712160wri.649.1647188265857; Sun, 13
 Mar 2022 09:17:45 -0700 (PDT)
MIME-Version: 1.0
From: Robert LeBlanc <robert@leblancnet.us>
Date: Sun, 13 Mar 2022 10:17:34 -0600
Message-ID: <CAANLjFoLRhicMd7+Q8u1XHJr70Po_RB4NwYPQEELDQBGAQJing@mail.gmail.com>
Subject: Comparable syslinux kernel command in GRUB2?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000077091205da1be7fa"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::431
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=robert@leblancnet.us; helo=mail-wr1-x431.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, PDS_HP_HELO_NORDNS=0.659,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sun, 13 Mar 2022 16:17:50 -0000

--00000000000077091205da1be7fa
Content-Type: text/plain; charset="UTF-8"

I'm trying to convert a syslinux/isolinux config from the VMware ESXi
installer ISO for PXE booting and I'm trying to figure out how the syslinux
'kernel' command translates to GRUB2. I've tried `linux` and `linux16`, but
those don't work. I've found some examples of using `multiboot`, but that
just hangs. I tried chainloading the ISO as well as the `syslinux_source`
and `syslinux_configfile` (which is not the way I'd like to go in the end)
but it also fails with a message "kernel without label" when I load the
isolinux.bin file with syslinux_source.

At this point I'm trying to understand how "kernel" in syslinux is able to
load the ESXi kernel, but GRUB is not. This is the first thing that I can't
get GRUB to do so I'm assuming it's an issue with me and I need more
enlightenment. This is the ESXi 6.7 ISO that I'm working with.

Thank you.
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1

--00000000000077091205da1be7fa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I&#39;m trying to convert a syslinux/isolinux config from =
the VMware ESXi installer ISO for PXE booting and I&#39;m trying to figure =
out how the syslinux &#39;kernel&#39; command translates to GRUB2. I&#39;ve=
 tried `linux` and `linux16`, but those don&#39;t work. I&#39;ve found some=
 examples of using `multiboot`, but that just hangs. I tried chainloading t=
he ISO as well as the `syslinux_source` and `syslinux_configfile` (which is=
 not the way I&#39;d like to go in the end) but it also fails with a messag=
e &quot;kernel without label&quot; when I load the isolinux.bin file with s=
yslinux_source.<div><br></div><div>At this point I&#39;m trying to understa=
nd how &quot;kernel&quot; in syslinux is able to load the ESXi kernel, but =
GRUB is not. This is the first thing that I can&#39;t get GRUB to do so I&#=
39;m assuming it&#39;s an issue with me and I need more enlightenment. This=
 is the ESXi 6.7 ISO that I&#39;m working with.</div><div><br></div><div>Th=
ank you.<br clear=3D"all"><div><div dir=3D"ltr" class=3D"gmail_signature" d=
ata-smartmail=3D"gmail_signature">----------------<br>Robert LeBlanc<br>PGP=
 Fingerprint 79A2 9CA4 6CC4 45DD A904 =C2=A0C70E E654 3BB2 FA62 B9F1</div><=
/div></div></div>

--00000000000077091205da1be7fa--

