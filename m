Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkT8p-0001N7-27
	for mharc-grub-devel@gnu.org; Wed, 02 Dec 2020 09:29:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53820)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kkPOe-000523-KD
 for grub-devel@gnu.org; Wed, 02 Dec 2020 05:30:09 -0500
Received: from mail-wm1-x344.google.com ([2a00:1450:4864:20::344]:38594)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kkPOb-0007aU-S3
 for grub-devel@gnu.org; Wed, 02 Dec 2020 05:30:04 -0500
Received: by mail-wm1-x344.google.com with SMTP id g185so6427373wmf.3
 for <grub-devel@gnu.org>; Wed, 02 Dec 2020 02:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=bU0iNxgUT7O4r4NwJyL9XsjmQKlwTY37gKyU6/MX7bQ=;
 b=VgiSKJbWEbo/1yzYyDUECzV2Zc8trWxyA6vjUe3768iUWxj8XUQKol3qIpsztBm9g/
 LjfH0BIG1YIGhAI4CV/6lbvOuuAOwmM8dHtyHZdWuCThwVcyXIzpt20uv36pZRWsbFzt
 e8aSUzylFjh1GBm5gcnhlKBCPEy/lcPRFzDF/htvjuKc7niMR+H1fnpUT8PDOLxITHzQ
 tM1w2bcA28YCcaffxojxF4mjMIZdBc5cIVGrvppZgnTEyCVrwqK9CSNPCisxHARxQ0kn
 dPasEyI4v/+cgkW4fEJDKXtpso7Jy6cjp6iRgSZGDQ/F0JAakAdeIuou9yebdatAvmqe
 zgjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=bU0iNxgUT7O4r4NwJyL9XsjmQKlwTY37gKyU6/MX7bQ=;
 b=DFSGI05kKra0odrqY+b+zaiXjv94WJJxXadI62iY1rIl7U+vQQllpMAl/40qi6lQ6j
 N9121W0DTXY9pLPM+s2e+FB6MRfwCJvbouYCBxbjrW9Hx4DXI6rPQTgfwg7+C3r8D0Oj
 G9LeSvrXXPHkkRNq3cE7BnFcmwNrumBIeORLNMvYBKk5Tzo79hTbQqKWFrd9rq/HwK4j
 xmuUrSxasjoYU7RC+MUE88AZd4264n96tWfLkLk/iJQ3QioSR7DVUT9AnsE5DtANzyx9
 +UgJ7KybgS3k754l7iBxvzPATpFhpwA9UHZzbcs5Q0TXkKIb0B9vvLz2S8mPjXa2m6Lr
 SO7g==
X-Gm-Message-State: AOAM532iOjPmjNPT7h9oWU4O1ektjXpk7KKxLcqCR9BnhdVcUgQrNHFY
 75tEPQIUgfJvleKKqL5ih7LG0FwkHcuH93fe
X-Google-Smtp-Source: ABdhPJzNDC/vqUA/FyDVHSqjQxYwvKXzjlyE+QxP+24Zh70yTBIdjfgcgeiw/zslMfemlj+ZivK7qQ==
X-Received: by 2002:a1c:43c6:: with SMTP id q189mr2406529wma.7.1606904999335; 
 Wed, 02 Dec 2020 02:29:59 -0800 (PST)
Received: from rudolphp-notebook.9e.network (b2b-78-94-0-50.unitymedia.biz.
 [78.94.0.50])
 by smtp.gmail.com with ESMTPSA id f17sm1493859wmh.10.2020.12.02.02.29.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2020 02:29:58 -0800 (PST)
From: Patrick Rudolph <patrick.rudolph@9elements.com>
To: grub-devel@gnu.org
Cc: Patrick Rudolph <patrick.rudolph@9elements.com>
Subject: [PATCH 0/6] Add xHCI USB support
Date: Wed,  2 Dec 2020 11:29:21 +0100
Message-Id: <20201202102927.643312-1-patrick.rudolph@9elements.com>
X-Mailer: git-send-email 2.26.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::344;
 envelope-from=patrick.rudolph@9elements.com; helo=mail-wm1-x344.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 02 Dec 2020 09:29:55 -0500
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
X-List-Received-Date: Wed, 02 Dec 2020 10:30:09 -0000

Add basic support for xHCI USB controllers.
The code is based on seabios implementation, but has been heavily
modified to match grubs internals.

Changes done in version 2:
 * Code cleanup
 * Code style fixes
 * Don't leak memory buffers
 * Compile without warnings
 * Add more defines
 * Add more helper functions
 * Don't assume a 1:1 virtual to physical mapping
 * Flush cachelines after writing buffers
 * Don't use hardcoded page size
 * Proper scratchpad register setup
 * xHCI bios ownership handoff

 Tested:
 * Qemu system x86_64
   * virtual USB HID keyboard (usb-kbd)
   * virtual USB HID mass storage (usb-storage)
 * Intel C246 integrated xHCI (Supermicro X11SSH-F)
   * iKVM HID keyboard
   * USB3 HID mass storage (controller root port)
   * External USB HID keyboard

 TODO:
   * Test on more hardware
   * Test on USB3 hubs
   * Support for USB 3.1 and USB 3.2 controllers

Patrick Rudolph (6):
  grub-core/bus/usb: Parse SuperSpeed companion descriptors
  usb: Add enum for xHCI
  usbtrans: Set default maximum packet size
  grub-core/bus/usb: Add function pointer for attach/detach events
  grub-core/bus/usb/usbhub: Add new private fields for xHCI controller
  grub-core/bus/usb: Add xhci support

 Makefile.am                       |    2 +-
 grub-core/Makefile.core.def       |    7 +
 grub-core/bus/usb/ehci.c          |    2 +
 grub-core/bus/usb/ohci.c          |    2 +
 grub-core/bus/usb/serial/common.c |    2 +-
 grub-core/bus/usb/uhci.c          |    2 +
 grub-core/bus/usb/usb.c           |   44 +-
 grub-core/bus/usb/usbhub.c        |   55 +-
 grub-core/bus/usb/usbtrans.c      |    2 +
 grub-core/bus/usb/xhci-pci.c      |  195 +++
 grub-core/bus/usb/xhci.c          | 2383 +++++++++++++++++++++++++++++
 grub-core/commands/usbtest.c      |    2 +-
 grub-core/disk/usbms.c            |    2 +-
 grub-core/term/usb_keyboard.c     |    2 +-
 include/grub/usb.h                |   18 +-
 include/grub/usbdesc.h            |   11 +-
 16 files changed, 2697 insertions(+), 34 deletions(-)
 create mode 100644 grub-core/bus/usb/xhci-pci.c
 create mode 100644 grub-core/bus/usb/xhci.c

-- 
2.26.2


