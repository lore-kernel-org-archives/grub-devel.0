Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SQ9Qd-0005o6-Qw
	for mharc-grub-devel@gnu.org; Thu, 03 May 2012 23:43:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44005)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SQ9Qa-0005nn-NC
	for grub-devel@gnu.org; Thu, 03 May 2012 23:43:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SQ9QY-0004g5-WD
	for grub-devel@gnu.org; Thu, 03 May 2012 23:43:32 -0400
Received: from mail-qa0-f48.google.com ([209.85.216.48]:63491)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SQ9QY-0004ff-PU
	for grub-devel@gnu.org; Thu, 03 May 2012 23:43:30 -0400
Received: by qady23 with SMTP id y23so973906qad.14
	for <grub-devel@gnu.org>; Thu, 03 May 2012 20:43:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=cBl0/iFhBymQqUPBd1Nda82QwMGPZkoHkO5IxbHui8g=;
	b=UtHasd4q40E7k0NUxKN6Llz8sJ+D7vNlVgQUdSox/VCpJi+Tm+a0IZDkMEw2H0DXka
	dYAa7KsAdfFDOtDlYXPHE98m2NA/D3kCXH8VhuG6X9XI8yoyId0XRUEMDTfgKtiDZ/Pw
	XK3NijF5ODZoSJEWkNbXXfwSwUarA3k64IP6zjK0ey7dqs4Vbf694kMvlfnQptdttPOC
	UCd5l5mTPbds/TX7aM4bwYNMoRt0CxBvAJoPdApCxcx5wbC5hGqfJK3mUu95/btEufHn
	UncZYGyPTLRKRk+0KVrTlczyjBcrruba6AJX963zH6B7CrYR1m/T/P1ISXw5ZkdwpLUN
	rItg==
MIME-Version: 1.0
Received: by 10.224.76.146 with SMTP id c18mr6683248qak.56.1336103009160; Thu,
	03 May 2012 20:43:29 -0700 (PDT)
Received: by 10.229.222.197 with HTTP; Thu, 3 May 2012 20:43:29 -0700 (PDT)
In-Reply-To: <4FA2E198.6060900@gmail.com>
References: <CAF-6-Q2zqwK2LsNwm6CQJAHVTRh1ELRbcAfeXQy9BgKv1jN1zA@mail.gmail.com>
	<4FA2DC5E.4050708@gmail.com>
	<CAF-6-Q23FGovqgnPDp7tnwZq+nX_X8MkVbndzOo0yA1UJ7wFmQ@mail.gmail.com>
	<4FA2E198.6060900@gmail.com>
Date: Fri, 4 May 2012 11:43:29 +0800
Message-ID: <CAF-6-Q3Xa9B-rXxi0H-FeSE80toDHWOw8n6oRh0v3L2_mXEwmw@mail.gmail.com>
Subject: Re: [PATCH] network mega patch
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.48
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
X-List-Received-Date: Fri, 04 May 2012 03:43:34 -0000

On Fri, May 4, 2012 at 3:50 AM, Vladimir '=F6-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 03.05.2012 21:40, Bean wrote:
>> + =A0if (rsm->asm_netbuff)
>> + =A0 =A0grub_netbuff_free (rsm->asm_netbuff);
> =A0Could you make grub_netbuff_free skip on NULL and so simplify it here?
Hi,

I think this is one of the few place where netbuff can be NULL (it
usually return error when grub_netbuff_alloc return NULL), since
grub_netbuff_free is called a lot, it might have a little performance
impact when we do the check in grub_netbuff_free.

> When you've done this you can commit bug.diff.
> Thank you
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Best wishes
Bean

