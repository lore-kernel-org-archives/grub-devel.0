Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pRrJt-0000Bb-Jy
	for mharc-grub-devel@gnu.org; Tue, 14 Feb 2023 04:09:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pRrJs-0000BR-4Q
 for grub-devel@gnu.org; Tue, 14 Feb 2023 04:09:48 -0500
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pRrJp-0001Cb-SV
 for grub-devel@gnu.org; Tue, 14 Feb 2023 04:09:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net; s=s31663417;
 t=1676365782; bh=bgTayyZtzzJ+gZBY7SfpUpduRYCdtwxxRDzlHVSk2RQ=;
 h=X-UI-Sender-Class:Date:From:To:Subject:References:In-Reply-To;
 b=jQMa4h4Wbsil8u3/enzmMef8wqbsLk/qH/FQPKK4h9+jmx01/da9oDZGpcdDtPeui
 2kGuXEO94oiiPqIFUJk9RBEbhBSEz4AWYglkib3pahzCCslFzrkPLK710Zha9CYBnO
 GJ2oFFk2Ca7QQSecSdjEBjHEHUynUAGQQRWr918IoD2wyR40OCNJARezwfjlRfStwG
 TeKhWcJsuVDm/ei/ZIRIbb0XLYH+dMPzVebiIXIUfEBxbZhbXN2w2/e8eD4z+Lzbhe
 MU7h5W10bZxezZWqn8vFlTgSOqLG2mHqBGmmt7gOC2Q7/iWlnnytpsO3+N5Aa6jG2z
 07aWczvP5SozA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.243.254]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MFsUp-1pLZOb32Df-00HMlE for <grub-devel@gnu.org>; Tue, 14 Feb 2023 10:09:42
 +0100
Date: Tue, 14 Feb 2023 10:10:02 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: make check: grub-mkrescue fails missing unicode.pf2. Leftovers in
 /tmp
Content-Type: text/plain; charset="utf-8"
References: <20230213160053.441da7b2@crass-HP-ZBook-15-G2>
In-Reply-To: <20230213160053.441da7b2@crass-HP-ZBook-15-G2>
Message-Id: <2253139101359014739@scdbackup.webframe.org>
X-Provags-ID: V03:K1:8FAPpEy/Vc52cvnyRus1jbGPY3YIZ0ZgWOU9LTXNuJ7vTLcMXa1
 u5XpPe1T606pUDbu26C22uZJb9cKHDlzJ5Q2HgMbIUQ03furnOXsGpjXXt7DgeWxTwb9647
 bBO81YFbGOHtIjHxTWCteEc17xg81xy0jboSiF6IRQQpoffN8Ijbl+brMN2zAW901HCrXcO
 OzKKOarfSXUMwxKp7xUww==
UI-OutboundReport: notjunk:1;M01:P0:g0iaJmR5sRQ=;UgqcrkE0XqeAgGnDxwgDy8vdU3X
 GCOi8CwrTEYkDySyMTpnJYw5VmN6CTJYIdZLtcpFAY4lMEWJJV26+2STWMIxLJc+1XtONzvOS
 cmN+DrMTCTex5hnS2bGndEPdyT6tcsRvzmAOCzrlNakJ4XKioqG/D2/7YVbZCIQ0Erk2ooyLw
 KAANXBPHz/BxuJt9d4X8O31EndFG77r+MftwJgBysIgfirWNQ8E++wOXNe+kDyd9c/PYf792e
 0lz/HhLi1cuFQr9QkN8wQAdnww9wga1nW/H6I9CRpJUl3QutvGUlDcAsbJLaaeVVHNM5v04OD
 d2Y07uJHfICpMu7eiAJ3ExFPJVrsPEqg/+k3COqzJo3vk7fyv4E3LTGcKXF4VB6yqFt7NJNip
 E5GEqGloI6+X0V2egvZtqMQ8zS4bx0Gi60V0bL4yKICLMEue5wx0H977QoVTnTVfk7azlqLBo
 93HtkzN97hQN3IH91xnAzxWQRzFobI9vUNvpbGKktVUyAmyrrtW4l50uJL/CT72fpdiMsuGGG
 3seGpxDPyfVhO9nZqmnWIREcvbhE9R0JGE0TfVctyLYA7xrPWY1xSirzlMhk5xRVo+zQMH8fV
 bakC3RhYN5rs/xmubhCep2ABDLlOjbk9E0jJB3fZTQNUBnEK1y8+Auh4+VkJjd9ED978II2aW
 S2IdabuIcQshPu2ROM0hWpi4f/sqTlYLJRZRTaxn0VnwevNip5MMX8HQndfRJ9aWzUKYFw8en
 Ab09PRgkCM8g1NQhvlHcJGeLexEzgaqngKfbojVadna3QOhwaHCoRArlhthY8z5wnGLOQ5dnl
 NVAxCHEvDCKwweaTUf9SIiq72fdE4mu7NpEyUhQV8V7hzN836f5LjMpPkzN0ptKNgjQvJUK9v
 rmdNYjANDGDjXGZ8VXQl53vEIIukUCssJzbnvVjHmjYyhP2ZCMaEwRCu2gXje2MJ4kqvfGoxk
 IfVmmOGjyRLCACqeKQ4SwQmjEiQ=
Received-SPF: pass client-ip=212.227.17.22; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 14 Feb 2023 09:09:48 -0000

Hi,

Glenn Washburn wrote:
> You have the package xfonts-unifont installed correct?

Urm, no. (I have no desktop running. Just fvwm.)
Is the need for this package documented somewhere ?

Well, now it is installed. I do

  $ ./configure
  ...
  GRUB2 will be compiled with following components:
  ...
  With unifont from /usr/share/fonts/X11/misc/unifont.pcf.gz
  ...
  $ make
  ...
  $ make check

The complaints about the xorriso run do not appear any more.


Now grub_func_test fails with other log messages:

  qemu-system-i386: -fw_cfg name=etc/sercon-port,string=0: warning: externally provided fw_cfg item names should be prefixed with "opt/"
  Functional test failure: shift_test:
  shift_test: PASS
  ...
  cmdline_cat_test:
   tests/video_checksum.c:checksum:615: assert failed: 0 Checksum cmdline_cat_2560x1440xrgba8888:44 failed: 0x62031fea vs 0x8071678a
   ... about 300 lines of this kind ...
   tests/video_checksum.c:checksum:615: assert failed: 0 Checksum cmdline_cat_640x480xi16:1 failed: 0x46514dfc vs 0xc69be699
  cmdline_cat_test: FAIL
  ...
  gfxterm_menu:
   tests/video_checksum.c:checksum:615: assert failed: 0 Checksum gfxterm_high_2560x1440xrgba8888:18 failed: 0xc4dbc501 vs 0xfc345163
   ... about 1400 lines ...
    tests/video_checksum.c:checksum:615: assert failed: 0 Checksum gfxterm_menu_640x480xi16:1 failed: 0x3bc388a0 vs 0xd9f04953
  gfxterm_menu: FAIL
  ... more passed tests ...
  TEST FAILURE
  FAIL grub_func_test (exit status: 1)

Those messages are outside my range of knowledge.
If i shall try to tackle them, i'd need exact instructions.


Have a nice day :)

Thomas


