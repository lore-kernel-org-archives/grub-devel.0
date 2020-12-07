Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmB9g-0004QE-TD
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2020 02:41:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54018)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kmB9f-0004Px-KK
 for grub-devel@gnu.org; Mon, 07 Dec 2020 02:41:55 -0500
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443]:36640)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kmB9b-0007i1-16
 for grub-devel@gnu.org; Mon, 07 Dec 2020 02:41:55 -0500
Received: by mail-wr1-x443.google.com with SMTP id z7so11756980wrn.3
 for <grub-devel@gnu.org>; Sun, 06 Dec 2020 23:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=nvcdyNw4GAp0pp+ZxJLKYMv5yQt7abAcA9XJPjIil+4=;
 b=TEC+UylRKT+j/VXa8CY7U9F8jik3G+IxWUq5CKk663DJX/BW2as/nqL8XDYX4HIdVF
 Qfuc8lARSMfXLU1qNRqEG9TwrmffNIc29OeZwwC/VwiQx20+Db/1w9c+pMGfDM409eBH
 XpJ7kxQRwE5guXOkTcSnWEqmtQGL3BQE1g51bf8/p5jqFYqKwSUqfi6gYXf6qkiPcjui
 jNuc2/0Tawk2yhbb2i3K3/Oe0uLbm0lgKA/MdyLDtEvNQUc7UFp/R3YqbeWR2wFPrqmp
 KxalVE7QIgRHvb/mtrdkV6eYK1eoPE7L0OEltaF/kDTJ2d6Ujv/Mh7Wto1T2oodZE2DR
 iaTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=nvcdyNw4GAp0pp+ZxJLKYMv5yQt7abAcA9XJPjIil+4=;
 b=lQ2rwO0ko4xTKAhY4VY9Drqo+Pn9zU1Ewoq7Kubrcj8fQdjTczlznZlJABy4yc87AH
 KijmPXB70qRHVNsXmSsyxB0yHuvmVN0yK7tnty6bWbawyvYlhjZzWrt2dszwMl6lZoX8
 vND9+/XmixMES8TrUOxMRNe8SUFx0/XoAroYdT7HcGvbZYJP940lx7RyrYgAVdb55TLR
 03evYQNhvF4qBYiqMbcotDCQHBo99Xhh3Q0tQlZka/g4Xc7AgAQq6hxa5UFbZFwtAFu2
 hhqF47DlT8Kox3a4SiD5n6ApNTgCmC0ni3zuy02Xt1D2ghMkgZ2T4OTaflMLOjlMYBiD
 zcRQ==
X-Gm-Message-State: AOAM533aKoiVflEzptt4guQ6aQ8UvW/XOtQXBXy0aD6PzSA78vhU/V/D
 kIBH9i67ObYO+UYLkbXv8a0gs1aZ8PAXxf7z
X-Google-Smtp-Source: ABdhPJwIUzKEroZ+rrSWzcJfTg44CPth0Q20Bc6xhtSGnuWmadf/VF2H86+y+Q+PeI+Sb+hxgrrTdA==
X-Received: by 2002:adf:f98a:: with SMTP id f10mr18469826wrr.154.1607326908573; 
 Sun, 06 Dec 2020 23:41:48 -0800 (PST)
Received: from rudolphp-notebook.9e.network (b2b-78-94-0-50.unitymedia.biz.
 [78.94.0.50])
 by smtp.gmail.com with ESMTPSA id h83sm13979687wmf.9.2020.12.06.23.41.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2020 23:41:47 -0800 (PST)
From: Patrick Rudolph <patrick.rudolph@9elements.com>
To: grub-devel@gnu.org
Cc: Patrick Rudolph <patrick.rudolph@9elements.com>
Subject: [PATCH v2 0/7] Add xHCI USB support
Date: Mon,  7 Dec 2020 08:41:20 +0100
Message-Id: <20201207074127.59286-1-patrick.rudolph@9elements.com>
X-Mailer: git-send-email 2.26.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::443;
 envelope-from=patrick.rudolph@9elements.com; helo=mail-wr1-x443.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Mon, 07 Dec 2020 07:41:55 -0000

Add basic support for xHCI USB controllers and non root xHCI hubs.
The motivation is to use this code on platforms that do not provide
user input by runtime services (like BIOS or UEFI platform) do.
This is the case when GRUB is used as coreboot payload for example.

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

Changes done in version 3:
 * Several bug fixes for real hardware
 * Fixed a race condition detecting events, which doesn't appear on
   qemu based xHCI controllers
 * Don't accidently disable USB3.0 devices after first command
 * Support arbitrary protocol speed IDs
 * Coding style cleanup
 * Support for non root SuperSpeed hubs

Changes Tested:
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

Patrick Rudolph (7):
  grub-core/bus/usb: Parse SuperSpeed companion descriptors
  usb: Add enum for xHCI
  usbtrans: Set default maximum packet size
  grub-core/bus/usb: Add function pointer for attach/detach events
  grub-core/bus/usb/usbhub: Add new private fields for xHCI controller
  grub-core/bus/usb: Add xhci support
  grub-core/bus/usb/usbhub: Add xHCI non root hub support

 Makefile.am                       |    2 +-
 grub-core/Makefile.core.def       |    7 +
 grub-core/bus/usb/ehci.c          |    2 +
 grub-core/bus/usb/ohci.c          |    2 +
 grub-core/bus/usb/serial/common.c |    2 +-
 grub-core/bus/usb/uhci.c          |    2 +
 grub-core/bus/usb/usb.c           |   44 +-
 grub-core/bus/usb/usbhub.c        |   95 +-
 grub-core/bus/usb/usbtrans.c      |    6 +-
 grub-core/bus/usb/xhci-pci.c      |  195 +++
 grub-core/bus/usb/xhci.c          | 2496 +++++++++++++++++++++++++++++
 grub-core/commands/usbtest.c      |    2 +-
 grub-core/disk/usbms.c            |    2 +-
 grub-core/term/usb_keyboard.c     |    2 +-
 include/grub/usb.h                |   18 +-
 include/grub/usbdesc.h            |   12 +-
 include/grub/usbtrans.h           |    4 +
 17 files changed, 2852 insertions(+), 41 deletions(-)
 create mode 100644 grub-core/bus/usb/xhci-pci.c
 create mode 100644 grub-core/bus/usb/xhci.c

-- 
2.26.2


