Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QbNPk-0006sg-AU
	for mharc-grub-devel@gnu.org; Mon, 27 Jun 2011 21:48:32 -0400
Received: from eggs.gnu.org ([140.186.70.92]:56088)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jvsrvcs@gmail.com>) id 1QbNPh-0006rs-Au
	for grub-devel@gnu.org; Mon, 27 Jun 2011 21:48:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jvsrvcs@gmail.com>) id 1QbNPg-0006X7-1T
	for grub-devel@gnu.org; Mon, 27 Jun 2011 21:48:29 -0400
Received: from mail-pw0-f41.google.com ([209.85.160.41]:58487)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jvsrvcs@gmail.com>) id 1QbNPf-0006X1-Mf
	for grub-devel@gnu.org; Mon, 27 Jun 2011 21:48:27 -0400
Received: by pwi12 with SMTP id 12so3994156pwi.0
	for <grub-devel@gnu.org>; Mon, 27 Jun 2011 18:48:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:content-type:content-transfer-encoding;
	bh=BOkSbkOHtD5z9z8nNX+5QAoxoalcrI1WYAhq1VTuRpU=;
	b=m3ZYcBcRD7RHbxCOna+GOBE+2RXltfT6my4ozWUb04kNnlmFRdAxxTqGdkmTLcUtOI
	Pyjas7WSIPKCWKVFxnCp49e3T0Zaj4YSpdqBt9uSo6HWLTJLwHgoDrR+EW5AUjZ6KRzr
	gT8xWqzJ1Rcv3n9j2tJsxKjB0p5O4Sd0yAf/4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=muTM/fOUb6MwSnWMpcBezZZK90lWLd/kc12Et6s0SIjPZf6GgR/Lsf9VnPOanWqloV
	YSuhC6uKq+i4ohV0OAhp5nlYLN9DD+EtYrcQtxh2/re9lgvRNzdKLQYwR7y0Wyg8FrT7
	73rG7sozAqbnyHBh4ZjM7Xw017vkvApsuWr0Y=
Received: by 10.68.4.161 with SMTP id l1mr3478491pbl.55.1309225706838;
	Mon, 27 Jun 2011 18:48:26 -0700 (PDT)
Received: from [192.168.43.253] (mbb0536d0.tmodns.net [208.54.5.187])
	by mx.google.com with ESMTPS id g2sm4719148pbh.95.2011.06.27.18.48.23
	(version=SSLv3 cipher=OTHER); Mon, 27 Jun 2011 18:48:26 -0700 (PDT)
Message-ID: <4E0932DF.6040502@gmail.com>
Date: Mon, 27 Jun 2011 19:48:15 -0600
From: "J.V." <jvsrvcs@gmail.com>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.9.2.18) Gecko/20110616 Thunderbird/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: bug with install with cygwin
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.160.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Jun 2011 01:48:30 -0000

I have two disks in my system (neither of which are Linux).

Disk 1:    Windows 7 on (Sata connection 1)
Disk 2:    VMWare ESXi (Sata connection 2)

The only way I could get grub (1.98) installed on the Windows 7 disk was 
to install cygwin and use the grub utilities there.

I did a grub-install and then grub-mkconfig -o /boot/grub/grub.cfg

After rebooting, I was taken to the grub> prompt

I should have been given a graphical selection of the two OS's on the 
two disks that I have.

=> It was not possible to install grub using CentOS 5.6 live CD or 
CentOS 5.6 Installation CD so had to use cygwin.

If this bug is fixed, please let me know or provide a tracking number as 
I would like to use grub.  Until then am using a hacked version of 
System Commander (commercial).

J.V.

