Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vky6T-0002XS-2y
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 10:29:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50184)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vky6K-0002WL-PK
	for grub-devel@gnu.org; Mon, 25 Nov 2013 10:29:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vky6C-0000hI-M5
	for grub-devel@gnu.org; Mon, 25 Nov 2013 10:29:28 -0500
Received: from mail-qa0-x232.google.com ([2607:f8b0:400d:c00::232]:48428)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vky6C-0000hC-H9
	for grub-devel@gnu.org; Mon, 25 Nov 2013 10:29:20 -0500
Received: by mail-qa0-f50.google.com with SMTP id i13so6856372qae.9
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 07:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to
	:content-type; bh=2MMpVSoKH+0J1w5+qlLf8nxu13karOP+UQRXpjUoqKE=;
	b=cmeEQFQjhS3Aw5ErTL4B+S9EtX6PQd8P2tMy9Z/j59cRf8dBZZVyJMmBe57cWKSvAj
	KBbJwp59j4dod3LNcqLDxQqHSn1zcBamiaFHnCHJyRK4qIEtjLagtq91rccIodZUXR2Y
	ULs/8yp50zA/tRj08uVaVCGsl78tfQ7KfKEaM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:content-type;
	bh=2MMpVSoKH+0J1w5+qlLf8nxu13karOP+UQRXpjUoqKE=;
	b=KUBaEwdJ1qZRuJufjM6wWNI2BWUvLRt2tVz2/CnPhYdgxOkEdphB39h98Dg3yxVmZu
	WCJnDJoAM/YETRl856qoiKeYgp2NadCIaYA5EKkj7n1blN4XammT9oloeB6TDa8bFm2a
	GAt7xUD55kQqfr+Onyg1S3akZgSEJvfCx5dinwJBGxUGwqa7nDdWureNUqo3frVeiWtb
	qOHIbIzkmTDMvFlaazj9+VrfUV6FzLUxs6FTrGhpn4yVxKnJ/BMh67ylj67tVAGoX8nN
	qpCqw0d5sPXonF0J9VPIYb5lLjB5eyHYeBuCDgKq1Lcehnmq/BYk/HR9w8rwvS86n2e3
	0jUQ==
X-Gm-Message-State: ALoCoQko8dkAgl12Qt0vqKrG8u2LnZPyG6au6JJCPNqHoox7JDLISIYwuPSy6nN750leHc9KSFCh
MIME-Version: 1.0
X-Received: by 10.229.137.135 with SMTP id w7mr46710928qct.14.1385393359890;
	Mon, 25 Nov 2013 07:29:19 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Mon, 25 Nov 2013 07:29:19 -0800 (PST)
X-Originating-IP: [83.66.213.156]
Date: Mon, 25 Nov 2013 17:29:19 +0200
X-Google-Sender-Auth: BByk18PA5u_wVrqqNGJ4iz66rHI
Message-ID: <CAPSTskvaoFWRC_kidExfBoGg_C+yivVeVyqv_qBMNwBuPeJabQ@mail.gmail.com>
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
X-List-Received-Date: Mon, 25 Nov 2013 15:29:35 -0000

I tried as suggested,
# grub-mknetdir --net-directory=/data/tftp --subdir=boot
And no files were plced in /data/tftp/boot

I did not see the relevance, but I also tried,
# grub-mknetdir --net-directory=/data/tftp --subdir=boot /dev/ada0
grub-mknetdir: Too many arguments
Try 'grub-mknetdir --help' or 'grub-mknetdir --usage' for more information.

What am I doing wrong? Do I need to start NFS services and set
net-directory=192.168.2.1:/data/tftp?
I do not understand the meaning of "install_device" from man page:
SYNOPSIS
       grub-mknetdir [OPTION] install_device

