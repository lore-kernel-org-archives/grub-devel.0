Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAQAo-0004iz-QW
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 11:08:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAQAn-0004iM-CE
	for grub-devel@gnu.org; Sat, 30 May 2009 11:08:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAQAi-0004hp-Ul
	for grub-devel@gnu.org; Sat, 30 May 2009 11:08:36 -0400
Received: from [199.232.76.173] (port=39250 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAQAi-0004hj-Ms
	for grub-devel@gnu.org; Sat, 30 May 2009 11:08:32 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:44933)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAQAi-0002zS-DC
	for grub-devel@gnu.org; Sat, 30 May 2009 11:08:32 -0400
Received: by fxm17 with SMTP id 17so7419283fxm.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 08:08:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=g/AOaNihzYaWomtYNnf4EZT2TOpkrpFyY3iLY7fnCq0=;
	b=k7EpolEDDLupr9S/ERROXgmrKqcakg8+LFRlMvCmVb1drArgEt+Ur6KatmfwFCENwR
	UJVhngBD+PnkdplgJ1grYHvkjQw+1n/vaOgdnyhaE98STKtj8pqNFukAPPWbfKD4OvwM
	JyvG6/Xty6JPCar3NfyyM71kRwNDa2p/VNmbs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=LxqeyBLXYuwUtfb4BEqlorBedTJ3oRDGCl1xAkEWyIt18Atg2wOcGwZhYTE23Xca/M
	8xSCwu6sVk5UX+CKOIDwN2ESB+IjeiKOOpx+av9s6dOoVU/Ltbid2E4ia1veBsHvR/kY
	/hQIgXziSK8pibIS9Pbq4AYOn1q0yb7SQeK0I=
MIME-Version: 1.0
Received: by 10.204.54.65 with SMTP id p1mr3526479bkg.195.1243696111488; Sat, 
	30 May 2009 08:08:31 -0700 (PDT)
Date: Sat, 30 May 2009 17:08:31 +0200
Message-ID: <d7ead6de0905300808h56cd4226v7338f0e8998e7428@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5b9e8ef10f4046b22906c
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 17/18] Change '\b' to 8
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
X-List-Received-Date: Sat, 30 May 2009 15:08:37 -0000

--001636c5b9e8ef10f4046b22906c
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c5b9e8ef10f4046b22906c
Content-Type: text/x-patch; charset=US-ASCII; name="17_term.diff"
Content-Disposition: attachment; filename="17_term.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcgjhgw0

ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi90ZXJtLmggYi9pbmNsdWRlL2dydWIvdGVybS5oCmlu
ZGV4IGQxMmQwZjAuLjMyNTFlMzYgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi90ZXJtLmgKKysr
IGIvaW5jbHVkZS9ncnViL3Rlcm0uaApAQCAtMzEsNyArMzEsNyBAQAogI2RlZmluZSBHUlVCX1RF
Uk1fTlBBR0UJCTMKICNkZWZpbmUgR1JVQl9URVJNX0VTQwkJJ1xlJwogI2RlZmluZSBHUlVCX1RF
Uk1fVEFCCQknXHQnCi0jZGVmaW5lIEdSVUJfVEVSTV9CQUNLU1BBQ0UJJ1xiJworI2RlZmluZSBH
UlVCX1RFUk1fQkFDS1NQQUNFCTgKIAogI2lmbmRlZiBBU01fRklMRQogCg==
--001636c5b9e8ef10f4046b22906c--


