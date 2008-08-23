Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KWud8-0000Eg-T2
	for mharc-grub-devel@gnu.org; Sat, 23 Aug 2008 11:02:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KWud6-0000EI-FG
	for grub-devel@gnu.org; Sat, 23 Aug 2008 11:02:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KWud4-0000Ce-7F
	for grub-devel@gnu.org; Sat, 23 Aug 2008 11:02:15 -0400
Received: from [199.232.76.173] (port=41693 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KWud4-0000CY-0E
	for grub-devel@gnu.org; Sat, 23 Aug 2008 11:02:14 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:35420)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <y.volta@gmail.com>) id 1KWud3-0001OH-C3
	for grub-devel@gnu.org; Sat, 23 Aug 2008 11:02:13 -0400
Received: by ti-out-0910.google.com with SMTP id u5so517423tia.10
	for <grub-devel@gnu.org>; Sat, 23 Aug 2008 08:02:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to:references
	:subject:date:mime-version:content-type:content-transfer-encoding
	:x-priority:x-msmail-priority:x-mailer:x-mimeole;
	bh=9rhSwH6lRdP87j8HLTL0XT/4zDjvT0TuMCUliSE8p2Y=;
	b=S0G2pEqf/2miIDiqARMaIc8VA4WZ0yZdYe4z3mCEIzkMS3xe0MoG9Pa8WXVRspwJrG
	3U6tqim3ty7cBSr/w8Elu5K12xZluaZmnXY2P3eeXVAOEP2eiPhbDLfTTtDn1TA3aK6O
	JNUMT4hRIgKtxXumP7RHFWX27bnVqzFoucaCA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:references:subject:date:mime-version
	:content-type:content-transfer-encoding:x-priority:x-msmail-priority
	:x-mailer:x-mimeole;
	b=f1Ldi20YZprEEnCH7vmvz+GGzcoHi1cO4u53sDTFI6UMj1CubesLBY7et1lH1B04OV
	kfoSvJnmL8gcfTOkJ4Aq8k90G4aGuZLSyMUDu1xoe98m/Lu49dW+onicAJK7yw/eF5uJ
	khHlC2wDC+EL6+7qivWEW9gMUUd7LW0mujm5Y=
Received: by 10.110.37.3 with SMTP id k3mr2618528tik.29.1219503727018;
	Sat, 23 Aug 2008 08:02:07 -0700 (PDT)
Received: from hp2003 ( [123.112.30.215])
	by mx.google.com with ESMTPS id u12sm6288507tia.5.2008.08.23.08.02.04
	(version=SSLv3 cipher=RC4-MD5); Sat, 23 Aug 2008 08:02:06 -0700 (PDT)
Message-ID: <5FA44B8A6FB247DDA84ECE18A08181A8@hp2003>
From: "y.volta" <y.volta@gmail.com>
To: <grub-devel@gnu.org>
References: <48B01ADF.44F716.22363@m12-53.163.com>
Date: Sat, 23 Aug 2008 23:02:01 +0800
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: base64
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook Express 6.00.3790.3959
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.3790.4325
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [Question] Why not load compressed kernel?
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
X-List-Received-Date: Sat, 23 Aug 2008 15:02:17 -0000

SGksDQoNCiAgICBJJ20gdHJ5aW5nIHRvIGxvYWQgYSAuZ3ogbXVsdGktYm9vdCBrZXJuZWwgZmls
ZS4gYnV0LCBJIGdldCAnaW52YWxpZCBtYWdpYyBudW1iZXInLiBhbmQgd2hlbiBpIGNoZWNrIHRo
ZSBncnViX3Jlc2N1ZV9jbWRfbGludXggKCksIGl0IHVzZXMgZ3J1Yl9maWxlX29wZW4gKCkgbm90
IGdydWJfZ3pmaWxlX29wZW4gKCk7DQoNCiAgICBTbywgbXkgcXVlc3Rpb24sIHdoeSBub3QgdXNl
IHRoZSBsYXR0ZXIgb25lIGZvciByZWR1Y2luZyB0aGUgZmlsZSBzaXplPw0KDQoNClkuVm9sdGEN
Cg==



