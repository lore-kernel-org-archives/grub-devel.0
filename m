Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1So9dg-0002m1-UX
	for mharc-grub-devel@gnu.org; Mon, 09 Jul 2012 04:48:16 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42880)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fangyanxiang@gmail.com>) id 1So9da-0002kq-PJ
	for grub-devel@gnu.org; Mon, 09 Jul 2012 04:48:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fangyanxiang@gmail.com>) id 1So9dZ-0004f0-8n
	for grub-devel@gnu.org; Mon, 09 Jul 2012 04:48:10 -0400
Received: from mail-gh0-f169.google.com ([209.85.160.169]:47013)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fangyanxiang@gmail.com>) id 1So9dZ-0004ev-1U
	for grub-devel@gnu.org; Mon, 09 Jul 2012 04:48:09 -0400
Received: by ghrr18 with SMTP id r18so11376263ghr.0
	for <grub-devel@gnu.org>; Mon, 09 Jul 2012 01:48:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=rMyCzNqMbbMgsawFxWXwhP6Nh9wFMr8v3YVrCPEPro8=;
	b=AUA+GC5Zv+9ri4301/GWmwQXpDlRLBowHz7nimvFfQGoV8ZUPUVapfyZhHbzT93brm
	9y/EV0ZGeLfYqUrlwIKlvn/5g38K5bljX0bybxoETUZbtd8Q2Uxe0nai+1T7Dh0gjyjt
	2eTsGSZlJPcV36FLdlmhCJh2p2dPzKVJCRdmQ8S87teF4ajZzTdrhMzNVLt9q0r6GZtM
	iiES1TAzXyQXImUHmEP9H9po9AGtpY7pipzpWtyxQ7w7G/bXZ0UnFi9OidbSCjaHS3Yd
	+IIJ5n8okZZhT4VvVlBoJ5R2xSLsC9uqSM7skK47hxBK254GAjXiQwNTopoBF5dXQgbR
	KzPg==
MIME-Version: 1.0
Received: by 10.43.49.67 with SMTP id uz3mr19934878icb.47.1341823686043; Mon,
	09 Jul 2012 01:48:06 -0700 (PDT)
Received: by 10.231.23.139 with HTTP; Mon, 9 Jul 2012 01:48:05 -0700 (PDT)
Date: Mon, 9 Jul 2012 16:48:05 +0800
Message-ID: <CADoB5KFq1FXFvSW1TYC3Q=kmDjQVq+6pDeAmj-JkkUAy7G-pRQ@mail.gmail.com>
Subject: EHCI driver
From: yanxiang fang <fangyanxiang@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=bcaec5299f6928680c04c461ac2b
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.169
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
X-List-Received-Date: Mon, 09 Jul 2012 08:48:15 -0000

--bcaec5299f6928680c04c461ac2b
Content-Type: text/plain; charset=ISO-8859-1

The ehci driver cannot work for vmware ehci host controller.
It can detect usb device, but failed to get device descriptor.
Anyone get the same thing?

Frank

--bcaec5299f6928680c04c461ac2b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div>The ehci driver cannot work for vmware ehci host controller.</div><div=
>It can detect usb device, but failed to get device descriptor.</div><div>A=
nyone get the same thing?</div><div>=A0</div><div>Frank</div>

--bcaec5299f6928680c04c461ac2b--

