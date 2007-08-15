Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ILKwA-000711-TS
	for mharc-grub-devel@gnu.org; Wed, 15 Aug 2007 11:37:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ILKw9-00070w-Nh
	for grub-devel@gnu.org; Wed, 15 Aug 2007 11:37:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ILKw7-00070k-Bf
	for grub-devel@gnu.org; Wed, 15 Aug 2007 11:37:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ILKw7-00070h-4h
	for grub-devel@gnu.org; Wed, 15 Aug 2007 11:37:31 -0400
Received: from rv-out-0910.google.com ([209.85.198.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andev.debi@gmail.com>) id 1ILKw6-0003nH-QD
	for grub-devel@gnu.org; Wed, 15 Aug 2007 11:37:30 -0400
Received: by rv-out-0910.google.com with SMTP id c27so1565030rvf
	for <grub-devel@gnu.org>; Wed, 15 Aug 2007 08:37:28 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=Q+xaisI5axbD25DI2WCEhM31r1s5GwM+W47+fScmcHIgQJyQnLtEqb9M9M/3x+urG8WLyj8npeFPhIlg8li/HDFUJna6ErrngUzcDBqfRTRD1fdANEV4NaU3WDQPrd9oT7GEMNY23RAIIhLZeyVNEBwzu3BkEmhMmARNrS0S/1o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=P+nMh8xkTvFCeOLza46k0yZDs1+knNBFdYCY/R+39FKio5ttV6fjwBDmqJ46Grff3mMj9uaaoEBqy5lxVuqKNsFmgBPhiIO7kl0l4WpLFuybx0MbpJ2EtB4YzrzxN4GSIligT9MZ87n5/Q64Qe6HluR/ZA7Q+pVXPCrel1X2WT8=
Received: by 10.141.52.5 with SMTP id e5mr249458rvk.1187192248125;
	Wed, 15 Aug 2007 08:37:28 -0700 (PDT)
Received: by 10.141.201.15 with HTTP; Wed, 15 Aug 2007 08:37:28 -0700 (PDT)
Message-ID: <ef8c225f0708150837l11f755e1q13da9fe6d1e1373e@mail.gmail.com>
Date: Wed, 15 Aug 2007 21:07:28 +0530
From: "Andev Debi" <andev.debi@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Booting from grub 2 console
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
X-List-Received-Date: Wed, 15 Aug 2007 15:37:33 -0000

Hello,
Ive installed grub 1.95 on a debian system using
#grub-install /dev/hda

After rebooting, i get the grub console. I searched a lot on the internet
for any procedure to boot my system from here, but got nothin.
Most of them are for grub legacy, and all the commands have  changed.

So if u please specify this, it will be clear for everyone interested
how to deal with tht.

Thank You,
Andev


