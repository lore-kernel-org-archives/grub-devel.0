Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YOvkE-0002eg-GN
	for mharc-grub-devel@gnu.org; Fri, 20 Feb 2015 17:08:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33936)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rafael.espindola@gmail.com>) id 1YOsbT-0002lJ-Fg
	for grub-devel@gnu.org; Fri, 20 Feb 2015 13:47:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rafael.espindola@gmail.com>) id 1YOsbS-00038M-H1
	for grub-devel@gnu.org; Fri, 20 Feb 2015 13:47:07 -0500
Received: from mail-ob0-x230.google.com ([2607:f8b0:4003:c01::230]:51118)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rafael.espindola@gmail.com>) id 1YOsbS-000388-DG
	for grub-devel@gnu.org; Fri, 20 Feb 2015 13:47:06 -0500
Received: by mail-ob0-f176.google.com with SMTP id wo20so26023240obc.7
	for <grub-devel@gnu.org>; Fri, 20 Feb 2015 10:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=1PnKmtCtfrXK8HKIoRg9+2MTmv/tp6pHm7yamD/+Cnc=;
	b=jsMYJPoQQAUOdzNpbnoM2AEs630FjRkPi+MIprS0ui//kCU0QXJHF7VgGoJWbHgKEX
	fsl2MSZn2oQi5ylO1pMJ3pNGhjhtZKZzz17YjafRHuilzcOIctEwVjWjGcvzlBxWgaq6
	znhUJMaP4uFBBksopvarY6ekLhUN8qw2hyvwN35p04x5qDJ5jK2WT0zIqDKVDD3KMyY3
	dTHogfoP5QD+ZhyLUxU33OyLvIqQAH16y8QGw5XaJGseTGyV9ZFtcbRpYbOrpTlkoD0k
	0dYtxj8X2ajdgMwz0bp7kQid0jrcig0SnZnYUunoWGkH3ZS7OfWkKivtpD3BKZwGUanm
	emDQ==
MIME-Version: 1.0
X-Received: by 10.182.247.99 with SMTP id yd3mr7721774obc.24.1424458025480;
	Fri, 20 Feb 2015 10:47:05 -0800 (PST)
Received: by 10.202.67.130 with HTTP; Fri, 20 Feb 2015 10:47:05 -0800 (PST)
In-Reply-To: <1424449104.5437.64.camel@infradead.org>
References: <54E74B9D.8090605@gmail.com>
	<1424446685.5437.52.camel@infradead.org>
	<54E756EE.1030401@gmail.com>
	<1424448308.5437.57.camel@infradead.org>
	<1424449104.5437.64.camel@infradead.org>
Date: Fri, 20 Feb 2015 13:47:05 -0500
Message-ID: <CAG3jRe+oOLfww-2nvXwZqhC7ykc0i1AuHCrVfp2k0Ax3cKw0=A@mail.gmail.com>
Subject: Re: [LLVMdev] clang .code16 with -Os producing larger code that it
	needs to
From: =?UTF-8?Q?Rafael_Esp=C3=ADndola?= <rafael.espindola@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::230
X-Mailman-Approved-At: Fri, 20 Feb 2015 17:08:21 -0500
Cc: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>, LLVM Developers Mailing List <llvmdev@cs.uiuc.edu>,
	The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 20 Feb 2015 18:47:08 -0000

> Your task, should you choose to accept it, is to make it cope with other
> forms of relaxation where necessary.

And if not, please open a bug :-)

There are a few other missing cases that cause MC to produce code that
is more "relaxed" than it needs to be.

Cheers,
Rafael

