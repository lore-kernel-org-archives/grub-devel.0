Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aQaow-0004Ry-PT
	for mharc-grub-devel@gnu.org; Tue, 02 Feb 2016 08:16:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37309)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <quddnr145@gmail.com>) id 1aQaot-0004Ne-Hw
	for grub-devel@gnu.org; Tue, 02 Feb 2016 08:16:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <quddnr145@gmail.com>) id 1aQaos-0000yA-Lp
	for grub-devel@gnu.org; Tue, 02 Feb 2016 08:16:35 -0500
Received: from mail-ob0-x22c.google.com ([2607:f8b0:4003:c01::22c]:33120)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <quddnr145@gmail.com>) id 1aQaos-0000y0-Gb
	for grub-devel@gnu.org; Tue, 02 Feb 2016 08:16:34 -0500
Received: by mail-ob0-x22c.google.com with SMTP id is5so148566172obc.0
	for <grub-devel@gnu.org>; Tue, 02 Feb 2016 05:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=MgrTxyqG4pXSF+Yk9rcyfXkJpC7k3kAQrtrhbWBTMIc=;
	b=e12+cp8no4DMG9ALVqHnF+r/Og3CrQqtjYh4yeFbNlZ0uiZ+vvNZP1O4sWdkUuLSNA
	+E/c8J4Mq6fhc0ImFmBmeGs59faVnnyrU/W8rHgkkJR3WxsTdS6qYbi+YJq+HMx9/uye
	oNSoJ95vhpddCaUYOzLSFGK2q7uURgD6pNkh1OYBrsvGiXkRdGIzTBRa9NF5TxqLZlVd
	foCXgRscvz2yVNII8mv1TClSFntzXWYvjACRAtChfVHtIQkhi8ycf4kcFQtkTLs17NcL
	Or5RfHlA02YWpRr2HFoLrjEV9zfVRfbx40+TU9cXKhztG7fyfe4jUdTRnuF/oCEHIRvg
	XWxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=MgrTxyqG4pXSF+Yk9rcyfXkJpC7k3kAQrtrhbWBTMIc=;
	b=V59I5I28axK17hlyIgfMOpfB1MbMnNvDr6xdA8qnNOsbQsBxMhuyAwPs+t/xhZpnpf
	pjp7YFG74+MAajfe2UZ5icZBrgxtlqAKffpznBdasDUSE6w+7Dio6PPbU82lozw81JsI
	vABP3R0CNH0mOqsfnNiqQe+9h13SM3dVOsedOQJ6HE3voTnHRJ7Lyq8VU3sEGvs4Wc96
	rW84BFNhQ9FtBYZs5oEiB/lOpGdgIgAhqkHr7Azt35EhRXQU8ygjlkEoOIdO32aWwdCI
	4X9i16/mE/YmOy1aojWzaTPshR/GCBRbVqdrxa8gu50+XXTr5ruUrF+XgLb1sxtdNBn5
	p6wQ==
X-Gm-Message-State: AG10YOShaG74SJfq8WgawwOZhe1CuFTJ1Av4h/Kn4S5lXspA0lr+88ue8ps0dwmZR6m5spGN7mU/hYj0ggMLig==
MIME-Version: 1.0
X-Received: by 10.60.246.37 with SMTP id xt5mr13828578oec.72.1454418994041;
	Tue, 02 Feb 2016 05:16:34 -0800 (PST)
Received: by 10.202.234.135 with HTTP; Tue, 2 Feb 2016 05:16:34 -0800 (PST)
Date: Tue, 2 Feb 2016 22:16:34 +0900
Message-ID: <CAOxTRzqwQ8Eam54AXVMNqZB_X4CbinJvupekKjk3iK1DacBGFQ@mail.gmail.com>
Subject: [PATCH] usb: Remove a meaningless blank line
From: ByeoungWook Kim <quddnr145@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a1136988c7e98c5052ac94fdd
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c01::22c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Feb 2016 13:16:36 -0000

--001a1136988c7e98c5052ac94fdd
Content-Type: text/plain; charset=UTF-8

The `126 line` was a meaningless blank.
126 line was '^L'.

Signed-off-by: Byeoungwook Kim <quddnr145@gmail.com>
---
 grub-core/bus/usb/usbhub.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/grub-core/bus/usb/usbhub.c b/grub-core/bus/usb/usbhub.c
index 34a7ff1..98246b7 100644
--- a/grub-core/bus/usb/usbhub.c
+++ b/grub-core/bus/usb/usbhub.c
@@ -123,7 +123,6 @@ grub_usb_hub_add_dev (grub_usb_controller_t controller,
   return dev;
 }

-^L
 static grub_usb_err_t
 grub_usb_add_hub (grub_usb_device_t dev)
 {
-- 
2.5.0

--001a1136988c7e98c5052ac94fdd
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>The `126 line` was a meaningless blank.</div><div>126=
 line was &#39;^L&#39;.</div><div><br></div><div>Signed-off-by: Byeoungwook=
 Kim &lt;<a href=3D"mailto:quddnr145@gmail.com">quddnr145@gmail.com</a>&gt;=
</div><div>---</div><div>=C2=A0grub-core/bus/usb/usbhub.c | 1 -=C2=A0</div>=
<div>=C2=A01 file changed, 1 deletion(-)</div><div><br></div><div>diff --gi=
t a/grub-core/bus/usb/usbhub.c b/grub-core/bus/usb/usbhub.c</div><div>index=
 34a7ff1..98246b7 100644</div><div>--- a/grub-core/bus/usb/usbhub.c</div><d=
iv>+++ b/grub-core/bus/usb/usbhub.c</div><div>@@ -123,7 +123,6 @@ grub_usb_=
hub_add_dev (grub_usb_controller_t controller,</div><div>=C2=A0 =C2=A0retur=
n dev;</div><div>=C2=A0}</div><div>=C2=A0</div><div>-^L</div><div>=C2=A0sta=
tic grub_usb_err_t</div><div>=C2=A0grub_usb_add_hub (grub_usb_device_t dev)=
</div><div>=C2=A0{</div><div>--=C2=A0</div><div>2.5.0</div><div><br></div><=
/div>

--001a1136988c7e98c5052ac94fdd--

