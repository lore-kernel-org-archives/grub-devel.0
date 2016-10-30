Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c0uRO-0007DR-FG
	for mharc-grub-devel@gnu.org; Sun, 30 Oct 2016 14:02:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54361)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c0uRM-0007DK-9G
	for grub-devel@gnu.org; Sun, 30 Oct 2016 14:02:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c0uRI-0002wA-9x
	for grub-devel@gnu.org; Sun, 30 Oct 2016 14:02:40 -0400
Received: from mail-lf0-x231.google.com ([2a00:1450:4010:c07::231]:35500)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c0uRI-0002vq-28
	for grub-devel@gnu.org; Sun, 30 Oct 2016 14:02:36 -0400
Received: by mail-lf0-x231.google.com with SMTP id f134so84124891lfg.2
	for <grub-devel@gnu.org>; Sun, 30 Oct 2016 11:02:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-transfer-encoding;
	bh=I0WsCZmi6Aork+l/ETykZGojSFNx2iGtdLygwAHoTDE=;
	b=MiPT73+v5v+wpl0ZLunfIxV7R6XebaZVYlkB3EJaBhISnkXHGKLTxUqCSuOWvQ6OM/
	I1XwGVJBJqykgBxV8PTIOkLSFOrQw9ipb1uYk3GKCM+EFgXWm2LB4WYR8X0+NEvo3YCf
	pW+dO6FBrhPEpvFJ7s/wcaP9I2242bAiNQm0hR3UVTwyKHsKFbyJ0Rb3KJ1JiW2lE3Sw
	QSDSg2qSY4UVHes0j9oDLrrXVsXAkod2b3xz8gNlnsrkWoTSFpFq/68FNmrvXMI8Yyx2
	pcXvERqDPABFsKQigIdm0CkiYsot466riQFo1mCJ46GRQbL+v55ps89j0IsjOGhN2t1t
	DWSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-transfer-encoding;
	bh=I0WsCZmi6Aork+l/ETykZGojSFNx2iGtdLygwAHoTDE=;
	b=DHwg7eCoMIaVm2jX4gqdj4b/Vyx9OkAVAlb5wdHAB84CPyh/yltIS06v9KQ+zbSsGm
	k73mg9HiRFc9sr81xXNdkhaf1fzl56FrwFzKeIdfPtskWYtOJIfJrk7Ix22QC3sPfuwk
	JnM8qpTLIJt2E0hqn5KLbhe0UaWU1W8H/XN2FgyCa6HiHuN7SzSrwdHtzjfARDIEei6Q
	cxcN7+t9273rhH/3W2BI1JGLaA6IEhsTxFedNE9ow6eLEaVy15o+MKIpbyHDmHQcOR33
	Th1DCiqw3w4GWIVGFieaJ5Wt1l4AuU5F0NvKcmvejrGnfU0McL3sX4ZwvnARxCSZYIFb
	X26Q==
X-Gm-Message-State: ABUngvcvp+RFkONH/zr0cFaGrQKFXIp5KbcnErhQLcV+tTf1tO+HpMIMihAUlIRD2NOraw==
X-Received: by 10.25.43.12 with SMTP id r12mr15177614lfr.104.1477850553326;
	Sun, 30 Oct 2016 11:02:33 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-90-55.pppoe.spdop.ru.
	[109.252.90.55]) by smtp.gmail.com with ESMTPSA id
	127sm1599256ljf.27.2016.10.30.11.02.32 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 30 Oct 2016 11:02:32 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: grub translations outdated
Message-ID: <75b786e9-da3a-35f7-e5e0-2af67e649523@gmail.com>
Date: Sun, 30 Oct 2016 21:02:32 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::231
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
X-List-Received-Date: Sun, 30 Oct 2016 18:02:41 -0000

I noticed that translations at
http://translationproject.org/domain/grub.html stop with 2.02-beta2. How
translation templates for new releases are managed and appear on this site?

