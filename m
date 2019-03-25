Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8RTG-0000c5-Cu
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 11:25:06 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54020)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8RTD-0000aG-SU
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:25:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8RTC-0007l5-W3
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:25:03 -0400
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:38725)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h8RTC-0007kb-Nf
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:25:02 -0400
Received: by mail-ed1-x541.google.com with SMTP id q14so7896285edr.5
	for <grub-devel@gnu.org>; Mon, 25 Mar 2019 08:25:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=gixz5wzS5XOqBGHs12RcRsvAet5VD1fhjjS4prB39A8=;
	b=NsXcoSWAIa0J5wRpE0tZ9cIojKEa1VtLfFmrWnd5jQNuJg/vItzSeSDfD/4KhNY/eq
	LPE0opyNXDkDxVbEJpdsy48JQJxGWEhVop3xmPser0uDq8DkAYtvvAU+o/puc5UYwko0
	MfrRmvIRtUCsq1BDQUbop9yRqHO8F5+I3QO6VIH+xw2jxct4pGDW2bN8vJmeaIrfmZAi
	wUb2bRt85FY+B9KbalqFrCQeqxSXrq3E5OlVbadiDnzGP/4Z3zdyepKR4OdernyT63RZ
	KyQaPw45rsCeb2BUtZ6B64DaM/QtglJxlPvueyfq9pPu1tIvkQSRksQw66tZTerVFy5i
	POgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=gixz5wzS5XOqBGHs12RcRsvAet5VD1fhjjS4prB39A8=;
	b=BaMNMrdApVjXRSHVZMvlkJuuPfsL/yqUkD50X6ShSSUsQl6Q1sjbqPrlntRgO5oxdf
	Yl6FC6HVvs2d0bJ8ACkjMX6uMErLMPPChhtxx4ndFbL4UVObQpcuTqQRcHJXvu4fULBL
	uxyf6Sest39nrZbqvw7UyhMXptXR70FwLtxZnnZMjKIP1XzgidOIn6yYcCh7H+aVTjVp
	wuZHtVV2UwsSalm2zabBnAHlKHYh0ywjx0wX378mxu1H+NkQ1XEq61yJQDA/CxfnTt8R
	+VmfHf4N1pLVm0GgGyCp6/ptFz24Rjyy+NNjDcUw6tck7cOJ9Z3JT4/kPPxs50plS4xn
	jQFg==
X-Gm-Message-State: APjAAAXFfoPgTi8+WK8gk7+F+eCd88DMmvhTy/KCDi5uOf0i0yS+RxQ8
	EJhB7cOENFKLoJG3tbJShZYvygYGqLEIjrpL9PKLSpkBD8o=
X-Google-Smtp-Source: APXvYqyZn7+q6rAqfONjlAdFuOfhMdgsRui0fnehyS07ld6quf2KpX6FOQxpnRcUCG7TssCk2j6/AN8UeS6vWx5JbWE=
X-Received: by 2002:a17:906:6ada:: with SMTP id
	q26mr14338031ejs.138.1553527501392; 
	Mon, 25 Mar 2019 08:25:01 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 25 Mar 2019 16:24:50 +0100
Message-ID: <CAEaD8JNv5FyuYTUie=XFhirg=M0fmQ86W8tF4fxUWWVBcROweA@mail.gmail.com>
Subject: [PATCH] hostfs: #undef open and close.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::541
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
X-List-Received-Date: Mon, 25 Mar 2019 15:25:04 -0000

From 0cfd6226d200cce722e99230f5564e1bd9e45eff Mon Sep 17 00:00:00 2001
From: Vladimir Serbinenko <phcoder@google.com>
Date: Mon, 25 Mar 2019 16:14:54 +0100
Subject: [PATCH] hostfs: #undef open and close.

Unlike in case of disks in this case it's just a single place, so it's easier to
just #undef

Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
---
 grub-core/kern/emu/hostfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/kern/emu/hostfs.c b/grub-core/kern/emu/hostfs.c
index 7b28c001f..0c6afcfae 100644
--- a/grub-core/kern/emu/hostfs.c
+++ b/grub-core/kern/emu/hostfs.c
@@ -173,6 +173,9 @@ grub_hostfs_label (grub_device_t device
__attribute ((unused)),
   return GRUB_ERR_NONE;
 }

+#undef open
+#undef close
+
 static struct grub_fs grub_hostfs_fs =
   {
     .name = "hostfs",
-- 
2.11.0


-- 
Regards
Vladimir 'phcoder' Serbinenko

