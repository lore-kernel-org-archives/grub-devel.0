Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LnYYt-0001Jx-BB
	for mharc-grub-devel@gnu.org; Sat, 28 Mar 2009 09:26:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LnYYs-0001Jp-EI
	for grub-devel@gnu.org; Sat, 28 Mar 2009 09:26:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LnYYm-0001Gy-RE
	for grub-devel@gnu.org; Sat, 28 Mar 2009 09:26:57 -0400
Received: from [199.232.76.173] (port=60811 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LnYYm-0001GV-L8
	for grub-devel@gnu.org; Sat, 28 Mar 2009 09:26:52 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:24113)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LnYYm-0008St-54
	for grub-devel@gnu.org; Sat, 28 Mar 2009 09:26:52 -0400
Received: by ti-out-0910.google.com with SMTP id y8so898002tia.10
	for <grub-devel@gnu.org>; Sat, 28 Mar 2009 06:26:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=R8H5qm2FrxuI0tO1XaI6lVMNaer368voABh5GFmy1/c=;
	b=X+BJ0OKdtpM5DkIaJofX5XFgyfE2fbMXlm19yI1J8+OWbzIfNVhIE+UrpZS1wABFBS
	hzbiS6xGGTU6OcDbiR19NwxZwjMGZZFgF8n882Gmv4hIzvu3iuw+8ZAhNEVETaws6DZC
	gf0KOiN47eG+sNnpW8qnp1fAGSyThMqIr4zRo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=H59JDiCXtsGqnB5m72oorqOjmbeMNJx+bJrLAuSc18K+Gg0SQMW+PnfqTIsZRxAjZr
	hOSEUca640gkPcIVyA1lT2wlaQr9H5haPXm2HF92/39Y6LWyiDUoYXfphSGLO9jI1Yib
	xSB4ZnJ6vk7ssEwRATyFoC7x6wpwupR3u8oHA=
MIME-Version: 1.0
Received: by 10.110.2.2 with SMTP id 2mr4703467tib.29.1238246810565; Sat, 28 
	Mar 2009 06:26:50 -0700 (PDT)
In-Reply-To: <20090328131544.GC8493@thorin>
References: <1237930869.3438.4.camel@fz.local>
	<ca0f59980903242217m5f1a3e15ma6922bc80d6c2ba9@mail.gmail.com>
	<20090328131544.GC8493@thorin>
Date: Sat, 28 Mar 2009 21:26:50 +0800
Message-ID: <ca0f59980903280626h7c8dc8tac5137d86a1b2a45@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-emu is broken since rev 2036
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
X-List-Received-Date: Sat, 28 Mar 2009 13:26:58 -0000

On Sat, Mar 28, 2009 at 9:15 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Wed, Mar 25, 2009 at 01:17:40PM +0800, Bean wrote:
>>
>> Hi,
>>
>> This is caused by the dynamic loading of commands. In normal.mod, it
>> scans command.lst and tries to load command on demand. However, the
>> modules on disk are pc booting, they can't be loaded by grub-emu. The
>> solution is to point the root device elsewhere with -r option, so that
>> command.lst won't be found.
>
> But then, other things can't be found, like grub.cfg.
>
> Can't we disable module loading altogether on grub-emu? =A0Or just silenc=
e
> the warning there.

Hi,

The dynamic command loader can be separated in a module. In grub-emu,
we just don't use it.

Anyway, this issue is only temporary. After my patch to split the
normal mode, it will go away.

--=20
Bean


