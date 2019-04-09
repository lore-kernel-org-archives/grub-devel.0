Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDoOK-0002VI-2D
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2019 06:54:12 -0400
Received: from eggs.gnu.org ([209.51.188.92]:52962)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hDoOH-0002Up-CD
	for grub-devel@gnu.org; Tue, 09 Apr 2019 06:54:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hDoOG-0003FL-8J
	for grub-devel@gnu.org; Tue, 09 Apr 2019 06:54:09 -0400
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535]:39391)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hDoOF-0003E4-S5
	for grub-devel@gnu.org; Tue, 09 Apr 2019 06:54:08 -0400
Received: by mail-ed1-x535.google.com with SMTP id k45so441421edb.6
	for <grub-devel@gnu.org>; Tue, 09 Apr 2019 03:54:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=gzm8mX+1xGl+5YVnfjLBCqK9KSoO355yLXvAotr3is4=;
	b=WUdUOeOzEGhkrBLJIqfRjL9dpeUcBWzi3rR81S2vaqeJyFnpT95nUiMymdSFP2CIs3
	5776l6/YVn3bcpjOnQhocyAELMWl4mHlezP0SsgCUwIjTylpwiOMfepH+RDoXyils6/H
	bIjUCdBo8ed5ZRzv++PtBlL/uQBK2GwlIA7uPiBlstBwcsJL6+iODUgQhXLhUxMMicKJ
	mkIEh0owGcYig4H/9FHxFMR3BUhAzeCRQj2HBowIBte+JNz4eOwceihnqpzRsNQHd2t8
	nhRLPEuP1We4q0vSW7m7wDbI9aJkUCuQWnX0tCdh0lZnkBwUXbaDQ1I8p0k8IIAiHWa7
	MQGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=gzm8mX+1xGl+5YVnfjLBCqK9KSoO355yLXvAotr3is4=;
	b=fHUaV+KS71d8xxLeGGn1AbaWjFvED2gCfcU2oaUPNJmhgHM7uApgGmaETAWG58guWk
	e/qW4Uk+PovmIwDqU7dOlO4rSF7WjlTPa78GZVd1w4L+JslSWkI8p8FqKk8FknVCppcy
	/LcJdOyObV7pOVKAgpqgwoDCn2xDgujyNGqwhXlniv9baXN0WO5YceEME2xMtQxwNHhK
	n/5BkiV8PkZqUTzoWCUkAEP4X7P3c06VDzMxCc7j2v+X+XKC0nz9iDy5cwRMAvet9slA
	YUetl0Q9ye+K3/6N7gcvR0cQhYxyls4AZZOaQC710omhOiWJjpwAwX6pvLl0QHRNQaPP
	Qw8w==
X-Gm-Message-State: APjAAAVwWO5ygm+81m7SGFekJTbDjiT9YQZiGLwP3mws9ZDyJpjACTE5
	Int5Ls9R6vcEo7zxdnNSSertjnMxXf38tXmmcmutvn58sn0RMw==
X-Google-Smtp-Source: APXvYqz0nSvr8SPUDmcwlHfsTZaFsWa5I8xznNdyFT9UqIvuaXpQoaWbNJgvKkCb8UdyjqPaQrZMXDKw94ir8rF24ek=
X-Received: by 2002:a17:906:c301:: with SMTP id
	s1mr20249407ejz.48.1554807244184; 
	Tue, 09 Apr 2019 03:54:04 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 9 Apr 2019 20:53:49 +1000
Message-ID: <CAEaD8JOgaGCKDe3aO78G=ENCGMXX6X6q6WMpjzY55CPrX1vqTA@mail.gmail.com>
Subject: GRUB 2.04 RC01 released
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::535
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
X-List-Received-Date: Tue, 09 Apr 2019 10:54:10 -0000

Hello all. GRUB maintainers team is proud to announce 2.04~rc1 that we
have just released.

We=E2=80=99re not aware of any of the release-critical bugs but we=E2=80=99=
re sure
that there are some so we need your help finding them.


We would like to thank to all the people who have contributed to the projec=
t.


The tarball is available at

http://alpha.gnu.org/gnu/grub/grub-2.04~rc1.tar.xz

and signature at

http://alpha.gnu.org/gnu/grub/grub-2.04~rc1.tar.xz.sig


Signed with following fingerprint:

E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209


It's also available as a signed tag grub-2.04-rc1 in official git

repository.


If you don't have xz support alternatively you may consider files

http://alpha.gnu.org/gnu/grub/grub-2.04~rc1.tar.gz

and signature at

http://alpha.gnu.org/gnu/grub/grub-2.04~rc1.tar.gz.sig


If you want a binary version for windows (i386-pc, i386-efi and
x86_64-efi flavours) it=E2=80=99s available under
http://alpha.gnu.org/gnu/grub/grub-2.04~rc1-for-windows.zip

and signature at

http://alpha.gnu.org/gnu/grub/grub-2.04~rc1-for-windows.zip.sig


Thank you again to all the contributors

GRUB maintenance team



--=20
Regards
Vladimir 'phcoder' Serbinenko

