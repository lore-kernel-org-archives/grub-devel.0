Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KhvQN-0001nn-12
	for mharc-grub-devel@gnu.org; Mon, 22 Sep 2008 20:06:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KhvQL-0001l8-6j
	for grub-devel@gnu.org; Mon, 22 Sep 2008 20:06:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KhvQI-0001kW-2f
	for grub-devel@gnu.org; Mon, 22 Sep 2008 20:06:36 -0400
Received: from [199.232.76.173] (port=36797 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KhvQH-0001kT-Vr
	for grub-devel@gnu.org; Mon, 22 Sep 2008 20:06:34 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:27441)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <y.volta@gmail.com>) id 1KhvQH-00077d-Dt
	for grub-devel@gnu.org; Mon, 22 Sep 2008 20:06:33 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1275696tia.10
	for <grub-devel@gnu.org>; Mon, 22 Sep 2008 17:06:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to:subject
	:date:mime-version:content-type:content-transfer-encoding:x-priority
	:x-msmail-priority:x-mailer:x-mimeole;
	bh=o0pm4oChzFgIKpvswfPHg8VE2z86y01DhJi99rWF4vY=;
	b=tAAfBAvgeIP2DSx6Yk9beFrWk187KVu8gXq2fXoBWNQxwTCSR+vZ6JFoDANtqkBVR4
	xqhtWCUmTapcTcZ8ZA7URX9tnJ4flise1yCpRjNOT6vsk9uRqcmKYi0xO6QnDYJgdT0z
	X8jgnJr3NBhSkArTEaXjT8dMQxvWYHNlZMEnk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:subject:date:mime-version:content-type
	:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer
	:x-mimeole;
	b=X0IkIg3cSpMQ9l8WG4rhLSD6UDn07c8lB5oQauwkWaUMf6BaREgiDR4RduAeGwzScN
	3oHw1A55EZVeWtiv8r9jkmWUefcuxjLXX4Wz2pUV43qHGw/ahDpQvf4yw50qTzoj1WKi
	WkL2uj0chwumiQxaUWw89v1PO75i/tiBO1Kgk=
Received: by 10.110.95.15 with SMTP id s15mr5960692tib.45.1222128391189;
	Mon, 22 Sep 2008 17:06:31 -0700 (PDT)
Received: from hp2003 ( [221.219.34.22])
	by mx.google.com with ESMTPS id b4sm2778788tic.2.2008.09.22.17.06.28
	(version=SSLv3 cipher=RC4-MD5); Mon, 22 Sep 2008 17:06:30 -0700 (PDT)
Message-ID: <A86190B3654A4CF4B5318C9A53244713@hp2003>
From: "y.volta" <y.volta@gmail.com>
To: <grub-devel@gnu.org>
Date: Tue, 23 Sep 2008 08:06:28 +0800
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: base64
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook Express 6.00.3790.3959
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.3790.4325
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Compiling error since rev 1850
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Sep 2008 00:06:37 -0000

T24gbXkgYnVpbGQgc3lzdGVtICggU2xhY2t3YXJlIDEwLCBnY2M6IDMuMy40LCBhdXRvY29uZjog
Mi42MSApLCAuL2NvbmZpZ3VyZSB3aWxsIHNob3cNCg0KDQoiY2hlY2tpbmcgYnVpbGQgc3lzdGVt
IHR5cGUuLi4gY29uZmlndXJlOiBlcnJvcjogY2Fubm90IGd1ZXNzIGJ1aWxkIHR5cGU7IHlvdSBt
dXN0IHNwZWNpZnkgb25lIg0KDQoNCndoZW4gaSBzcGVjaWZ5IHRoZSB0YXJnZXQgd2l0aCAiIC4u
L2dydWIyL2NvbmZpZ3VyZSAtLXRhcmdldD1pNjg2LXBjLWVsZiIgaXQgc2hvd3MgdGhlIGxhc3Qg
bWVzc2FnZSBhZ2Fpbi4NCg0KU28sIHdoYXQncyB3cm9uZyB3aXRoIG1lIHdoZW4gdXNpbmcgdGhl
IGxhc3Rlc3Qgc3ZuIHZlcnNpb24/DQoNCmFueSBzdWdnZXN0aW9uPw0KDQoNCi0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0NClJlZ2FyZHMhDQpZLlZvbHRh



