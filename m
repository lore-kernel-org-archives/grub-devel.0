Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLAWr-0008Bs-7y
	for mharc-grub-devel@gnu.org; Mon, 29 Apr 2019 13:57:25 -0400
Received: from eggs.gnu.org ([209.51.188.92]:48018)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mathieu.tl@gmail.com>) id 1hLAWo-00088E-BS
	for grub-devel@gnu.org; Mon, 29 Apr 2019 13:57:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mathieu.tl@gmail.com>) id 1hLAWn-0005VA-6I
	for grub-devel@gnu.org; Mon, 29 Apr 2019 13:57:22 -0400
Received: from mail-qt1-x843.google.com ([2607:f8b0:4864:20::843]:35694)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <mathieu.tl@gmail.com>)
	id 1hLAWn-0005UM-2M
	for grub-devel@gnu.org; Mon, 29 Apr 2019 13:57:21 -0400
Received: by mail-qt1-x843.google.com with SMTP id e5so6073043qtq.2
	for <grub-devel@gnu.org>; Mon, 29 Apr 2019 10:57:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:mime-version
	:content-transfer-encoding;
	bh=VPRrhtm2shjTzpdqTmPW3VxI2rtl80YF/+iznjmQKzo=;
	b=IEaWpd8175ikRAp7wImMZ4Rp0LJVpAevIjC6HwOgIsxt+tEQBoDJfQhRqG1NJlxXa7
	y3tLrOMR8Xmw0BKY+PQMc3eBi6Qt5WMbLPP/86uZNo2/4Vgc0SxyfXaI4pJgB/QS20nI
	SDNLLYTko5pF3ODjxQTX3pg7CJj6Vzreaeox0MYBKcxv6eLWXK7CbVHb4miRUsoUDWKC
	w7+wuQ516ZBFSdXqJSFcSatDfsL8qEAsusiE/lwcU05k3+85QKsDEPp2I4tLo1T2gnkn
	efUdpC2rA/ATVkvMY1/9eC55QYCGKQb49C2vBOf0V8p71jWN9HISA5tjRQvRJ6vEKrz+
	owYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
	:content-transfer-encoding;
	bh=VPRrhtm2shjTzpdqTmPW3VxI2rtl80YF/+iznjmQKzo=;
	b=BymNbD9N4VgUws3d8Jd4MigqrLgMSyF/POLJoeac+ObzcFHPL6J8PFSl1VN2wB8GtY
	pLKNJLXwwoFE/ZIc93b5UY0VvS9i6UQVM/65FEg6gdBP+9JfxKzpfexH4xYk7YdC9opw
	R1ZgQE6kI+7ViBmDlldpGFqd3gl/mMUpFT+MWYrp9kNQWJwI0xaq59cWBAVniq9Q8GVo
	SbDn5P5/5DXBxHDCHqj4HByJYc0l/NNS+V1RA3bw4CFkuL9G9g0lEi8ivDg7Ru07vkxD
	OaupnF56IIcoLWyG+8SGaxidgMfs9YolCr5gWxnWBtMekA4fUcg5sR5FuHhwDbn4UpLW
	nLjQ==
X-Gm-Message-State: APjAAAVY1VBTECZfseuzDYhuJgItLP2jF/DplNWIeBAnk3dkaQ8Quoob
	kVxHPIn4ffxhLemKfLbVMbDDMFGi5LQ=
X-Google-Smtp-Source: APXvYqwpR1O5WxVFlPjnhHbxTAwOGFKwJ/qaaVdR/7XeKnJE+OYGvB9kXENtd/dz4SMonX46iwTblg==
X-Received: by 2002:ac8:3f39:: with SMTP id c54mr32142758qtk.342.1556560639494;
	Mon, 29 Apr 2019 10:57:19 -0700 (PDT)
Received: from demeter.home.cyphermox.net
	(modemcable012.3-130-66.mc.videotron.ca. [66.130.3.12])
	by smtp.gmail.com with ESMTPSA id
	h6sm19128638qta.97.2019.04.29.10.57.18
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 29 Apr 2019 10:57:18 -0700 (PDT)
From: Mathieu Trudel-Lapierre <mathieu.tl@gmail.com>
X-Google-Original-From: Mathieu Trudel-Lapierre
	<mathieu.trudel-lapierre@canonical.com>
To: grub-devel@gnu.org
Cc: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
Subject: [PATCH] video: skip 'text' gfxpayload if not supported,
	to fallback to default
Date: Mon, 29 Apr 2019 13:57:02 -0400
Message-Id: <20190429175702.4010-1-mathieu.trudel-lapierre@canonical.com>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::843
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 29 Apr 2019 17:57:23 -0000

On UEFI, 'text' gfxpayload is not supported, but we still reach parse_modespec
with it, which will obviously fail. Fortunately, whatever gfxpayload is set,
we still still have the 'auto' default to fall back to. Allow getting to this
fallback by not trying to parse 'text' as a modespec.

This is because 'text' correctly doesn't parse as a modespec, and ought to have
been ignored before we got to that point, just like it is immediately picked if
we're running on a system where 'text' is a supported video mode.

Bug: https://savannah.gnu.org/bugs/index.php?56217

Signed-off-by: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>

Patch-Name: skip_text_gfxpayload_where_not_supported.patch
---
 grub-core/video/video.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/video/video.c b/grub-core/video/video.c
index f252663c1..983424107 100644
--- a/grub-core/video/video.c
+++ b/grub-core/video/video.c
@@ -663,6 +663,8 @@ grub_video_set_mode (const char *modestring,
 
 	      return GRUB_ERR_NONE;
 	    }
+	  else
+	    continue;
 	}
 
       err = parse_modespec (current_mode, &width, &height, &depth);
-- 
2.20.1


