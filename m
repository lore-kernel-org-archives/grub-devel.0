Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3k3k-0006cf-OX
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2009 01:30:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3k3h-0006a3-LT
	for grub-devel@gnu.org; Fri, 30 Oct 2009 01:29:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3k3c-0006Ub-Mc
	for grub-devel@gnu.org; Fri, 30 Oct 2009 01:29:57 -0400
Received: from [199.232.76.173] (port=52020 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3k3c-0006UQ-Fs
	for grub-devel@gnu.org; Fri, 30 Oct 2009 01:29:52 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:40564)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N3k3c-0001VK-3j
	for grub-devel@gnu.org; Fri, 30 Oct 2009 01:29:52 -0400
Received: by pwj10 with SMTP id 10so498196pwj.26
	for <grub-devel@gnu.org>; Thu, 29 Oct 2009 22:29:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=nWn1iuthl+66ovZ6DnoNgqyCWs/Pwp9tVZg2aWF3AI4=;
	b=aJR9lcY75fNHlM3/QOG9NAqUQcUAuMYCrt1bW01Ol7AAU7iYZFg/r0RSra19AE7Gph
	CSfrdVU0yYT5Z24PJ3gUY8FQo2/swANYol+NW/Njwc+OTPwV/aG1Yl8oalse/KN4IvjN
	XcE1667WlnXU1q0VqlTEsgL+be7MVMB3gdsDI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=xJvwMseZl0l0gG8sFWXpJaHE+soo55QrXcjK39fIgyg/Wh9WG9ytf2zjVyNGRsQN5L
	Py6p0YRmDbzSveit2EyiMScYCIwye2Y97q/OKj4W5gTW+oWwPOE7NuVDZ5J9P8Q9uKBR
	Yn5NnOOphGk0eUzvvRpozmy6dpi+Ek24n02iY=
MIME-Version: 1.0
Received: by 10.141.29.1 with SMTP id g1mr34868rvj.206.1256880590604; Thu, 29 
	Oct 2009 22:29:50 -0700 (PDT)
In-Reply-To: <ca5a3f590910291546s5dc79eeei3ae18f95693823d5@mail.gmail.com>
References: <ca5a3f590910281511l73d46fc2q458ecd67893199b2@mail.gmail.com>
	<4AE8C29C.1070409@gmail.com>
	<ca5a3f590910281535t58837dc8j69cb9af18ced0e31@mail.gmail.com>
	<20091028225610.GA16736@thorin>
	<ca5a3f590910291519x48d7f165o3b954fcb8daa1cea@mail.gmail.com>
	<1256855103.3365.7.camel@fz.local>
	<ca5a3f590910291546s5dc79eeei3ae18f95693823d5@mail.gmail.com>
Date: Fri, 30 Oct 2009 13:29:50 +0800
Message-ID: <ca0f59980910292229p4f07da88l8100a3e2614946d9@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Problem building Grub2 on OSX
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 30 Oct 2009 05:29:58 -0000

2009/10/30 Andr=E9 Lopes <afsalopes@gmail.com>:
> In r2670 i still have problems with the stdarg.h. In r2669 the make was
> executed without any problem, but the problem with grub-mkimage remains:
>
> grub-mkimage: error: undefined symbol memcmp

Hi,

You can try my branch at https://launchpad.net/burg, I have built in
without problem in OSX 10.4-10.6, with Xcode 2.5-3.2, on both ppc and
intel machine.

--=20
Bean

My repository: https://launchpad.net/burg


