Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg26K-0003vN-CY
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 15:54:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg26I-0003u9-Iu
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:54:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg26D-0003pw-Mj
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:54:37 -0400
Received: from [199.232.76.173] (port=55429 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg26D-0003pm-BY
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:54:33 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:42841)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mg26C-0004Av-Kp
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:54:32 -0400
Received: by fxm26 with SMTP id 26so3119471fxm.42
	for <grub-devel@gnu.org>; Tue, 25 Aug 2009 12:54:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=lVc7N91AuhMWLo77i5wDCRqNO5NSOpqDD7ausx5UIWs=;
	b=N3hfvOi6NIKRGk4iQWxLueGJDKUiy+IzKo5qN8GvKYuZkAPpXcNIWsYG3nS/Ln1JYm
	eI3fNfDgav0cEuNkfFDVuR4P5Oxd/HtBwddQMXhXAIp7sQoGbdLE2rPuCatU0BfzqwXP
	0FkCf9r0fXisPqluYFury7siOSOWXKsFlbVZw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=pKLXPCC1la9ZuS/MDlJg59mFMmeTlMDM13pzgbQPnEUsWa1Lg7Qd7hyn/JIQ8AN4cT
	59JeOUb8MtEMnjU3kBjuE9W1TSGAJBLkZDut96K6gnp2Yrgkv0PIpehfphcAlAgRGDdB
	zvakU6tOEZZWb0NTprJXCbiS8n61NrJziDYTc=
MIME-Version: 1.0
Received: by 10.204.13.201 with SMTP id d9mr2867918bka.12.1251230069995; Tue, 
	25 Aug 2009 12:54:29 -0700 (PDT)
In-Reply-To: <a5d587fb0908251155s7cfff1c2h98801c0fb6e7e462@mail.gmail.com>
References: <20090605173640.GW7367@riva.ucam.org>
	<d7ead6de0907261429l1d3947c9w7462f2bd51458b5a@mail.gmail.com>
	<20090820164444.GB2856@thorin>
	<d7ead6de0908210430ue83861fk412b7ded9cad4bb4@mail.gmail.com>
	<20090823101446.GA4130@thorin> <20090824223611.GB25093@thorin>
	<d7ead6de0908241658t3e8754a6t812d9e103c8d5a4@mail.gmail.com>
	<1251210936.2668.19.camel@fz.local>
	<d7ead6de0908250750w4fb3ecf0uff121cb9e0a4afb1@mail.gmail.com>
	<a5d587fb0908251155s7cfff1c2h98801c0fb6e7e462@mail.gmail.com>
Date: Tue, 25 Aug 2009 21:54:29 +0200
Message-ID: <d7ead6de0908251254u169f8c05kfa0b3390886121e6@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Tue, 25 Aug 2009 19:54:38 -0000

> However, that CVE is about grub leaving its passwords in memory.
> Wiping memory used by grub should be fast - orders of magnitude faster
> than loading the OS kernel for example.
Actually this specific report is about BIOS leaving its keyboard
buffer - you can find BIOS password there too. As BIOS is proprietary
firmware whatever we do we can never ensure it being secure. Even the
task to just wipe grub's memory would take time to implement. I'll do
it but probably timeframe before release freeze is too short.
>
> Thanks
>
> Michal
>
> Thanks
>
> Michal
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


