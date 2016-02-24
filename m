Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYe7Y-0003Ti-Gm
	for mharc-grub-devel@gnu.org; Wed, 24 Feb 2016 13:25:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54140)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYe7W-0003Pq-5u
	for grub-devel@gnu.org; Wed, 24 Feb 2016 13:25:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYe7S-000183-Uu
	for grub-devel@gnu.org; Wed, 24 Feb 2016 13:25:06 -0500
Received: from mail-lf0-x22f.google.com ([2a00:1450:4010:c07::22f]:35380)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYe7S-00017r-MT
	for grub-devel@gnu.org; Wed, 24 Feb 2016 13:25:02 -0500
Received: by mail-lf0-x22f.google.com with SMTP id l143so17678054lfe.2
	for <grub-devel@gnu.org>; Wed, 24 Feb 2016 10:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:from:subject:cc:message-id:date:user-agent:mime-version
	:content-type:content-transfer-encoding;
	bh=5hxwEosrQSsI5UELbwPHjPkZUAxQV4rOUadp0McpSh8=;
	b=bv6yMUGVGXCEsgVCQH60juH2qxknDn3r7999dgf7Fon/dsa4ve/VKRYyJalLGEJ/H+
	gF3qW/M62wPh+KsVTmaitZaGgYWGUGxyLJ+Z0ATSXqmNMC8eGBpE4Q5qBEpLS6uHDwTA
	NP8pGVhZzXlrcEq1pwq4ELCXI55P5BVs+JBj7G+xBLB26LUy5NAn88wuFac0QV5dWJ4O
	rDegUyjc/CHrhINhR00EvX6TA9nCQCl2HFp/ijC8rdR5w6a0WFnx3WeqIzJNkAJsc28H
	L5OT3Yt67azWq7n/DGQ/vJtVwU+tGIZYKR6J3hAU5H/Sr9WTANa0952Rr2o5Wzcjvuhw
	Tzqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:to:from:subject:cc:message-id:date:user-agent
	:mime-version:content-type:content-transfer-encoding;
	bh=5hxwEosrQSsI5UELbwPHjPkZUAxQV4rOUadp0McpSh8=;
	b=Go73Qn+lGntE3w4rH2OWxOFkYMzBiET9Jyv43S5Kbdto9phRq3bMeBgo3NMS5bPr6V
	4Ku8+FXZlKLFK00lJBQ9PGgt3l+Cy4fU1zcHWRJ3Ry6xmyPtHNyBEiYBlvab/5nQ/nI6
	+U18dWj3Qz6XC/X7OcGCwg6wfMYdXYzpXxjUIMDgqsUFuqtKdeQ96cJTcuD0X+jMyyyu
	YBjVA8CKTQnVNudV7cTMkZl/uDgQTP1gVO1uR831jay2Ii7QNykUGOij2wV5qrZa8i8k
	MHS0z902oSqhEX4mcck1Bsp9fqRnKrVW6k6GpmmmRek/XbIHkMimW0gs2XEAwqvkmJ+R
	lfkg==
X-Gm-Message-State: AG10YOQFEQOhAgvaggTWGDI21PBvH4u34M7B/zy1LtqqcUzxKvQlR2PpttTmNOeEgbfDpw==
X-Received: by 10.25.157.213 with SMTP id g204mr16120458lfe.112.1456338301925; 
	Wed, 24 Feb 2016 10:25:01 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id rk1sm556787lbb.0.2016.02.24.10.25.00
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 24 Feb 2016 10:25:01 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: aarch64 clang build failure
X-Enigmail-Draft-Status: N1110
Message-ID: <56CDF57C.3080803@gmail.com>
Date: Wed, 24 Feb 2016 21:25:00 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22f
Cc: Leif Lindholm <leif.lindholm@linaro.org>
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
X-List-Received-Date: Wed, 24 Feb 2016 18:25:07 -0000

TARGET_OBJ2ELF= sh genmod.sh moddep.lst disk.module
build-grub-module-verifier disk.mod
build-grub-module-verifier: error: unsupported relocation 0x10d.

bor@bor-Latitude-E5450:~/build/grub$ PATH=/home/bor/build/llvm/bin:$PATH
clang --version
clang version 3.8.0 (git://github.com/llvm-mirror/clang.git
f77109904f6724f87916d0882afc87e4bfd52d6d)
(git://github.com/llvm-mirror/llvm.git
d6de44078ba8eb484271e3ab6dd2fd9f59c93920)

bor@bor-Latitude-E5450:~/build/grub$ aarch64-linux-gnu-ld -V
GNU ld (GNU Binutils for Ubuntu) 2.24

bor@bor-Latitude-E5450:~/build/grub$ cat /etc/os-release
NAME="Ubuntu"
VERSION="14.04.4 LTS, Trusty Tahr"
ID=ubuntu
ID_LIKE=debian
PRETTY_NAME="Ubuntu 14.04.4 LTS"
VERSION_ID="14.04"
HOME_URL="http://www.ubuntu.com/"
SUPPORT_URL="http://help.ubuntu.com/"
BUG_REPORT_URL="http://bugs.launchpad.net/ubuntu/"

