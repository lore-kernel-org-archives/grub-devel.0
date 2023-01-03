Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pCaTV-0001oH-86
	for mharc-grub-devel@gnu.org; Tue, 03 Jan 2023 01:08:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <immoloism@googlemail.com>)
 id 1pCVuL-0002uS-2R
 for grub-devel@gnu.org; Mon, 02 Jan 2023 20:16:01 -0500
Received: from mail-oi1-x231.google.com ([2607:f8b0:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <immoloism@googlemail.com>)
 id 1pCVuJ-0004zg-CI
 for grub-devel@gnu.org; Mon, 02 Jan 2023 20:16:00 -0500
Received: by mail-oi1-x231.google.com with SMTP id j130so20439988oif.4
 for <grub-devel@gnu.org>; Mon, 02 Jan 2023 17:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20210112;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=G/AkU/8D+VU3WWurfrOD9YdqL/DEHDlx9enYKP8zUW0=;
 b=Ef2ObeDtGe7X5M8KBRp/Z797pLzjnlV3vXGwrgrZU7Y+HHr7syLhdh/Jp9ePy3Iohi
 jOHaUNYy7N94SlYT2aE0CSuHtWfejQGGOXLKx1TV19fv2wQJVjcPwxzHYj35iPKYdkNx
 9B8TxARZ45PmpNrvGZrzYrVK67N7+Sfy8MpGqR4UeOpdH3dVb9MLlJVjP49LVR2qkW+d
 ncXE0p0nsetNKuVhfMjZ5UHN6e416roPsK4GQf9LZac+DoZ1JayBnYZNPqYZGfqcBMkJ
 ng5rxsM4dOI4l7N5W/INE+gkHTBpCqIv2M4G7PMBQkiIMWPkpPUuTjLCVv16sqO/59BG
 yNtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=G/AkU/8D+VU3WWurfrOD9YdqL/DEHDlx9enYKP8zUW0=;
 b=21CY183kDz3g239ssGQuSYBm1HM+VcDGrxvgTtEfuYGeazU9DpXwdWs7taRxMQNk/J
 XBsyac1Ocno5D2yTQcpCI8Wh9EOO/qAGvgRoXXjgmikuHH/T6MMNE+LyjbIUgbNiDZYO
 H1Qdu3ia4Y1xl/7NNaLpIbScw0iE7bFpPNmSXstYBRGhvCWIdS02st8exZMaRBQMTB+S
 W0OYFL7hCU2DhzcfFlvMkGAK5jlCWY3oAZPsVmQPiVBaygGxn3863nWIAqEwmFHbXVuh
 RoKyUv5SfZzE9pMlYdbq5yssTuNnMiMAwuO9WYGg/joSfACrp7Zqfy6ZSmv+TIUTV7/6
 S1rg==
X-Gm-Message-State: AFqh2kpIw6BABBNU3b59w6twP6n5RFnEVajpVQe0jmij+xjSFm0IFM9l
 GacC3nmI5Al2bIOdgiMDu4ix90tZdZdLjZ1lHQm37qutHjQ=
X-Google-Smtp-Source: AMrXdXtqpjMB4boxccZcpSu30dJmvw+YWkZCJknK4YeU1vOqmdq/Yqg+9MJOTQOSUvjLsx5/PTnVlf3r9H5aw9OX+Yw=
X-Received: by 2002:a05:6808:7dc:b0:35e:bd7e:8f4d with SMTP id
 f28-20020a05680807dc00b0035ebd7e8f4dmr2364393oij.103.1672708557366; Mon, 02
 Jan 2023 17:15:57 -0800 (PST)
MIME-Version: 1.0
From: Immolo <immoloism@googlemail.com>
Date: Tue, 3 Jan 2023 01:15:46 +0000
Message-ID: <CAHfWF5=Y1e177DfkD4X2dmdynng=uigeFAxS=crsoJf5YDpk9w@mail.gmail.com>
Subject: clang appends an extra string to Grub2 making it not work with MBR
 systems
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="0000000000005fe93705f151cf3b"
Received-SPF: pass client-ip=2607:f8b0:4864:20::231;
 envelope-from=immoloism@googlemail.com; helo=mail-oi1-x231.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 03 Jan 2023 01:08:35 -0500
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
X-List-Received-Date: Tue, 03 Jan 2023 01:16:01 -0000

--0000000000005fe93705f151cf3b
Content-Type: text/plain; charset="UTF-8"

Using Gentoo with clang on a MBR system I have come across an extra string
the content /lib/ld-linux.so.2 is being added to
/usr/lib/grub/i386-pc/diskboot.img and /usr/lib/grub/i386-pc/boot.img
taking it over 512 bytes meaning it can't be used on a MBR system.

You can use truncate to remove the extra string then it will install and
boot correctly but I am highlighting this here in hopes of a better fix.

Steps to reproduce in Gentoo:

   1. Use a clang stage3 on a MBR system.
   2. emerge -va sys-boot/grub
   3. grub-install /dev/sda

Error:

Installing for i386-pc platform.
grub-install: error: diskboot.img size must be 512 bytes.

Workaround:

1. truncate -s 512 /usr/lib/grub/i386-pc/diskboot.img
2. truncate -s 512 /usr/lib/grub/i386-pc/boot.img
3. grub-install /dev/sda

I'm not really sure what files I can attach to help debugging this one but
if you can think of any please ask for them.

--0000000000005fe93705f151cf3b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p dir=3D"auto">Using Gentoo with clang on a MBR system I =
have come across an extra string the content <code class=3D"gmail-notransla=
te">/lib/ld-linux.so.2</code> is being added to <code class=3D"gmail-notran=
slate">/usr/lib/grub/i386-pc/diskboot.img</code> and <code class=3D"gmail-n=
otranslate">/usr/lib/grub/i386-pc/boot.img</code> taking it over 512 bytes =
meaning it can&#39;t be used on a MBR system.</p>
<p dir=3D"auto">You can use <code class=3D"gmail-notranslate">truncate</cod=
e> to remove the extra string then it will install and boot correctly but I=
 am highlighting this here in hopes of a better fix.</p>
<p dir=3D"auto">Steps to reproduce in Gentoo:</p>
<ol dir=3D"auto"><li>Use a clang stage3 on a MBR system.</li><li>emerge -va=
 sys-boot/grub</li><li>grub-install /dev/sda</li></ol>
<p dir=3D"auto">Error:</p>
<p dir=3D"auto"><code class=3D"gmail-notranslate">Installing for i386-pc pl=
atform.</code><br>
<code class=3D"gmail-notranslate">grub-install: error: diskboot.img size mu=
st be 512 bytes.</code></p>
<p>Workaround:</p><pre class=3D"gmail-bz_comment_text" id=3D"gmail-comment_=
text_0">1. truncate -s 512 /usr/lib/grub/i386-pc/diskboot.img
2. truncate -s 512 /usr/lib/grub/i386-pc/boot.img
3. grub-install /dev/sda</pre><p dir=3D"auto">I&#39;m not really sure what =
files I can attach to help debugging this one but if you can think of any p=
lease ask for them.</p></div>

--0000000000005fe93705f151cf3b--

