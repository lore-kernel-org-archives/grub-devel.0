Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lb3BL-0001GF-AE
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 20:30:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lb3BK-0001GA-57
	for grub-devel@gnu.org; Sat, 21 Feb 2009 20:30:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lb3BI-0001Fx-R5
	for grub-devel@gnu.org; Sat, 21 Feb 2009 20:30:56 -0500
Received: from [199.232.76.173] (port=60495 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lb3BI-0001Fu-Li
	for grub-devel@gnu.org; Sat, 21 Feb 2009 20:30:56 -0500
Received: from mail-bw0-f160.google.com ([209.85.218.160]:54060)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1Lb3BI-0001Y6-8X
	for grub-devel@gnu.org; Sat, 21 Feb 2009 20:30:56 -0500
Received: by bwz4 with SMTP id 4so3819424bwz.18
	for <grub-devel@gnu.org>; Sat, 21 Feb 2009 17:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=fJE7DvqvTvu+KUvQSSRq09118ALxYC0fftSsQiYLvPc=;
	b=or8jDk1LwjMjkYMH4iTa4WzJUBtDVCJyNrbrExf8TEfAlO0+PsIbyX7jPGClX5a69p
	WUKm9Efbfn1ZYXqzyNXc4qdebWtyezJgZUvQFYzL2PSk0yiGTFvETP/D/GDCtn9lDzYb
	zoNwKxJ1i8wLTb5CYHKs02JKKKVgfYT4CbOfs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=bBE6daannDD1FtW2YwfhyNLWcTsnVxrNVg/xXZly+K4UbguCVTuVeXsfTG3wPjemm7
	eP3xqX/nYEEPqGB09gSXPvndEE89HhXw083M794f2lm1hGiVk97gH+Ns8D2XLGL0Ac6J
	X0hXP3BgdI+TIEg9gbQDL9kKagt8L3xSAO5Y8=
MIME-Version: 1.0
Received: by 10.181.49.3 with SMTP id b3mr914904bkk.21.1235266255318; Sat, 21 
	Feb 2009 17:30:55 -0800 (PST)
Date: Sun, 22 Feb 2009 01:30:55 +0000
Message-ID: <5cc84b460902211730g4497733bi89b4c75b9ccef842@mail.gmail.com>
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Corrections to affs and sfs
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
X-List-Received-Date: Sun, 22 Feb 2009 01:30:58 -0000

<bump>

FWIW - This patch has been used in the AROS build of grub for the best
part of the last year - without it SFS doesnt work.


