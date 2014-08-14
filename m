Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XHuuo-0008Bb-8u
	for mharc-grub-devel@gnu.org; Thu, 14 Aug 2014 09:18:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51681)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XHuue-00081A-4U
	for grub-devel@gnu.org; Thu, 14 Aug 2014 09:17:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XHuuY-0005TI-6D
	for grub-devel@gnu.org; Thu, 14 Aug 2014 09:17:52 -0400
Received: from mail-we0-x22d.google.com ([2a00:1450:400c:c03::22d]:50946)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XHuuX-0005SP-RL
	for grub-devel@gnu.org; Thu, 14 Aug 2014 09:17:46 -0400
Received: by mail-we0-f173.google.com with SMTP id q58so1077990wes.4
	for <grub-devel@gnu.org>; Thu, 14 Aug 2014 06:17:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:subject:message-id:mime-version:content-type
	:content-transfer-encoding;
	bh=qA69qCewznGdPMk9/8yhBO2ep7+Nu2njId4l/Hk5EMo=;
	b=b7ZZzNV6cZ7JZI5ulrK11ewSATqVCPYCBUW73FTyY6uVbPFFdXwnXFrry+j+ZkXKqn
	cIKFF3N8CYcVEe3qe78pD6cLgVjrtOm2EN7zoancQEvajAAajaZ9yjXFfVKYDmV9ZrDu
	v7u9gedgsrxtRnGcnPrv9G3fo9VCOgkLw0Y70=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-transfer-encoding;
	bh=qA69qCewznGdPMk9/8yhBO2ep7+Nu2njId4l/Hk5EMo=;
	b=LisiZe+ov2CS0KSApeJMcYzhinqbDT1fkqzbDPo21L3QTrzDG1Zmj9jro5/xxcUnGE
	cUHV/X3XEvLfiwlC/A58xbI6bGDmWyj9Riw7UZGxSi3c/nOMUvlXFGxpoFN8xq93zHEm
	ipXdXjxHkdfCpW04VyNvGATWnaAeA8WCn3qRjTLb89f/jqogZljxGmQRipkQPVHowz8n
	QL0Y1nGPVLHExZZS1T5d3KTi4t3CqKz0JjKNcTntgXU+tfsr2syt8fE4ktQbuREoueXB
	8XK4PTCJ2EJaogwJ1FObUUrjax0KTYtV5ugt3jrj2cynBDVYJrNzwrsGMeTABYllDZPB
	d+VQ==
X-Gm-Message-State: ALoCoQmC/Gj8xyRnW3L900rYKLRR2AkSA+tx4mc7HfutLdaKsOHkAPXrY/OM45NJS+Fso5HPNjcr
X-Received: by 10.195.11.200 with SMTP id ek8mr12250667wjd.85.1408022262375;
	Thu, 14 Aug 2014 06:17:42 -0700 (PDT)
Received: from rsbsd.rsb ([83.66.210.160]) by mx.google.com with ESMTPSA id
	ft17sm11467683wjc.14.2014.08.14.06.17.40 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 14 Aug 2014 06:17:41 -0700 (PDT)
Date: Thu, 14 Aug 2014 16:17:24 +0300
From: Beeblebrox <zaphod@berentweb.com>
To: grub-devel@gnu.org
Subject: Two grub problems on FreeBSD
Message-ID: <20140814161724.1e376c65@rsbsd.rsb>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22d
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
X-List-Received-Date: Thu, 14 Aug 2014 13:17:58 -0000


1. gettext is consistently problematic on Freebsd:
# grub-mkconfig -o output.file =3D>
grub-mkconfig: gettext_print: not found

2. grub no longer recognizes latest version of zfs file systems
# grub-probe -d dev/ada1p1 =3D>
grub-probe: error: unknown filesystem.

--=20
FreeBSD_amd64_11-Current_RadeonKMS

