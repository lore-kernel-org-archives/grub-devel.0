Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mgcdf-0001sF-Gq
	for mharc-grub-devel@gnu.org; Thu, 27 Aug 2009 06:55:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mgcdd-0001rB-Br
	for grub-devel@gnu.org; Thu, 27 Aug 2009 06:55:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgcdY-0001pC-BG
	for grub-devel@gnu.org; Thu, 27 Aug 2009 06:55:28 -0400
Received: from [199.232.76.173] (port=59133 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgcdY-0001p6-50
	for grub-devel@gnu.org; Thu, 27 Aug 2009 06:55:24 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:45283)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MgcdX-00063T-Nq
	for grub-devel@gnu.org; Thu, 27 Aug 2009 06:55:23 -0400
Received: by bwz22 with SMTP id 22so991809bwz.42
	for <grub-devel@gnu.org>; Thu, 27 Aug 2009 03:55:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=TAbNLH4qgFgT5CgXo/TwgNm6nxgN2Gbqo5dabmzP0W8=;
	b=BbScU5CnlCCWzspQsR+bsNQSyA5shfe6K5d6sEoy/2lIM18vzD1pTWcVkc7LVSfHA/
	yS8SPPiVLjtZSVfmfxGlKf7xDEaop89xPeuCKJYozie20c09Uc79WIxGAJSlysxYV4VR
	hKQBDHGA7mAwc66XXtWFJ/sPq4eXRpYAbEHkk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=Rr4jWq9Jhi6SY1Mexg9c34blZyZENGhkerINy9+tFrhgisRO0SW8r9Fv091uprakkg
	aPTd9g4YlTJicZwrv1Y2g0INjFSWythxY+Dm6WkMCzKb7ZUhzLHyRxkP8T7Et3LMx1Is
	YyzpIkrIhCeFRk+NIy6WfdIw/bTn3dTlFS46M=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.204.154.209 with SMTP id p17mr4669020bkw.104.1251370521963; 
	Thu, 27 Aug 2009 03:55:21 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.0908261937420.399388@oretfbsg.Jrfg.Fha.PBZ>
References: <d7ead6de0908010623v530b0796i40812926456ba996@mail.gmail.com>
	<d7ead6de0908010737x319a647eodb696abd6f6d56a@mail.gmail.com>
	<20090801150529.GD23133@thorin>
	<d7ead6de0908010813j6c39661i573f14aad16b3f56@mail.gmail.com>
	<20090802213836.GD15139@thorin>
	<d7ead6de0908021442p5168a0d7ie641a84e889c02ff@mail.gmail.com>
	<20090802224120.GJ15139@thorin>
	<d7ead6de0908140820i4898ed36v4be0dd2ad7b7c8d8@mail.gmail.com>
	<alpine.GSO.2.00.0908261856180.399388@oretfbsg.Jrfg.Fha.PBZ>
	<alpine.GSO.2.00.0908261937420.399388@oretfbsg.Jrfg.Fha.PBZ>
Date: Thu, 27 Aug 2009 12:55:21 +0200
X-Google-Sender-Auth: 4abd8b39f53e0dc6
Message-ID: <a5d587fb0908270355g2e3555c9x66ee33fd994cf044@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Don't pass filename in multiboot command line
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
X-List-Received-Date: Thu, 27 Aug 2009 10:55:29 -0000

2009/8/27 Seth Goldberg <Seth.Goldberg@sun.com>:
> Hi,
>
> =C2=A0Any chance of having a 'multiboot1' module that can continue to pas=
s the
> multiboot filename as arg0 ?
>

From the previous discussion of this feature I guess you can pass it
as the first argument manually.

HTH

Michal


