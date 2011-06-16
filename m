Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QXHAi-0004Rj-Kz
	for mharc-grub-devel@gnu.org; Thu, 16 Jun 2011 14:20:04 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33071)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sonu.itbhu@googlemail.com>) id 1QXHAe-0004PI-8L
	for grub-devel@gnu.org; Thu, 16 Jun 2011 14:20:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sonu.itbhu@googlemail.com>) id 1QXHAc-0007mb-KQ
	for grub-devel@gnu.org; Thu, 16 Jun 2011 14:19:59 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:47980)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sonu.itbhu@googlemail.com>) id 1QXHAc-0007mO-9V
	for grub-devel@gnu.org; Thu, 16 Jun 2011 14:19:58 -0400
Received: by wyf19 with SMTP id 19so1527265wyf.0
	for <grub-devel@gnu.org>; Thu, 16 Jun 2011 11:19:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	bh=Q+hJOaslGXjnGm2kJIBiRuVMObmru4MBGqwShjL2Z9A=;
	b=Tjb87z7PqDY0EEXVSnQs9XyJFsg+35txHQFuUCfgXO0C3elSCOIhRGPqu9HgyJ88Yl
	g4kz5DvAycVbGanEVJSRVmLOz9yAnZndOl5M9VsMFo+5Wyfhr/KJyhigX5/UMJ1TmBqz
	5vOPSvdBpKMLxABO46rAQcTgvqJOsb7MpFC6A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=mime-version:sender:from:date:x-google-sender-auth:message-id
	:subject:to:content-type;
	b=rb9tFoo6I5ua2cb4x8XkVL7Cd6GPK7EGAzzevwEdJ1wKCaGeJxEwxB7+XZa12J99YY
	LSKe/vvuzLfbgsT/AvV8+I/FUAW+KCPmKKJ+JGdP7IlGAdmQ8djdqRYfAlTCXj78uVxp
	Z/nn7u50A55rF4kaoM0s0R4QEUzGX9wBuNI3Q=
Received: by 10.216.233.211 with SMTP id p61mr1139118weq.107.1308248396314;
	Thu, 16 Jun 2011 11:19:56 -0700 (PDT)
MIME-Version: 1.0
Sender: sonu.itbhu@googlemail.com
Received: by 10.216.158.138 with HTTP; Thu, 16 Jun 2011 11:19:33 -0700 (PDT)
From: Harshit Jain <hjain.itbhu@gmail.com>
Date: Thu, 16 Jun 2011 23:49:33 +0530
X-Google-Sender-Auth: XQ781rMy8J8QPh1oj9qHnXzQ4SI
Message-ID: <BANLkTi=g7Y4zj5sQPRUcNvotdYMszyExng@mail.gmail.com>
Subject: Need help with hostdisk.c
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd60530f0ba2704a5d8500b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Thu, 16 Jun 2011 18:20:02 -0000

--000e0cd60530f0ba2704a5d8500b
Content-Type: text/plain; charset=ISO-8859-1

Hi,

I am working on giving GRUB2 support on illumos. This will need changes in
grub/grub-core/kern/emu/hostdisk.c. However, I am not able to determine what
changes should be done in this file (eg, Different libraries have been
included in this file depending on the kernel. What libraries I should
include for solaris? ). I am not able to understand the purpose of functions
properly. Kindly help me with hostdisk.c


-- 
Harshit Jain,
India

--000e0cd60530f0ba2704a5d8500b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi,<br><br>I am working on giving GRUB2 support on illumos. This will need =
changes in grub/grub-core/kern/emu/hostdisk.c. However, I am not able to de=
termine what changes should be done in this file (eg, Different libraries h=
ave been included in this file depending on the kernel. What libraries I sh=
ould include for solaris? ). I am not able to understand the purpose of fun=
ctions properly. Kindly help me with hostdisk.c <br>

<br clear=3D"all"><br>-- <br>Harshit Jain,<br>India<br><br>

--000e0cd60530f0ba2704a5d8500b--

