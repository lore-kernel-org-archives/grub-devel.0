Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLy5x-0001JZ-J3
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2010 08:39:53 -0400
Received: from [140.186.70.92] (port=38363 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLy5t-0001FG-41
	for grub-devel@gnu.org; Tue, 08 Jun 2010 08:39:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OLy5k-0003OQ-PX
	for grub-devel@gnu.org; Tue, 08 Jun 2010 08:39:48 -0400
Received: from mail-yw0-f187.google.com ([209.85.211.187]:58418)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OLy5k-0003O8-NQ
	for grub-devel@gnu.org; Tue, 08 Jun 2010 08:39:40 -0400
Received: by ywh17 with SMTP id 17so1278772ywh.1
	for <grub-devel@gnu.org>; Tue, 08 Jun 2010 05:39:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=NnQY9Dpmv8XWz7JuDRXqK8tQKb8hRhOEmEbgIihNlIs=;
	b=acnkhb2l21DnPPGP8ncFX/JKwCjFm44pbh+8mQ1aFOkWc5mwHFvH5m8GnMtcZ5b9mj
	UpQzlKJ0XcLGggfouPbrY93ZJzGrIpcHGF9W8AdVhVHbqI2R2xuNk0K3MpkthfDLpJ7j
	AeLFDSXezxQR8hQ8ryP7pmSSjR5NGVpe1BLJU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=M/ZoK1rIgErwHMs7zIpfKX5vDn6Fbym5nz6mmpy9n4xnW9cqY3zMarf8FS3x6aaUcq
	Gl1kg5YsMzB6tT83W7i4MHGdVWoE8JiAMJTfuSZMhb5+JHtF6SJ73ZoGyeyagdEQh5Ib
	EQeH5DYyCfASGg3aAvU7w3R0kkpd0UQ44ares=
MIME-Version: 1.0
Received: by 10.229.236.135 with SMTP id kk7mr5833772qcb.145.1276000778104; 
	Tue, 08 Jun 2010 05:39:38 -0700 (PDT)
Received: by 10.220.108.129 with HTTP; Tue, 8 Jun 2010 05:39:33 -0700 (PDT)
In-Reply-To: <20100608094826.GA23950@riva.ucam.org>
References: <20100518163328.13011.58043.reportbug@localhost>
	<20100608094826.GA23950@riva.ucam.org>
Date: Tue, 8 Jun 2010 18:09:33 +0530
Message-ID: <AANLkTilDzjBc3HYZ-Pv8sSUkamrg6j67GuDkMx9ambyy@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: 915resolution doesn't work with 945GME
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 08 Jun 2010 12:39:50 -0000

Where is this 915resolution.c file located exactly?  I can't seem to
find it in mainline :-(




-- 
bvk.chaitanya

