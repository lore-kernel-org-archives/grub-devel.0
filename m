Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1iCm-00049U-90
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2010 12:11:28 -0400
Received: from [140.186.70.92] (port=58938 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1iCj-00048b-1R
	for grub-devel@gnu.org; Fri, 01 Oct 2010 12:11:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1iCi-0006AA-1H
	for grub-devel@gnu.org; Fri, 01 Oct 2010 12:11:24 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:58655)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1iCh-00069x-U8
	for grub-devel@gnu.org; Fri, 01 Oct 2010 12:11:23 -0400
Received: by iwn33 with SMTP id 33so6219365iwn.0
	for <grub-devel@gnu.org>; Fri, 01 Oct 2010 09:11:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=N7sFdQWOkJSHdIs03AkYxuxvC/fAw7a4Rzs2RijAq/A=;
	b=YjsZ2e4oJuZ680zE9gg0FPdN+L0ssTc7PoBU7jkCwTUjI73y+U7zHBA42X3ImAbju5
	5kMNSeLGiWghXzuX/tFSBJ/P0GCHbyMn/pBiB3+RbnaJRtEAzLBcGifUN7y4TIzkdjyx
	KVl9L3UAKAuJG6qW4LgCGx+sYz1sj12u1hAwI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=vLbZ9DhCCskY7ZeDen87fUUuojbEwXtE+k1eOpdODS8pkC/PvKTya/DjiQT/CTUZXU
	/Pguz7qKhb2BWuy7fwKc0lvW/7Xz3tC1CXxQIBSDy59RdwNhnOuU0x0F9jqDucIZ6/xh
	2+gSF/f2vv+t+eGewCvfvWveWrRiHecOt4qgA=
MIME-Version: 1.0
Received: by 10.231.171.3 with SMTP id f3mr5737359ibz.145.1285949483120; Fri,
	01 Oct 2010 09:11:23 -0700 (PDT)
Received: by 10.231.183.75 with HTTP; Fri, 1 Oct 2010 09:11:22 -0700 (PDT)
In-Reply-To: <4CA5D0A0.70107@gmail.com>
References: <AANLkTinujimneCJbqm_zC_hY0wctJQZzF9BNigPybNfR@mail.gmail.com>
	<4CA5D0A0.70107@gmail.com>
Date: Fri, 1 Oct 2010 17:11:22 +0100
Message-ID: <AANLkTimhKexVM3fMoOOgPEXz1ZZsxJFhG_BE5svUEiJ5@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: jpeg image does not show in background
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
X-List-Received-Date: Fri, 01 Oct 2010 16:11:26 -0000

2010/10/1 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:

> Upgrade

OK, I built and installed the trunk version, and still the jpeg is not show=
n.

If jpeg works for some people, this could be hardware related. My
monitor is 1920X1080. The jpeg file is big, but smaller than the png:
-rw-r--r--. 1 root root 2182354 Oct  1 10:48
/boot/grub/extra/green_mountains.jpg
-rw-r--r--. 1 root root 3402218 Oct  1 12:07
/boot/grub/extra/green_mountains.png

This is a low priority issue (and png works), so I will stop here
unless somewhat has some idea.

