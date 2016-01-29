Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aP2Jc-0007Rg-VK
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2016 01:13:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53364)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aP2Ja-0007P5-1q
	for grub-devel@gnu.org; Fri, 29 Jan 2016 01:13:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aP2JY-00010r-Qi
	for grub-devel@gnu.org; Fri, 29 Jan 2016 01:13:49 -0500
Received: from mail-ig0-x234.google.com ([2607:f8b0:4001:c05::234]:37729)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aP2JY-00010m-Kp
	for grub-devel@gnu.org; Fri, 29 Jan 2016 01:13:48 -0500
Received: by mail-ig0-x234.google.com with SMTP id h5so27671541igh.0
	for <grub-devel@gnu.org>; Thu, 28 Jan 2016 22:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=qRzpJ7FJqG1FKApYOXFO52GKXxCnX0QFv3fI9kyF3eI=;
	b=HQI5sfsV0i/MujLsNkaQdPPKcw+bfMNHE8y3V+R0lAV6buBrLnivD2iuq+Qu97rR0c
	Cy1sQbKAdt9F3JkdXr96TeeUcHAJEnQ9hwbJAAEWhNrPz60ocKBkMoyKRuKcr3K3djiX
	+PSptabi8SxanmZmn/TsnJfcoro8qKCbDr8KkzHn6Q6jGCDNX2pzPJNK7iNFG8tQ5xyt
	UO1N9wIe8WcPFEPR259BUoN/7ipR8zw257DlBVtPZEv9Fu4tVFy9TPuMSF6/vxJAXKJy
	LcJmoGmUcijffu7GaHkg19Egqd3i4sGHXqccfHvNDYEiXbGG6CAhbNYZzOcOT/18Uzzb
	FdfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=qRzpJ7FJqG1FKApYOXFO52GKXxCnX0QFv3fI9kyF3eI=;
	b=A6v0TQwSC+m/8wBzchDMN7BdvwmvUf2Gl/WnFwEl9nfcjBZGGrwVVWq3kmvccJvpWx
	fhDpPayINYYAVewfH1wLSZ4b/uusGC9pF5xURUGBDCrWqyyDi87FQTf7BFakBtZ58xdC
	jEdEvXEMvCcXYP1YS+4yqqt5cCHnP7aeWj025FJQuqClq+PztNSeGvvckhlD4173HKYL
	cd4tFTAyq/RQNEz8V0/H2BKtHMK3ngmK6XCSMipf1tgjLWFizFH3jr7xAcNcTGEOW5Sm
	W1gTAiUFw4Hj9SKLnTTodWcUYRF8JovWhVgTjUDEg6ODHBx3PDFuhof//vaSTafXnqCw
	fpKw==
X-Gm-Message-State: AG10YOT8QCoaO1nY0hKskCsGB9CQi6oHEsr9KjfIvhoYX01QbK9EXO9y+bZQvUPl8hNV+zHc5ciT93rBO13y0Q==
MIME-Version: 1.0
X-Received: by 10.50.161.8 with SMTP id xo8mr7482726igb.27.1454048028081; Thu,
	28 Jan 2016 22:13:48 -0800 (PST)
Received: by 10.107.154.73 with HTTP; Thu, 28 Jan 2016 22:13:48 -0800 (PST)
Date: Fri, 29 Jan 2016 09:13:48 +0300
Message-ID: <CAA91j0XasGffa+pMcjzgNTU7hUzxjwr6gGRHSxn6vhu=qG8m1g@mail.gmail.com>
Subject: strip --strip-unneeded adds back section symbols
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: binutils@sourceware.org, The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::234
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
X-List-Received-Date: Fri, 29 Jan 2016 06:13:51 -0000

GRUB builds most of its code as loadable ELF modules. To reduce
run-time size they are passed through "strip --strip-unneeded" (we
also do some more mangling, full code is here [3]). Recently we added
build-time module verifier to catch possible problems in toolchains
output. After that we got bug report from FreeBSD user [1] that GRUB
build started to fail. It was traced to module verifier reporting
error for one specific module. One of checks is for non-empty symbol
table and this module [2] got empty table after strip. According to
user, this happened with both

elftoolchain r3223M
GNU binutils 2.17.50 [FreeBSD] 2007-07-03

This module is actually empty placeholder that does not have any code
and data and exists only for the custom section that lists module
dependencies.

I could verify this behavior after building 2.17 (binutils-2_17 tag) from GIT.

It appears that recent binutils (earliest version I have is 2.24)
unconditionally add back section symbols when copying sections. I
verified that filter_symbols() in strip actually removes everything
from source module, and symbol table reappears deep in call chain
initiated by copy_section(), where STT_SECTION is unconditionally
added for every present section.

Was this change intentional? Is there any standard that requires
presence of these symbols in every ELF object? Note that these symbols
passed filter as unneeded and as GRUB developer I would rather welcome
2.17 behavior that allows us to further reduce run-time image size.

Thank you!


[1] https://savannah.gnu.org/bugs/?46986
[2] https://savannah.gnu.org/bugs/download.php?file_id=36182
[3] http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/genmod.sh.in

