Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hMRYL-0003qI-Lj
	for mharc-grub-devel@gnu.org; Fri, 03 May 2019 02:20:13 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59961)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mathieu.malaterre@gmail.com>) id 1hMRYJ-0003nD-9z
	for grub-devel@gnu.org; Fri, 03 May 2019 02:20:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mathieu.malaterre@gmail.com>) id 1hMRYI-0001lC-Af
	for grub-devel@gnu.org; Fri, 03 May 2019 02:20:11 -0400
Received: from mail-ot1-f43.google.com ([209.85.210.43]:37018)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <mathieu.malaterre@gmail.com>)
	id 1hMRYI-0001j4-6F
	for grub-devel@gnu.org; Fri, 03 May 2019 02:20:10 -0400
Received: by mail-ot1-f43.google.com with SMTP id r20so4363754otg.4
	for <grub-devel@gnu.org>; Thu, 02 May 2019 23:20:09 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to:cc;
	bh=b9bxAhfdeOf2wpqFWq2LM5iZoN7zT4KrHZ4lYX2zCsM=;
	b=ViULfNsC4FyWvAoKUc18TQSPxNj7ovSJMp84bNSyegrb+7vgxUOHRTfqfQvJmFL1pi
	Aj8xjpcUv8mhcjna/LD67carninGgMAJtldXuSs06OqM2Hb6HAChAIrjO67pjV597KyV
	3SXM+vTLAd+SrTJ4mtFcJJbX5HeMt2cP5iF1HDQYNFeCjMeSsN3YFqR1aMYLCtcD6z9c
	irXoJNYtADvxaYpiP66xwEp70JUTMGSpVrMqtHUVJ3u8DS7f9EuW/VNpQnZ0x2Lvubnu
	LOKulybM3fmF8WJsfhYdp0UGTbAHYX38v4YJ8S2mKJ10jkovLYMhdczT6CqkolU+Jxar
	bPbw==
X-Gm-Message-State: APjAAAW8jojfmh1lw3jV3gL3U5hQFc6kD+3jAIuugU3GaKaw/aGSIijl
	ITwnj5bv/h3Zclh7Rs2UaNCz6BWoo+kFcC9isAtGymRy
X-Google-Smtp-Source: APXvYqwOIEeHzwBQhHA6GBxe1YtMq4UX6eY9YeWOmDjSrgUTI+WLO1c5rVO07fqvQlpz5XIa7xSYURa312SmBNXUX5g=
X-Received: by 2002:a05:6830:b:: with SMTP id
	c11mr5033599otp.281.1556864408328; 
	Thu, 02 May 2019 23:20:08 -0700 (PDT)
MIME-Version: 1.0
From: Mathieu Malaterre <malat@debian.org>
Date: Fri, 3 May 2019 08:19:57 +0200
Message-ID: <CA+7wUszRX-vYrTyxSYSPfyaE=+s8GX8wi=TbE5uewq45xSVZCw@mail.gmail.com>
Subject: Extend grub-ofpathname to behaves like yaboot/ofpath on PowerPC system
To: grub-devel@gnu.org
Cc: Frank Scheiner <frank.scheiner@web.de>, 
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.210.43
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
X-List-Received-Date: Fri, 03 May 2019 06:20:12 -0000

Dear grub developers,

We are looking to extend grub-ofpathname so that it also handles
PowerPC system such as PowerMac with a limited OpenFirmware
implementation[1]. In particular the following patch has been found to
produce an output compatible with such system [2].

While we understand that components of a path are in this general form:

<name>@<address>:<arguments>

We also do understand that name can be safely omitted as the device is
actually getting located by
its address. Therefore, these two paths refer to the same device:

/pci@f4000000/ata-6@d/disk@0:b

/@f4000000/@d/@0:b

However for the PowerMac we tested it on, only the second form has
been found to be accepted.

How best should we provide you with a patch (the current one is kind
of a hack)? Should we extend grub-ofpathname to take a new parameter
(eg. `--omit-names`) and decide to print or not the name, would that
be acceptable ?

Comments very welcome,

[1] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=916864
[2] https://bugs.debian.org/cgi-bin/bugreport.cgi?att=1;bug=916864;filename=powerpc.patch;msg=5

