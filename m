Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Onn9q-0001Hf-Li
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 02:38:54 -0400
Received: from [140.186.70.92] (port=38818 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Onn9n-0001GP-JX
	for grub-devel@gnu.org; Tue, 24 Aug 2010 02:38:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Onn9m-0003Yz-HD
	for grub-devel@gnu.org; Tue, 24 Aug 2010 02:38:51 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:33528)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Onn9m-0003Yl-Bz
	for grub-devel@gnu.org; Tue, 24 Aug 2010 02:38:50 -0400
Received: by wye20 with SMTP id 20so108704wye.0
	for <grub-devel@gnu.org>; Mon, 23 Aug 2010 23:38:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=vMracnV53mSU+PtIwNHS3j9eZn0uXvcxnbIh9jRAPEE=;
	b=k8GLuLyOvQDUK1RkLHdQgk40HWOybsfU3md83gv5DMyyApwLexCLCNZAm2MyUfKVLM
	11Ith3wV68I1gSTdGP4k3W1TgYAzLteNNpWmQHu6Q0ZiWUUvp/oI7h0oaEPgaOvavNEf
	Mo7CFb/ep435D17wg/fxDiNnRSE7nGM74FxLs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=opVhmB4WKxDO5SPapnDvZgHduUW4EycyEdYSHP8t6UX4sBbezmNdM8vy+yDtvGcG5R
	pTg9bMnE6/ml+gXR31/H5Yzu1bCOp0j7+UJq/vi0YkfY5enn4Wfm7R8kLeQgHRLQrv+6
	Rox9I2v7T74zF77X4HA2TBgkBdmABgARltZ14=
Received: by 10.227.130.31 with SMTP id q31mr5306351wbs.179.1282631929227;
	Mon, 23 Aug 2010 23:38:49 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Mon, 23 Aug 2010 23:38:29 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Tue, 24 Aug 2010 12:08:29 +0530
Message-ID: <AANLkTik3JNoyx=PFgJZyJTWzParZOmF7+TDnAWRn1hRd@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Automake build system merge into mainline
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Aug 2010 06:38:52 -0000

What about bzr experimental branch
http://bzr.savannah.gnu.org/r/grub/branches/experimental and
grub-extras http://bzr.savannah.gnu.org/r/grub-extras .  Will
"export GRUB_CONTRIB" still work for grub-extras with the new build
system. I particularly want lua and zfs modules (for packaging grub2
for efi).

Is it possible to include btrfs
http://lists.gnu.org/archive/html/grub-devel/2010-08/msg00020.html in
grub-extras atleast untill the GPL version issues are sorted out.
Please include config support for x86_64-efi also. Thank you.

