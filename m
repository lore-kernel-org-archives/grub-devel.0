Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hc44s-0003X8-Rz
	for mharc-grub-devel@gnu.org; Sat, 15 Jun 2019 04:30:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52441)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <scdbackup@gmx.net>) id 1hc44q-0003T9-M4
 for grub-devel@gnu.org; Sat, 15 Jun 2019 04:30:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <scdbackup@gmx.net>) id 1hc44p-0007pf-Io
 for grub-devel@gnu.org; Sat, 15 Jun 2019 04:30:20 -0400
Received: from mout.gmx.net ([212.227.15.19]:33747)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <scdbackup@gmx.net>) id 1hc44p-0007n7-9d
 for grub-devel@gnu.org; Sat, 15 Jun 2019 04:30:19 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1560587416;
 bh=oangNKkSqMCfP5YR5wEXeIIjDrzYTh+TDdXtFebG/K0=;
 h=X-UI-Sender-Class:Date:From:To:Subject;
 b=gOb+glG42ScTr6QjdtT+PxwbKsWX+JoxMo2nVVUsb+EUeWkT979g/3vZAX9MhTkqL
 LBPJHoSBkwvfPzgquRVQsExwD+DtEjNL7Uc66EC6sgVm6clzuKMbmF9M/QPOxs+wMW
 mkPII6nulnBfRYOoQAPNs6g2eVuGga1bNGLaqcP8=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from scdbackup.webframe.org ([84.179.239.28]) by mail.gmx.com
 (mrgmx004 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MMobO-1hsd1Y0kVA-00InkG for <grub-devel@gnu.org>; Sat, 15 Jun 2019 10:30:16
 +0200
Date: Sat, 15 Jun 2019 10:30:11 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Problem to reply to an off-list mail of Daniel Kiper
Content-Type: text/plain; charset="utf-8"
Message-Id: <91686984518871048524@scdbackup.webframe.org>
X-Provags-ID: V03:K1:mEzqDWXts1QydEPFOzOaKQGeXTjUaOnk+hmdjI8mMSGsfgFDNHv
 Lf8k+kk30TqTSni8Hi0vsHG2t1UKu6viGXB5PjWt49iNLd9MogbrdJXBD5fm38PgKAzzcLK
 PkOF6HfYth5RIE0TV73ydvXHeXuz5LYkch8uu1Tlkg2UnZKsvmDI3/VZN3w46tsi6GXCvvr
 FdmPMHEvaLrUXE96bAxoA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:XC6PW5ueaTo=:7zq1R4JKA0yUnIBLWOcbIR
 np1fKyYyupnbBtLxsLmgo5x64jShktx7ngDrnAWdQ0ev7Bg1WuRGPtmoaW2gv5o0cn2PRg0M9
 9u+wU9pwRLaKqsf0biHKQgnMLdqAJYbdP9uUG8fJCJJoBUAYu2g1j5c1XQhWDFLkqnKSaM8vh
 uhgwWjV9Hg5acZD22cVRP/Z+QKatz1AFsht/vsyH4jP3hA2YIH+ViK2HovvwwIwkA//8qezbx
 nWN0zuOawm0enA6Bxn0RtFnD8xzKqiwzETY71QYHWkNMKM6u/uckGGvApLFTAfp3wPpoRrb6A
 qTLzUx0twyDa/wZbtcP51tjqN41T8l15MCzfNvvCUhw5+baU0SKaC7IHb+gbKJLlV+UBdGRm9
 pZR3DT7sLomOP9pOxm0JkwTntd8+4Jl5jI6i82TS9kqpgsoXdl5m48hpi4PQbpHoM8H28kdVQ
 wSUeHwDHNeVgPW8Ir4cIIya1QSWoGNVViku00UyE6kp2MGUprc20/xDo2YrsgyttK49e3TQpN
 xsVQ1qs5ElOVMvBt8rlyctOhz1Ax3mOAC2stHVabD392QUubJ1QmDuISC8jvsg7mF+x9KbalN
 QDSB4Xrz5nysagai23q4/LUfY08ig8Pvue97V5j+Xyog+C87ivlInI7EJoO0yswQqS+YAfyS8
 scazsqZhpxKp7Mf1s5eiVP6KESd7AVCR/WNqUUY+pnQ0XfZl7o5sYECe92tKerR+OUPkTbI2r
 lVEYRM549uwitEAuMBxzb+aaUyvzfTE5oTxHk8IDQUJ3NNRHWCY7P2EZW/Mmgteopvo92uKg5
 81abyTi9Rog+KrXt5vSdastHD3s9MA9WC6HZrpxWzTmPIbqoa3L8KjfuL7QfHE3ACriUhU1b0
 D6J+09QyE+k0KRJnVDz7Mhw7GnjgOuaaU8AaeC/u/U7Ef+q0xAw59fBMjR2wrjiAsZ3yOMFah
 v1I9E0LNfAl9YsEWKUnnQiUDIWvFDcS2sPhNzZw+jaAAaA9Es5EBK
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.19
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 15 Jun 2019 08:30:21 -0000

Hi,

@Daniel Kiper:
I am trying to answer your mail from yesterday.
  (Offlist) Re: grub-mkrescue: Problem with MBR partition table at
  start of EFI partition

But my mail provider's server forwards to me this rejection:

  dkiper@net-space.pl:
  SMTP error from remote server for MAIL FROM command, host:
  dibed.net-space.pl (84.10.22.86) reason: 553 5.7.1 Hello [212.227.17.20],
  for MAIL FROM address <scdbackup@gmx.net>
   access is denied by the policy analysis functions.

Shall i answer to this list instead ?


Have a nice day :)

Thomas


