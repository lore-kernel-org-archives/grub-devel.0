Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OFTvw-0001rC-Bn
	for mharc-grub-devel@gnu.org; Fri, 21 May 2010 11:14:44 -0400
Received: from [140.186.70.92] (port=44864 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OFTvo-0001mc-QD
	for grub-devel@gnu.org; Fri, 21 May 2010 11:14:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1OFTvi-0000XK-VM
	for grub-devel@gnu.org; Fri, 21 May 2010 11:14:36 -0400
Received: from mail-pw0-f41.google.com ([209.85.160.41]:35848)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1OFTvi-0000XA-Pb
	for grub-devel@gnu.org; Fri, 21 May 2010 11:14:30 -0400
Received: by pwi7 with SMTP id 7so1092794pwi.0
	for <grub-devel@gnu.org>; Fri, 21 May 2010 08:14:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Wce/P+gF0TKAcxcFj9d8WUWDdji1ll5mYY/12oSFZkE=;
	b=pOKT3o37u6EvmzJPAwY6dxN/rv8gtuNbhGgGv413WsQtvZVI6oZQQeKZjS8e4gEyTO
	UZmTdcMQ2nlR+N/K26ksCg34k+XK4zPil+/y4Qn6FrI58ycECu7co1NzDOcTTwuZ5dGM
	+iz3OaRIqquLfCkfUGkJE6zVEfAgsp4Vm3cKo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wvU8NZfev3QuP8k5IW7C81ON/r5mJr3lWUknrpLpt/DKacimckpE23yKDnEL01h1fD
	q72c5rT6ZDlyObycPPnOsOD2zOg/HJYjdwu8kHDIfrqYqeDjj1wXktr4jgBPJhD6lLDc
	AwBeaDup+1JwugsDB3ehMbaJPAT3zi7Sfjwfs=
MIME-Version: 1.0
Received: by 10.140.255.8 with SMTP id c8mr1318087rvi.7.1274454869919; Fri, 21 
	May 2010 08:14:29 -0700 (PDT)
Received: by 10.140.178.12 with HTTP; Fri, 21 May 2010 08:14:29 -0700 (PDT)
In-Reply-To: <4BF62F28.30009@gmail.com>
References: <AANLkTinJBFqnIcHO7YKOMm-bWu0XoTxHlbIIp53AnAaK@mail.gmail.com>
	<alpine.GSO.2.00.1005201644430.102552@oretfbsg.ybpny>
	<AANLkTiltZllVpbQgBY281M0Jwuabl3EFbm23ycASIs5q@mail.gmail.com>
	<alpine.GSO.2.00.1005201658470.102552@oretfbsg.ybpny>
	<AANLkTil6-beDJLfR3nAQKM216vMZkaZiH9NjzAt2UEo0@mail.gmail.com>
	<4BF62F28.30009@gmail.com>
Date: Fri, 21 May 2010 08:14:29 -0700
Message-ID: <AANLkTikCRogHaCMRO1TebPtG9ynbzyZdrW08bunEbQvc@mail.gmail.com>
From: Bruce Edge <bruce.edge@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: update-grub & Xen boot stanza generation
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
X-List-Received-Date: Fri, 21 May 2010 15:14:43 -0000

2010/5/20 Gr=E9goire Sutre <gregoire.sutre@gmail.com>
>
> Bruce Edge wrote:
>
>> I actually had the kernel arg=3Dval repeated twice originally, but the x=
en-devel guys said to use dummy=3Ddummy.
>
> Maybe the xen-devel guys meant the following grub command:
>
> multiboot /boot/xen.gz dummy=3Ddummy [other options]
>
> which will pass to xen the following multiboot-protocol command-line in
> the multiboot information structure:
>
> dummy=3Ddummy [other options]
>
> Gr=E9goire

Gr=E9goire, you are correct. Thanks for the clarification.

-Bruce

