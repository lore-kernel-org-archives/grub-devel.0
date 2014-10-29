Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XjIIr-0006kp-Ga
	for mharc-grub-devel@gnu.org; Tue, 28 Oct 2014 21:44:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38654)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1XjIIk-0006VK-0t
	for grub-devel@gnu.org; Tue, 28 Oct 2014 21:43:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1XjIIj-00018c-7m
	for grub-devel@gnu.org; Tue, 28 Oct 2014 21:43:53 -0400
Received: from mail-ob0-x22b.google.com ([2607:f8b0:4003:c01::22b]:54509)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1XjIIj-00018Q-4B
	for grub-devel@gnu.org; Tue, 28 Oct 2014 21:43:53 -0400
Received: by mail-ob0-f171.google.com with SMTP id wp18so1620235obc.16
	for <grub-devel@gnu.org>; Tue, 28 Oct 2014 18:43:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=cFX9G739vUp6Y8gsPOjUXwPFXqLMKO8n8Ytg/WK7xOs=;
	b=P0lNUoX8ZlTHHAlpt7jAMsIsi/8C029RL7PDeb61UzNeC/xQXC29COiAcBkgXPA/Dj
	8plNL+WOsbO/ehjb63TeKV6BRWEj43avkgdptq+GmG4L61faGn7nol1NcdDlQPIzXfo6
	FnNXyE4L6ubJCZbrhRXvu3dQYRU2DEPgUPTMXwBRFF4QCCMRb+cS3DHqGOz96o7kmgf5
	RbnClwOF+6+45ryeXsigbnx+ORnAGrNxv8WcKssYoAoiBHnl4LkfO7MzmfQfM5Ebd5Yv
	W/4jYVtOzh//KGiQfjNRt2za+/jfrRsztJsS/1ahU5vDiN8wLbJSUQ112J21PqoNasQj
	EQaQ==
MIME-Version: 1.0
X-Received: by 10.60.52.177 with SMTP id u17mr5904078oeo.14.1414547032204;
	Tue, 28 Oct 2014 18:43:52 -0700 (PDT)
Received: by 10.182.171.74 with HTTP; Tue, 28 Oct 2014 18:43:52 -0700 (PDT)
Date: Tue, 28 Oct 2014 18:43:52 -0700
Message-ID: <CAA0a8nUr9fVxDR4jK3o-5H5yrtt1UKCmV39iLnB86SDQQAmfSw@mail.gmail.com>
Subject: Error when building module with efi's "grub_efi_get_variable" function
From: Mat Troi <mattroisang@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22b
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
X-List-Received-Date: Wed, 29 Oct 2014 01:43:59 -0000

Hi,

This is my Makefile.core.def:
...
...
module = {
  name = mymod;
  common = net/mymod.c;
};
...
...

When I tried to build I get:
mv syminfo.lst.new syminfo.lst
cat syminfo.lst | sort | gawk -f
/build/boot_project/src/grub/grub2/grub-core/genmoddep.awk >
moddep.lst || (rm -f moddep.lst; exit 1)
grub_efi_get_variable in mymod is not defined
make[5]: *** [moddep.lst] Error 1

mymod.c has "#include <grub/efi/efi.h>" and tries to use
"grub_efi_get_variable" function.  I see that in syminfo.lst
> more syminfo.lst
...
undefined mymod grub_efi_get_variable
...

Can someone shed a light on the error and how to fix?

Thanks,
Matt

