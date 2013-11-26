Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlGmx-0003rJ-UE
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 06:26:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54595)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlGmq-0003hN-Dw
	for grub-devel@gnu.org; Tue, 26 Nov 2013 06:26:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlGmj-0008M9-SS
	for grub-devel@gnu.org; Tue, 26 Nov 2013 06:26:36 -0500
Received: from mail-qa0-x232.google.com ([2607:f8b0:400d:c00::232]:38603)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlGmj-0008Lr-OC
	for grub-devel@gnu.org; Tue, 26 Nov 2013 06:26:29 -0500
Received: by mail-qa0-f50.google.com with SMTP id i13so7894279qae.2
	for <grub-devel@gnu.org>; Tue, 26 Nov 2013 03:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=wst5n7z3kpnGsJvQ0MN2bzE3rrZyTdwVENon1W2SLcQ=;
	b=OVdpRDxuM/XWFQZ9dPegnBV/3dVyGzO89R3RVSdxuGhJRYKQCGQcWnio4gQSePXSiZ
	xIApj04durg92uV/vR7EmKROjSvNooOb5C2zr9BRXfioIxacNBE6fijvNseGr4PV4CRm
	4eilT4CmqiY7F2kFEpJlc2liDCDPGKzdxbYI8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=wst5n7z3kpnGsJvQ0MN2bzE3rrZyTdwVENon1W2SLcQ=;
	b=AlaoCPLXio5ZAGbC51CemXgmh60q32uWPB3UyXP4epndf0HR0FIANEGHsatvT6OOk7
	Sevu8y8NLnQuuDtvpGCEReR4ygz/TLYWaB9nOXNXUcVd1JaiC7WK3sHadNv6RZo2gwpY
	4fZAsytG3gec2oANRDqecVVbnFXdHLwZ+Hp0QVupmjo0rCR/Kcwti9H41aMnHz1E462e
	JuFtcgZqhHoPV8JDsCpSpny2oWOI90lKpy/YSOnr7dXuArTr9RNUwtBmUjYuVg0QSIKv
	/4t4MHMYybW/STEFeszWD/G4KVXRVBid9EBSdam+UlieAZyCAHMh3tGSp48pZeZZLK5m
	aOfQ==
X-Gm-Message-State: ALoCoQljC8bf901cN7fHXOC7RNwC6P0Xnqf6AEjCyGUkmpHTO44WfeR0vQcka4wkpVlNXI1Jd0MB
MIME-Version: 1.0
X-Received: by 10.224.165.133 with SMTP id i5mr55367611qay.11.1385465189123;
	Tue, 26 Nov 2013 03:26:29 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Tue, 26 Nov 2013 03:26:29 -0800 (PST)
X-Originating-IP: [83.66.220.80]
In-Reply-To: <CAPSTsktsK0QP-j3ZxQfYK4-gv1sunmMjc4=fA1v94cRjfstvig@mail.gmail.com>
References: <CAPSTsktsK0QP-j3ZxQfYK4-gv1sunmMjc4=fA1v94cRjfstvig@mail.gmail.com>
Date: Tue, 26 Nov 2013 13:26:29 +0200
X-Google-Sender-Auth: MmZdHm9_1nqJpcFZFj98pBZtr7I
Message-ID: <CAPSTsktzr66kC_bq2GKv3uowpnVu78kazj_4xxUeNgDKyh_S=A@mail.gmail.com>
Subject: Re: Configure grub for pxe boot and nfs-mounted root
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::232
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
X-List-Received-Date: Tue, 26 Nov 2013 11:26:43 -0000

>> This doesn't seem to be a GRUB problem at all. I use tftpd which serves
from /var/tftpd
You are right, it is not a GRUB problem; it's a folder structure error
in the way I approached the problem.

>> boot/grub ($prefix) is where grub.cfg goes. Judging from your first
>> question, is it possible you serve from a different folder than you think you do?
No, the dhcp-tftp chain is correct. Because /data/amd64 is a jail
(like a chroot) and the chroot is where dhcp and tftpd are running, I
thought maybe the correct sytax should be "grub-mknetdir
--net-directory=/ --subdir=boot/grub", then copy the files to
boot/grub under the chroot folder. No difference, however and client
drops to "grub rescue". /var/log/xferlog shows:
in.tftpd[41762]: RRQ from 192.168.2.34 filename i386-pc/core.0
in.tftpd[41762]: tftp: client does not accept options
in.tftpd[41763]: RRQ from 192.168.2.34 filename i386-pc/core.0
in.tftpd[41764]: RRQ from 192.168.2.34 filename /boot/grub/i386-pc/normal.mod
in.tftpd[41764]: sending NAK (1, File not found) to 192.168.2.34

grub rescue> set
cmdpath=(tftp,192.168.2.1)i386-pc
prefix=(tftp,192.168.2.1)/boot/grub
root=tftp,192.168.2.1
net_pxe_boot_file=i386-pc/core.0

I changed the dhcp-tftpd configuration from prefix /boot/grub/i386-pc,
to test whether the problem lay in tftpd's inability to rad giles from
folders one level up (cd ..). Same result.

