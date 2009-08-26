Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgH2F-0000f0-RC
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2009 07:51:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgH2D-0000cM-Sv
	for grub-devel@gnu.org; Wed, 26 Aug 2009 07:51:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgH29-0000Ru-OM
	for grub-devel@gnu.org; Wed, 26 Aug 2009 07:51:25 -0400
Received: from [199.232.76.173] (port=52071 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgH29-0000Rc-HT
	for grub-devel@gnu.org; Wed, 26 Aug 2009 07:51:21 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:45037)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MgH29-0004Zt-4T
	for grub-devel@gnu.org; Wed, 26 Aug 2009 07:51:21 -0400
Received: by fxm26 with SMTP id 26so68150fxm.42
	for <grub-devel@gnu.org>; Wed, 26 Aug 2009 04:51:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=bQ8maFL7Hv37IPFY3hl9PVG5z19+yTGh/gObc/pYtZ8=;
	b=qlR8KwG+k70aZlRUdk2gOAI1HK46pqWiQVPzaWA/jik893Tf0/j+eXmzj3WzVyttcE
	aOIsg+lfrypSjOBorTMhqofXdJvIt+Bn+VmqHo0vEsaqkxY2I7noRlNNIi8lMbTzBZAR
	mRe+B7DPHa4metDC5zLHDt8cqgfno756pXD/8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=WiF8YZQIA+mPpixED2hPl4B6NqcMBlzK2kVClja9ycEb4iEJc3YO3OfgXpQ8OK0Bvc
	b+nVxwULoE8eq+vkZ71XYhtY4bataSWH7lDfUDPdO+KgFVjXosNFeEb/2+hNfzg1Daak
	pR+FAB71w32nxNwNhkk23UYrjf11xFOg3OfHc=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.204.153.13 with SMTP id i13mr2200411bkw.161.1251287480129; 
	Wed, 26 Aug 2009 04:51:20 -0700 (PDT)
In-Reply-To: <d7ead6de0908251254u169f8c05kfa0b3390886121e6@mail.gmail.com>
References: <20090605173640.GW7367@riva.ucam.org>
	<20090820164444.GB2856@thorin>
	<d7ead6de0908210430ue83861fk412b7ded9cad4bb4@mail.gmail.com>
	<20090823101446.GA4130@thorin> <20090824223611.GB25093@thorin>
	<d7ead6de0908241658t3e8754a6t812d9e103c8d5a4@mail.gmail.com>
	<1251210936.2668.19.camel@fz.local>
	<d7ead6de0908250750w4fb3ecf0uff121cb9e0a4afb1@mail.gmail.com>
	<a5d587fb0908251155s7cfff1c2h98801c0fb6e7e462@mail.gmail.com>
	<d7ead6de0908251254u169f8c05kfa0b3390886121e6@mail.gmail.com>
Date: Wed, 26 Aug 2009 13:51:20 +0200
X-Google-Sender-Auth: 05f3f0f616167381
Message-ID: <a5d587fb0908260451g5e5ac7a5pe8b70720bc160240@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Re[2]: 'password' command in GRUB 2?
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
X-List-Received-Date: Wed, 26 Aug 2009 11:51:26 -0000

2009/8/25 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>> However, that CVE is about grub leaving its passwords in memory.
>> Wiping memory used by grub should be fast - orders of magnitude faster
>> than loading the OS kernel for example.
> Actually this specific report is about BIOS leaving its keyboard
> buffer - you can find BIOS password there too. As BIOS is proprietary
> firmware whatever we do we can never ensure it being secure. Even the

Even if many BIOSes leave their password there it's not reason to be as sloppy.

I am not particularly concerned about this issue but the BIOS
typically requires a reboot after typing the password so if it is
half-decently implemented it clears the buffer during initialization.
If it does not it's not grub's concern, it should do its part by
clearing its own sensitive data (if any).

Thanks

Michal


