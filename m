Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgMMY-0006jT-H2
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2009 13:32:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgMMW-0006hQ-IQ
	for grub-devel@gnu.org; Wed, 26 Aug 2009 13:32:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgMMR-0006at-MT
	for grub-devel@gnu.org; Wed, 26 Aug 2009 13:32:43 -0400
Received: from [199.232.76.173] (port=46520 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgMMR-0006aZ-FH
	for grub-devel@gnu.org; Wed, 26 Aug 2009 13:32:39 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:43961)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MgMMR-0005W4-2e
	for grub-devel@gnu.org; Wed, 26 Aug 2009 13:32:39 -0400
Received: by fxm26 with SMTP id 26so360161fxm.42
	for <grub-devel@gnu.org>; Wed, 26 Aug 2009 10:32:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=4Wz/05cCZ/zQgVQFP6XvpuVZexUidu2XjQBHtD8gLQo=;
	b=GI8BJ+JB//oslWhrUo/yM6+EpyIiDrWRJQNQ6xhh2j2vkuX7G6M2Izta93jcyMYttV
	fnuqVN77Q5AirTf0HqrHuKpzgqLeBVcNJeg+MtTXvCKUFs4t40z1BJ4dVwTdeU6kmrzF
	Ms9L2CmD3QWLmjBAD0koEMgzJKemQPcowXP3w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=YfrM6kichV+uZHvkPKJQcAEdZ2vQl5lzhigP/y9tOQ1JMdeAi2O4tYobi/SOflNaks
	z9j8EJsiXeddqBFR4jAFHpkCTLfV9UqNBWG7ZKhad79v27p3RPvUkdprCtt4cRDU5RUl
	m5l2XPb7z+QWHd9r5zhCigkWlznUN2PfW8o7o=
MIME-Version: 1.0
Received: by 10.204.29.22 with SMTP id o22mr3879458bkc.78.1251307957766; Wed, 
	26 Aug 2009 10:32:37 -0700 (PDT)
In-Reply-To: <a5d587fb0908260451g5e5ac7a5pe8b70720bc160240@mail.gmail.com>
References: <20090605173640.GW7367@riva.ucam.org>
	<d7ead6de0908210430ue83861fk412b7ded9cad4bb4@mail.gmail.com>
	<20090823101446.GA4130@thorin> <20090824223611.GB25093@thorin>
	<d7ead6de0908241658t3e8754a6t812d9e103c8d5a4@mail.gmail.com>
	<1251210936.2668.19.camel@fz.local>
	<d7ead6de0908250750w4fb3ecf0uff121cb9e0a4afb1@mail.gmail.com>
	<a5d587fb0908251155s7cfff1c2h98801c0fb6e7e462@mail.gmail.com>
	<d7ead6de0908251254u169f8c05kfa0b3390886121e6@mail.gmail.com>
	<a5d587fb0908260451g5e5ac7a5pe8b70720bc160240@mail.gmail.com>
Date: Wed, 26 Aug 2009 19:32:37 +0200
Message-ID: <d7ead6de0908261032y3afb1ca2t6655303a912b5d26@mail.gmail.com>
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
X-List-Received-Date: Wed, 26 Aug 2009 17:32:45 -0000

On Wed, Aug 26, 2009 at 1:51 PM, Michal Suchanek<hramrach@centrum.cz> wrote:
> 2009/8/25 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>>> However, that CVE is about grub leaving its passwords in memory.
>>> Wiping memory used by grub should be fast - orders of magnitude faster
>>> than loading the OS kernel for example.
>> Actually this specific report is about BIOS leaving its keyboard
>> buffer - you can find BIOS password there too. As BIOS is proprietary
>> firmware whatever we do we can never ensure it being secure. Even the
>
> Even if many BIOSes leave their password there it's not reason to be as sloppy.
>
Let me clarify my position:
1) If someone submits a patch with clean (E.g. shredding grub_free,
ensure there is no memory leak and a shredder for BIOS buffer) then I
would recomment to merge this patch
2) This is a considerable amount of work and not a priority.
3) It's not a reason to hold the release
> I am not particularly concerned about this issue but the BIOS
> typically requires a reboot after typing the password so if it is
> half-decently implemented it clears the buffer during initialization.
> If it does not it's not grub's concern, it should do its part by
> clearing its own sensitive data (if any).
Actually what was described in original link is exactly BIOS leaving data behind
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


