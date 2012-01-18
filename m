Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RnLfV-00026H-Dl
	for mharc-grub-devel@gnu.org; Tue, 17 Jan 2012 21:54:33 -0500
Received: from eggs.gnu.org ([140.186.70.92]:55842)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RnLfS-00023h-6r
	for grub-devel@gnu.org; Tue, 17 Jan 2012 21:54:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RnLfR-0000pk-CA
	for grub-devel@gnu.org; Tue, 17 Jan 2012 21:54:30 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:50584)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RnLfR-0000pU-97
	for grub-devel@gnu.org; Tue, 17 Jan 2012 21:54:29 -0500
Received: by obbta7 with SMTP id ta7so4281964obb.0
	for <grub-devel@gnu.org>; Tue, 17 Jan 2012 18:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=95eJLcG2xox7B86JxLBTrHxQrpgPfeZLLe5tyfxAR10=;
	b=xK6tFtEgXYXlGeCfGh59b/VdXOMOiDQSspy4JvaUwugs+mKmVBxvjXa+rcHU4skgIR
	PxfSe+A3LrfkO2H6oMqCG2OMxhJZwq5dccwgT1PwNgWLxZASSpo/0pQ207WZfpGigklv
	Rzgn7+sqou/N9a587d3caL+n3zeZ/elJ/pwJU=
Received: by 10.182.74.66 with SMTP id r2mr17456980obv.67.1326855268173; Tue,
	17 Jan 2012 18:54:28 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.47.167 with HTTP; Tue, 17 Jan 2012 18:54:07 -0800 (PST)
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Wed, 18 Jan 2012 08:24:07 +0530
Message-ID: <CAMPnHXy+PatnWdi9SnQX6D_dtMML3Rorx_WJ3y04XPvtywDnCQ@mail.gmail.com>
Subject: "not a valid root device" error in UEFI chainloader command
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Wed, 18 Jan 2012 02:54:31 -0000

Hi,
     I tried to manually chainload UEFI shell from grub2 terminal in
x86_64 firmware. I get

> insmod part_gpt
> insmod fat
> chainloader (hd0,gpt1)/shellx64.efi
error: not a valid root device

If I use

> set pager=1
> set debug=all
> chainloader (hd0,gpt1)/shellx64.efi
[long rows of text - but no visible error]
> boot
[shell launched]

However a menuentry like

menuentry "UEFI Shell" {
	search --fs-uuid --no-floppy --set=root ${_uefi_sys_fs_uuid}
	chainloader (${root})/shellx64.efi
}

works. I can reproduce this error everytime I try to manually
chainload from grub2 terminal, but does not occur even once when
loaded via menuentry. Thanks in advance.

Regards.

Keshav

