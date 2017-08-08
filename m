Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dewFU-0007US-IB
	for mharc-grub-devel@gnu.org; Tue, 08 Aug 2017 00:36:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47910)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1dewFN-0007Tj-Fe
	for grub-devel@gnu.org; Tue, 08 Aug 2017 00:36:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1dewFI-0001yD-Bj
	for grub-devel@gnu.org; Tue, 08 Aug 2017 00:36:01 -0400
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:37142)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1dewFI-0001xY-4p
	for grub-devel@gnu.org; Tue, 08 Aug 2017 00:35:56 -0400
Received: by mail-wm0-x233.google.com with SMTP id t201so21034126wmt.0
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 21:35:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=4IG1fyaIijU0H0EoOmi1iRgG8+pG4F7gUYc+OqcZgR8=;
	b=usbM8HVhlNkg7fn6OBbBHSRFx/wQqLwAMxgmlNy7xCnkg5sKOrhCK+45j7xxtv+QzT
	/d1vz3KqgIuuQQ2Ge4jVb4fxMQBwY4tIS3aSBhOnPArtd8KXPECYnmt5vGQDI1ELMCOb
	QH8MEQrIQQu9PNDpBXg1TaajnWI0IiW3fka02W/PTkt0l1UlfQuEZq+PWE7o04jXDutZ
	s6RC/ud+bH3jmKw+3DTgyxn6woODz/bA/nqOnJnGiS2+x6xd+Ar4DZLHZWrTpNjTdh5/
	Bg/aH8h4J8XIqxPMO024TBr3fwVpfEb+YXguCieEkTOW/QRHWdU6kwzvU0rXswTT+Gsz
	SJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=4IG1fyaIijU0H0EoOmi1iRgG8+pG4F7gUYc+OqcZgR8=;
	b=WVwhSNB9zFH1fSbQTMbznDnw7VZPtTLblRWAmjxizMfS+BIMVrXOEFR4NMMPfVRDRZ
	aMgyfuOctcaG0HnwUEFNXKl34UVCC0PIIQfmzKcG4IywLs2A34FiCXLOI0T+/u3H3y0d
	lamgYXnjH27qWOQpyoV3ymV7h3q3m8toI2jZv7Tued1xreaFSt3WiU+esPXPFosKtDlY
	oEVQERkvB7NG1GZ0eIhVrWWa0aWH9bjUXqsmSUNJa02Xe0LvrmO3tEywIXg+jodO1GFJ
	ieo/oWprFPnfY4VM84mugg6+idILiEChOM9vZhHSLR3HtqK+I5DoL5pF2BaDqHEGg7ti
	p2pw==
X-Gm-Message-State: AHYfb5ie/dnW1yEBVmA9bjyqeUgBttovhggjb+cqFntgt3sZ+kvmhefg
	/4rS0fRG0zBByCkIj37iorTut4ueMy7i
X-Received: by 10.80.180.196 with SMTP id x4mr2965280edd.117.1502166954903;
	Mon, 07 Aug 2017 21:35:54 -0700 (PDT)
MIME-Version: 1.0
Sender: chris@colorremedies.com
Received: by 10.80.168.196 with HTTP; Mon, 7 Aug 2017 21:35:54 -0700 (PDT)
X-Originating-IP: [69.7.113.30]
In-Reply-To: <CAEaD8JPebA6dVe1AbRmzc=3ciPoZN+TGxf=H56M-nnLqx4NH8w@mail.gmail.com>
References: <CAJCQCtS7rY0FKvKFh-R6=s88O7G-TVTe8Bda6OW8fWJ+ghP-Wg@mail.gmail.com>
	<CAJCQCtRKEZUwyHZ2CwvMz7bEfPdzry=UT1v2gNBm9_AU5PymmA@mail.gmail.com>
	<CAEaD8JPebA6dVe1AbRmzc=3ciPoZN+TGxf=H56M-nnLqx4NH8w@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Mon, 7 Aug 2017 22:35:54 -0600
X-Google-Sender-Auth: HEVLD5HaXi1hDtpZExYS36nsYP8
Message-ID: <CAJCQCtTP-4=Qy1QSjW7Fo9pEEaLi5004HUShM8LExh9bHJVVYg@mail.gmail.com>
Subject: Re: grub2-probe confused by double bind mount?
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Chris Murphy <lists@colorremedies.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Tue, 08 Aug 2017 04:36:06 -0000

On Mon, Aug 7, 2017 at 9:09 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Upstream doesn't use grub2 prefix. Please try with latest upstream and make
> sure it's compiled with libdevmapper


Same result with current git as of today.

[chris@f26wnuc grub]$ ./configure --build=x86_64 --host=x86_64
--with-platform=efi


GRUB2 will be compiled with following components:
Platform: x86_64-efi
With devmapper support: Yes

And in the chroot:

[root@localhost /]# /usr/local/sbin/grub-probe -V
/usr/local/sbin/grub-probe (GRUB) 2.03
[root@localhost /]# /usr/local/sbin/grub-probe -v /
/usr/local/sbin/grub-probe: info: cannot open `/boot/grub/device.map':
No such file or directory.
/usr/local/sbin/grub-probe: info: changing current directory to /dev.
/usr/local/sbin/grub-probe: info: changing current directory to v4l.
/usr/local/sbin/grub-probe: info: changing current directory to by-path.
/usr/local/sbin/grub-probe: info: changing current directory to by-id.
/usr/local/sbin/grub-probe: info: changing current directory to dri.
/usr/local/sbin/grub-probe: info: changing current directory to by-path.
/usr/local/sbin/grub-probe: info: changing current directory to snd.
/usr/local/sbin/grub-probe: info: changing current directory to by-path.
/usr/local/sbin/grub-probe: info: changing current directory to vfio.
/usr/local/sbin/grub-probe: info: changing current directory to mqueue.
/usr/local/sbin/grub-probe: info: changing current directory to hugepages.
/usr/local/sbin/grub-probe: info: changing current directory to disk.
/usr/local/sbin/grub-probe: info: changing current directory to by-uuid.
/usr/local/sbin/grub-probe: info: changing current directory to by-partuuid.
/usr/local/sbin/grub-probe: info: changing current directory to by-partlabel.
/usr/local/sbin/grub-probe: info: changing current directory to by-label.
/usr/local/sbin/grub-probe: info: changing current directory to by-path.
/usr/local/sbin/grub-probe: info: changing current directory to by-id.
/usr/local/sbin/grub-probe: info: changing current directory to block.
/usr/local/sbin/grub-probe: info: changing current directory to usb.
/usr/local/sbin/grub-probe: info: changing current directory to char.
/usr/local/sbin/grub-probe: info: changing current directory to net.
/usr/local/sbin/grub-probe: info: changing current directory to pts.
/usr/local/sbin/grub-probe: info: changing current directory to shm.
/usr/local/sbin/grub-probe: info: changing current directory to bsg.
/usr/local/sbin/grub-probe: info: changing current directory to mapper.
/usr/local/sbin/grub-probe: info: changing current directory to input.
/usr/local/sbin/grub-probe: info: changing current directory to by-path.
/usr/local/sbin/grub-probe: info: changing current directory to by-id.
/usr/local/sbin/grub-probe: info: changing current directory to bus.
/usr/local/sbin/grub-probe: info: changing current directory to usb.
/usr/local/sbin/grub-probe: info: changing current directory to 004.
/usr/local/sbin/grub-probe: info: changing current directory to 003.
/usr/local/sbin/grub-probe: info: changing current directory to 002.
/usr/local/sbin/grub-probe: info: changing current directory to 001.
/usr/local/sbin/grub-probe: info: changing current directory to raw.
/usr/local/sbin/grub-probe: info: changing current directory to cpu.
/usr/local/sbin/grub-probe: info: changing current directory to 7.
/usr/local/sbin/grub-probe: info: changing current directory to 6.
/usr/local/sbin/grub-probe: info: changing current directory to 5.
/usr/local/sbin/grub-probe: info: changing current directory to 4.
/usr/local/sbin/grub-probe: info: changing current directory to 3.
/usr/local/sbin/grub-probe: info: changing current directory to 2.
/usr/local/sbin/grub-probe: info: changing current directory to 1.
/usr/local/sbin/grub-probe: info: changing current directory to 0.
/usr/local/sbin/grub-probe: error: cannot find a device for / (is /dev
mounted?).
[root@localhost /]#






-- 
Chris Murphy

