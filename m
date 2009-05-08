Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M2Kot-0003LH-2W
	for mharc-grub-devel@gnu.org; Fri, 08 May 2009 03:48:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M2Kor-0003KW-0d
	for grub-devel@gnu.org; Fri, 08 May 2009 03:48:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M2Kom-0003KF-Ad
	for grub-devel@gnu.org; Fri, 08 May 2009 03:48:32 -0400
Received: from [199.232.76.173] (port=47390 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M2Kom-0003KC-4K
	for grub-devel@gnu.org; Fri, 08 May 2009 03:48:28 -0400
Received: from mx20.gnu.org ([199.232.41.8]:3029)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <umphress@gmail.com>) id 1M2Kol-0004Cy-Lg
	for grub-devel@gnu.org; Fri, 08 May 2009 03:48:27 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <umphress@gmail.com>) id 1M2Kok-0005aV-NO
	for grub-devel@gnu.org; Fri, 08 May 2009 03:48:26 -0400
Received: by ewy6 with SMTP id 6so1747281ewy.42
	for <grub-devel@gnu.org>; Fri, 08 May 2009 00:48:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=avrzI15kBaXhqFGbK1Zoqw93fEICBheGcrv+7KbSoxk=;
	b=A/ynq44w3LKQxM3zfEYPv1gWH67klmJnPGI1sQZM6r7fUXj8JnpgzSM7Kv6eGlc7t3
	djnqKnDrJHCVMhoRAey1dCnkBGgU/prFajkUNRs4HUGjKLXO/vgytJyWHZncC5gZ1uZr
	+P4+IXLKxU4m1mDM/6eB7Bp3YpzcpCWAhW/84=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=U1pGOJj9OOlZnUSGTVB8dJlvY33CeHw5opNDoEpJg2Q2N2n0nc2rQEDJzAyx1BKBIX
	AQhCl86X2HPQTF2vEKMMMC/MN0ZIe61zyyx7GhjUPfna8pW2It5I6wKJZVp+ppY6ha4/
	xUla3kxAbYo67+maze4UKF2gkApl+3GStHmbQ=
MIME-Version: 1.0
Received: by 10.210.67.4 with SMTP id p4mr376414eba.25.1241768904904; Fri, 08 
	May 2009 00:48:24 -0700 (PDT)
Date: Fri, 8 May 2009 02:48:24 -0500
Message-ID: <1f29b8940905080048i24f0b441w151f915ce81ed8aa@mail.gmail.com>
From: Chris Umphress <umphress@gmail.com>
To: GRUB Development <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Grub Scripting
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
X-List-Received-Date: Fri, 08 May 2009 07:48:33 -0000

Hey,

We have some computers that need a boot loader to self-destruct at the
end of a school year. In order to accomplish this we would like to use
Grub scripting. From what I have been able to find, the support is
incomplete and we would have to write the code to self-destruct
somehow.

What is required to get the scripting engine functional enough? I
should be able to dedicate a couple days to this. Granted, that isn't
much but I'm hoping it will be enough.

Thanks!

-- 
Chris Umphress <http://www.epicvoyage.org>


