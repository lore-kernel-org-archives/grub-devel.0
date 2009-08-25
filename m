Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg1Ax-0007ye-GZ
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 14:55:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg1Av-0007xw-CR
	for grub-devel@gnu.org; Tue, 25 Aug 2009 14:55:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg1Aq-0007wV-LZ
	for grub-devel@gnu.org; Tue, 25 Aug 2009 14:55:20 -0400
Received: from [199.232.76.173] (port=53116 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg1Aq-0007wQ-DK
	for grub-devel@gnu.org; Tue, 25 Aug 2009 14:55:16 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:61676)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mg1Ap-0007cq-GH
	for grub-devel@gnu.org; Tue, 25 Aug 2009 14:55:16 -0400
Received: by fxm26 with SMTP id 26so3080224fxm.42
	for <grub-devel@gnu.org>; Tue, 25 Aug 2009 11:55:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=GqbBO37YPq2vf80oruYS8e5AYUBowkv/nEzn0IArd5A=;
	b=HWh4epOTMxF9g7XjW0JFpWGNwPdEkMfCPHfxqzIwyfLoA8PgKdp7AxW5ztTwSc6M0T
	vKvzhcPi/LpKef1ZIKo76G3+aZxTapkXX3IDYGXH+JLh8pSshu96O6kzPDFNNXncmhlv
	XUUAApvXBoPfbd3VzK9uDAO8OVolAWSqw5JIc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=sJWG94c3Rt9CUCXeLcEly7WdfNig/ssD2BdOqbBsQKS15bUYhN1KmIsY36fJCxRgQR
	dm/86e2YPs9sN9eCA6XyY1tXLU/q8gLiMM//CThbwC3A/ppqjlUEa+MuR5Lvgcgn4c76
	7Z6ZrZejLi0AnO3bjsk9/gL95ES0nVezfLwWE=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.204.160.86 with SMTP id m22mr2767345bkx.82.1251226509732; Tue, 
	25 Aug 2009 11:55:09 -0700 (PDT)
In-Reply-To: <d7ead6de0908250750w4fb3ecf0uff121cb9e0a4afb1@mail.gmail.com>
References: <20090605173640.GW7367@riva.ucam.org>
	<d7ead6de0907260920w23aae8ebn8a3aaf051bc590a@mail.gmail.com>
	<d7ead6de0907261429l1d3947c9w7462f2bd51458b5a@mail.gmail.com>
	<20090820164444.GB2856@thorin>
	<d7ead6de0908210430ue83861fk412b7ded9cad4bb4@mail.gmail.com>
	<20090823101446.GA4130@thorin> <20090824223611.GB25093@thorin>
	<d7ead6de0908241658t3e8754a6t812d9e103c8d5a4@mail.gmail.com>
	<1251210936.2668.19.camel@fz.local>
	<d7ead6de0908250750w4fb3ecf0uff121cb9e0a4afb1@mail.gmail.com>
Date: Tue, 25 Aug 2009 20:55:09 +0200
X-Google-Sender-Auth: 94e7698636936512
Message-ID: <a5d587fb0908251155s7cfff1c2h98801c0fb6e7e462@mail.gmail.com>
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
X-List-Received-Date: Tue, 25 Aug 2009 18:55:21 -0000

2009/8/25 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>> Does it has the same problem as CVE-2008-3896 published for grub-legacy?
> It's completely different concern. Actually BIOS keyboard buffer
> shouldn't be a problem since only root can read raw memory and if user
> is a root he can just kexec any kernel he wants.
> I could add keyboard buffer wiping to my sendkey work but it only
> offsets the problem since same info is stored in RAM by grb anyway.
> The only solution I see for second problem is to make grub_free shred
> the memory and ensuring all sensitive fields are dynamically allocated
> and free'ed before boot (last part makes code cleaner too). Actually I
> have done some experiments with replacing grub_sprintf with
> grub_asprintf which revealed many spot of suboptimal code too.
> After all I think this is worth to do (wiping keyboard buffer and
> making grub_free wipe the memory). But it doesn't destroy the info
> which was in memory before grub booted. Doing so may take significant
> booting time (to be tested) but may be desirable in some cases.

Ever tried memtest?

Depending on the speed of the memory bus and memory size I would
expect doing a single write over the whole ram would take seconds to a
few tens of seconds.

Not unreasonable if you don't boot often but unless it's in the range
of seconds I probably would not use such feature.

However, that CVE is about grub leaving its passwords in memory.
Wiping memory used by grub should be fast - orders of magnitude faster
than loading the OS kernel for example.

Thanks

Michal

Thanks

Michal


