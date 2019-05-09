Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hOpAs-0004Wv-CA
	for mharc-grub-devel@gnu.org; Thu, 09 May 2019 15:57:50 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34284)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1hOpAn-0004Qb-LR
	for grub-devel@gnu.org; Thu, 09 May 2019 15:57:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1hOp4i-0003QK-Ay
	for grub-devel@gnu.org; Thu, 09 May 2019 15:51:29 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236]:46188)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1hOp4h-0003Ns-Vh
	for grub-devel@gnu.org; Thu, 09 May 2019 15:51:28 -0400
Received: by mail-lj1-x236.google.com with SMTP id h21so1331379ljk.13
	for <grub-devel@gnu.org>; Thu, 09 May 2019 12:51:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=NVZd6LnzdVpSjyJyvUIB5oS7Rf2W4J439UlLMSsHSyk=;
	b=jgQLQkxoo+Pqjz5Ao5ic45FncSyvg/ROwQe8ulA6o8li8Dr/X3UTlvn2wVnvYBPWXN
	Du3LE55qys9eTvoqE3cR8ApvTJXjF5kHqsSzsjeclZiPiDSHRC78mMkpKOiBIovKudor
	JKoYFIFD4sWqDwc65lcmn0uCCjjFk4fN14A6MPvthiv8JxXzM5BxOw92slHgQ5FG9LDd
	Z8EWW5VlYbwM49pFFF5S61IZm5fnh1QHkUAj9bunXERhLZsvGLJHnF9n2WLuZ25sTNSS
	YQViy5A2v7kZCctf7JoIrhXJvaIxQLDe99CgfEdr0IubfdTYkMuhRsSsk6AnSANQPWKB
	2EWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=NVZd6LnzdVpSjyJyvUIB5oS7Rf2W4J439UlLMSsHSyk=;
	b=XSslqquWrQdvX02L1Uhwict39saykFA2hHdJqQGkl6fbU5FbsrE/K7kwb+sub5mrwD
	LAWWAGe+QkZeLeZ0DOHnBwJGw9papTga7ge5Es5loV9MQHrUsMWYpjmrpMbpkFCoFdL4
	keJgjUGpBsJUIJKO9aLRnuBPwZLKAcSjdGWvyWT0kLBN/1uVh8R4ar4Kp7wzD1BlCOCz
	GHor51gHAeopxxs8bcyYmCnbSBb6Aw8AtJQ6G7Jvktx4mppsciRw0lQe7WCQEG0aG1sl
	K3VddmGztCaOjHllmqprF21fTfEuOJHODDtXAAEd2krOQXaZoL9uXNVbFDFwGsMFBu5B
	AEEQ==
X-Gm-Message-State: APjAAAVm+nM2z2fBQrEjKetGF9Fad3FfM2TqLbzMcFQIReEfKZlZtvWS
	SZ+aImCOoSPb6NBa+Wh7H460M/EbWHXjc8OOFdn35oJuzgg=
X-Google-Smtp-Source: APXvYqxCquoV3eQC28xeZbx2Lt58ZvoaYXa2YCeY8Jvg2YLAG9UrBM1xdoKtS+euLu9bvS4AXrthZTDEXKdVHzTpeog=
X-Received: by 2002:a2e:95c1:: with SMTP id y1mr3185982ljh.127.1557431485222; 
	Thu, 09 May 2019 12:51:25 -0700 (PDT)
MIME-Version: 1.0
References: <20190424203208.5kxbktos4daf2v6y@tomti.i.net-space.pl>
	<3163677660284636776@scdbackup.webframe.org>
	<CAEaD8JPTroOFN4utH-Tahfs1N0gsJvqvU8qSjntxNYvEHYh_Tw@mail.gmail.com>
In-Reply-To: <CAEaD8JPTroOFN4utH-Tahfs1N0gsJvqvU8qSjntxNYvEHYh_Tw@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Thu, 9 May 2019 13:51:13 -0600
Message-ID: <CAJCQCtTRGR6ema556gyw6_eDNjhTF6FWLPSRk7rY=GE5yNfwpg@mail.gmail.com>
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::236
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
X-List-Received-Date: Thu, 09 May 2019 19:57:46 -0000

On Tue, Apr 30, 2019 at 5:43 PM Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> There is an easy way to check if -k can be used always: have a look at windows install CD/DVD. If it doesn't have partion table then we can drop it as well.

I think there's no partition whatsoever, plain UDF. I have a Microsoft
produced (not OEM) Windows 10 ISO.

blkid:
/dev/loop0: UUID="5d9a00004d532055" LABEL="CCCOMA_X64FRE_EN-US_DV9" TYPE="udf"

mount
/dev/loop0 on /mnt/iso type udf (ro,relatime,utf8)

dmesg
[1277852.561098] UDF-fs: warning (device loop0): udf_load_vrs: No anchor found
[1277852.566766] UDF-fs: Scanning with blocksize 512 failed
[1277852.573609] UDF-fs: warning (device loop0): udf_load_vrs: No anchor found
[1277852.579255] UDF-fs: Scanning with blocksize 1024 failed
[1277852.585615] UDF-fs: INFO Mounting volume 'UDF Volume', timestamp
2018/04/13 00:00 (1000)

So it's a 2048 byte block size (expected) optical image.

sudo dd if=/dev/loop0 bs=1M count=4 2>/dev/null | hexdump -C >
win10-4M-hexdump.txt

That file as win10-4M-hexdump.txt.tbz can be located here for a little
while; if more than the first 4 MiB are needed, let me know.
https://drive.google.com/open?id=1JgPv8EBHDn5A7hTEwewGK1MuFHvHbJnr



-- 
Chris Murphy

