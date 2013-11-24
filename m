Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VkUq7-0004V0-He
	for mharc-grub-devel@gnu.org; Sun, 24 Nov 2013 03:14:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34302)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkUpz-0004TR-0v
	for grub-devel@gnu.org; Sun, 24 Nov 2013 03:14:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkUps-00006p-Ew
	for grub-devel@gnu.org; Sun, 24 Nov 2013 03:14:38 -0500
Received: from mail-qa0-x22a.google.com ([2607:f8b0:400d:c00::22a]:40073)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkUps-00006l-9M
	for grub-devel@gnu.org; Sun, 24 Nov 2013 03:14:32 -0500
Received: by mail-qa0-f42.google.com with SMTP id k4so1955567qaq.1
	for <grub-devel@gnu.org>; Sun, 24 Nov 2013 00:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to
	:content-type; bh=aetL1SDiQb4Z4okAh+bHnga++m2tDnkocG774OL+BvE=;
	b=SjBCi2HCtCfPpy2z3CV4Wqr/Q3gDHj9GrmUikOtsrbtLqdXL+9EAwgh8s9SaczYzi+
	+0gDpxTK/RZadQpTWWQfZJoRGVn82s3wtH2vjiKKolYgieOkeJyfZUqxwd1YKAt4F3Yn
	/ctzIdTJ7/nAedBGT8lr501bIW8szB2o9bWvU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:content-type;
	bh=aetL1SDiQb4Z4okAh+bHnga++m2tDnkocG774OL+BvE=;
	b=arLlgTkTOhMfLO8XC2Ne2PHrnx+wZ+u2rYBuIL3ikIPbYb+V+STzbvcZgytvphi6gm
	cu2P826vQom50/BzINYnnOmNHkXs5tjWmfC7S+wUM3eZDSB6DVntj4mWvJ+JfeW4n5ai
	a/9+wJrhzX5FZZVDgZf/m4O+DjlPN7w+2EvbaXtwjC+tRJhmpNyIoORUURAYbnq0xZHr
	IHVQdp8RuUI87z5Vt663rcBE/CVbVYgb3BIXZ19N6LF2gUMTpXeYsu+9QFtXJHwaer7W
	FHFeVmAOfnKJNjHpNESNv6twL2tb/5T0WJtuafaEkS9IqmXmrGZxYuI4NSrNkx9Xb5u6
	JMng==
X-Gm-Message-State: ALoCoQlUFqZJfPuBMOOTZDI2i39jEWLDwxV0ZyFo6Nn153D0qJLDb9Eadk6id7TP2RxX21LiyuL3
MIME-Version: 1.0
X-Received: by 10.224.37.1 with SMTP id v1mr35086385qad.29.1385280871784; Sun,
	24 Nov 2013 00:14:31 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Sun, 24 Nov 2013 00:14:31 -0800 (PST)
X-Originating-IP: [83.66.219.126]
Date: Sun, 24 Nov 2013 10:14:31 +0200
X-Google-Sender-Auth: AWrQpITOpzXRvB8XVaYN1R1W-b4
Message-ID: <CAPSTskt19WDELzTM230a2-JWJQycKPTWgag4UqJEckzvZ6vFLA@mail.gmail.com>
Subject: Configure grub for pxe boot and nfs-mounted root
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22a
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
X-List-Received-Date: Sun, 24 Nov 2013 08:14:46 -0000

Using grub-trunk. My PXE boot environment is a little different:

* FreeBSD_amd64 jail on /data/amd64, serving dhcp & tftp from jail.
NFS-related (rpcbind, nfsd, mountd) being served from host (trivial
detail). Jail IP is 192.168.2.1
* Once PXE client obtains IP, the tftp-server needs to find Grub's
grub.pxe, which will then bring up the menu defined in grub.cfg
* grub.cfg will have 3 different NFS-exported destinations as boot
choices, which have same IP as jail (nfs:/192.168.2.1:/data/*):
    + /data/amd64 for FreeBSD_amd64
    + /data/i386 for FreeBSD_i386
    + /data/tftp for various *.iso images for booting with "loopback"

My questions are:
1. I assume that since dhcp and tftp are being served from /data/amd64
jail, I must place the grub folder under that path in order for
tftp-server to find it. I don't see a way where tftp-server would be
able to serve-up the grub menu if it were in say /data/tftp path?
2. Do I need to run the code below, is the syntax correct, or is this
for old version:
grub-mkimage --format=i386-pc-pxe --output=grub.pxe
--prefix='(192.168.2.1)/data/amd64/boot/grub' pxe pxecmd
3. Recall that the grub folder will be residing on /data/amd64 or
/data/tftp. Waht is  the grub.cfg entry for /data/i386? Will this
work?
menuentry "FreeBSD_i386" {
     set root='ip=:::::eth0:dhcp nfsroot=192.168.2.1:/data/i386'
     kfreebsd /boot/loader     }

Thank you for any input.

