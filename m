Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Y5DjN-0000aj-KT
	for mharc-grub-devel@gnu.org; Sun, 28 Dec 2014 08:18:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32788)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1Y5DjL-0000ad-FF
	for grub-devel@gnu.org; Sun, 28 Dec 2014 08:18:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1Y5DjK-0007HM-Kc
	for grub-devel@gnu.org; Sun, 28 Dec 2014 08:17:59 -0500
Received: from mail-wg0-x235.google.com ([2a00:1450:400c:c00::235]:46032)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1Y5DjK-0007Gm-Dq
	for grub-devel@gnu.org; Sun, 28 Dec 2014 08:17:58 -0500
Received: by mail-wg0-f53.google.com with SMTP id l18so17260109wgh.12
	for <grub-devel@gnu.org>; Sun, 28 Dec 2014 05:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=risEp8IGxmEfqvXqCVOK99810SdFJDSjiSVsN+XcAGc=;
	b=ppFStoeBFvSpU3PzF4Qds8tb6AcuTVo4z7wetWFrCDsGGlFHuxhBTGvjEOv5PB3LTZ
	J5NQx+U8DB9ciYsUYBYaLWjjN5mj8CTJCquC9gnYGyS2PPGWnifigzGc8n6Xv5NHfcNm
	BRMRifiBlfPcLp3u5vGzOwE+Yp48BVxp2Lr0jyvJHDrm+Sc+QsHIsJjHeIztStthufdP
	tU6MPeykxoxdUFPcB8uRl3JFyDbsRwOxdjAQyXG4H7om/9yfu2yC2Tnu64vgSsRiv6b3
	Fa5fvMbQAvd5vlCd5lemif+Ga7J05MTdK3vgRp9MieqFlbGKV4rH+ss3zzePjeKOx56+
	/CcA==
MIME-Version: 1.0
X-Received: by 10.180.8.202 with SMTP id t10mr87871171wia.15.1419772677065;
	Sun, 28 Dec 2014 05:17:57 -0800 (PST)
Received: by 10.194.205.193 with HTTP; Sun, 28 Dec 2014 05:17:57 -0800 (PST)
Date: Sun, 28 Dec 2014 14:17:57 +0100
Message-ID: <CAN9vWDJbqphshwt88tigOiSwM_crVbC7PawicE1KoXiWRK7fGg@mail.gmail.com>
Subject: GRUB test environment
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec550ac88141347050b469631
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::235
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
X-List-Received-Date: Sun, 28 Dec 2014 13:18:00 -0000

--bcaec550ac88141347050b469631
Content-Type: text/plain; charset=UTF-8

What's the best way to easily test non arch specific changes to GRUB?
The qemu tutorial usually are about booting linux and executing the grub
installer which is not what u want when u need to test changes very often.

--bcaec550ac88141347050b469631
Content-Type: text/html; charset=UTF-8

<div dir="ltr">What&#39;s the best way to easily test non arch specific changes to GRUB?<div>The qemu tutorial usually are about booting linux and executing the grub installer which is not what u want when u need to test changes very often.</div></div>

--bcaec550ac88141347050b469631--

